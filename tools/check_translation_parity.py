#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
check_translation_parity.py — проверка паритета разметки/плейсхолдеров EN -> RU
для строк перевода Battle Brothers (`.nut` / UI), без зависимости от Node.

Вход: JSONL-файл, по одному объекту на строку:
    {"id": "путь:строка", "en": "English source", "ru": "Русский перевод"}
(обязательно только поля "en" и "ru"; "id" необязателен — тогда печатается номер строки).

Проверки ERR (жёсткие ошибки разметки и структуры `.nut`):
- мультимножество тегов разметки: [color...] / [/color], [b] / [/b];
- мультимножество содержимого [img]...[/img] (пути картинок не переводятся);
- мультимножество плейсхолдеров %...% (%s, %d, %companyname%, %SPEECH_ON% и т.д.);
- корректное чередование %SPEECH_ON% -> %SPEECH_OFF% без незакрытой пары;
- цели вложенных ссылок `[текст|Цель]` (часть после `|`); видимый текст слева переводится;
- число экранированных переносов \\n совпадает с EN; нет сырых переводов строк внутри литерала;
- нет неразрывных (U+00A0) и тонких (U+2009) пробелов в ru;
- нечётного числа неэкранированных двойных кавычек `"` в ru (битый литерал .nut);
- не пустая строка, если en не пустой.

Проверки WARN (смотреть в контексте):
- кириллица внутри квадратных скобок без `|` (риск сломанного/переведённого тега);
- сильное раздувание коротких строк (> --max-expansion, по умолчанию 1.40, для en <= 32 символов);
- однословная английская метка превратилась в 4+ слова;
- строка из 4+ слов оставлена дословно равной en (не переведена);
- `\\'` в ru, которого не было в en (риск видимого бэкслеша в игре — см. стиль экранирования файла).

Код возврата: 0 — ERR нет (WARN допустимы), 1 — есть ERR, 2 — ошибка ввода/аргументов.

Использование:
    python tools/check_translation_parity.py pairs.jsonl [--max-expansion=1.4]
"""

import argparse
import json
import re
import sys
from collections import Counter

if sys.stdout.encoding and sys.stdout.encoding.lower() != "utf-8":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")

SIMPLE_TAGS_RE = re.compile(
    r"\[/?(?:color(?:=[^\]\n]*)?|b)\]",
    re.IGNORECASE,
)
ANY_BRACKET_RE = re.compile(r"\[[^\]\n]{1,120}\]")
IMG_BLOCK_RE = re.compile(r"\[img\](.*?)\[/img\]", re.IGNORECASE | re.DOTALL)
PERCENT_TOKEN_RE = re.compile(r"%[A-Za-z0-9_.$+-]+%|%[sdif](?![A-Za-z0-9])")
SPEECH_TOKEN_RE = re.compile(r"%SPEECH_(?:ON|OFF)%")
NESTED_LINK_RE = re.compile(r"\[([^\[\]\n|]*)\|([^\[\]\n]+)\]")
CYRILLIC_RE = re.compile(r"[А-Яа-яЁё]")
LETTER_RE = re.compile(r"[A-Za-zА-Яа-яЁё]")


def speech_balanced(text):
    inside = False
    for tok in SPEECH_TOKEN_RE.findall(text):
        if tok == "%SPEECH_ON%":
            if inside:
                return False
            inside = True
        else:
            if not inside:
                return False
            inside = False
    return not inside


def unescaped_double_quotes_count(s):
    i = 0
    count = 0
    while i < len(s):
        ch = s[i]
        if ch == "\\":
            i += 2
            continue
        if ch == '"':
            count += 1
        i += 1
    return count


def check_pair(pair_id, en, ru, max_expansion, errors, warnings):
    def err(msg):
        errors.append(f"{pair_id}: {msg}")

    def warn(msg):
        warnings.append(f"{pair_id}: {msg}")

    if en.strip() and not ru.strip():
        err("пустой перевод при непустом оригинале")
        return

    src_simple = Counter(SIMPLE_TAGS_RE.findall(en))
    tgt_simple = Counter(SIMPLE_TAGS_RE.findall(ru))
    # Регистр тегов не меняем, но при сравнении приводим ключ к нижнему, чтобы [COLOR] == [color]
    # Приводим ключи к нижнему регистру: [COLOR] и [color] эквивалентны
    src_simple_norm = Counter({k.lower(): v for k, v in src_simple.items()})
    tgt_simple_norm = Counter({k.lower(): v for k, v in tgt_simple.items()})
    if src_simple_norm != tgt_simple_norm:
        err(f"несовпадение тегов разметки: EN={dict(src_simple)} RU={dict(tgt_simple)}")

    src_imgs = Counter(IMG_BLOCK_RE.findall(en))
    tgt_imgs = Counter(IMG_BLOCK_RE.findall(ru))
    if src_imgs != tgt_imgs:
        err(f"изменены пути [img]: EN={dict(src_imgs)} RU={dict(tgt_imgs)}")

    src_pct = Counter(PERCENT_TOKEN_RE.findall(en))
    tgt_pct = Counter(PERCENT_TOKEN_RE.findall(ru))
    if src_pct != tgt_pct:
        err(f"несовпадение %...% плейсхолдеров: EN={dict(src_pct)} RU={dict(tgt_pct)}")

    if not speech_balanced(ru):
        err("нарушено чередование %SPEECH_ON% / %SPEECH_OFF% в RU (незакрытый ON или OFF без ON)")

    src_links = Counter(target.strip() for _, target in NESTED_LINK_RE.findall(en))
    tgt_links = Counter(target.strip() for _, target in NESTED_LINK_RE.findall(ru))
    if src_links != tgt_links:
        err(f"изменены цели ссылок после '|': EN={dict(src_links)} RU={dict(tgt_links)}")

    en_nl = en.count("\\n")
    ru_nl = ru.count("\\n")
    if en_nl != ru_nl:
        err(f"несовпадение числа \\n: EN={en_nl} RU={ru_nl}")

    if "\n" in ru or "\r" in ru:
        err("сырой перенос строки внутри строки перевода (в .nut нужен экранированный \\n)")

    if "\u00a0" in ru or "\u2009" in ru:
        err("найден неразрывный (U+00A0) или тонкий (U+2009) пробел — в .nut режим without NBSP")

    for bracket in ANY_BRACKET_RE.findall(ru):
        if "|" not in bracket and CYRILLIC_RE.search(bracket):
            warn(f"кириллица внутри квадратных скобок {bracket!r} — проверить, не сломан ли тег")

    if unescaped_double_quotes_count(ru) % 2 != 0:
        err('нечётное число неэкранированных кавычек " в переводе — сломан литерал .nut')

    en_len = len(en.strip())
    if en_len >= 3:
        if en_len <= 32 and len(ru.strip()) / en_len > max_expansion:
            warn(f"раздувание короткой строки x{len(ru.strip()) / en_len:.2f}: {en!r} -> {ru!r}")
        en_words = len(en.split())
        if en_words >= 4 and en.strip() == ru.strip():
            warn(f"строка из {en_words} слов оставлена без перевода: {en[:70]!r}")

    if len(en.split()) == 1 and LETTER_RE.search(en) and len(ru.split()) >= 4:
        warn(f"однословная метка EN превратилась в {len(ru.split())} слова: {en!r} -> {ru!r}")

    if "\\'" in ru and "\\'" not in en:
        warn("в RU есть последовательность \\\\' (в исходнике .nut это бэкслеш+апостроф — в игре может быть виден \\')")


def main():
    parser = argparse.ArgumentParser(description="Проверка паритета EN->RU разметки и плейсхолдеров BB (.nut).")
    parser.add_argument("file", help="JSONL-файл с объектами {\"id\", \"en\", \"ru\"}")
    parser.add_argument("--max-expansion", type=float, default=1.40, help="порог WARN раздувания для коротких строк (по умолчанию 1.40)")
    args = parser.parse_args()

    errors = []
    warnings = []
    total = 0

    try:
        f = open(args.file, "r", encoding="utf-8-sig")
    except OSError as exc:
        print(f"Не удалось открыть файл {args.file}: {exc}", file=sys.stderr)
        return 2

    with f:
        for line_no, raw in enumerate(f, 1):
            raw = raw.strip()
            if not raw:
                continue
            total += 1
            try:
                obj = json.loads(raw)
            except json.JSONDecodeError as exc:
                errors.append(f"line {line_no}: невалидный JSON — {exc}")
                continue
            if not isinstance(obj, dict) or not isinstance(obj.get("en"), str) or not isinstance(obj.get("ru"), str):
                errors.append(f"line {line_no}: ожидается объект со строковыми полями 'en' и 'ru'")
                continue
            pair_id = str(obj.get("id", f"line {line_no}"))
            check_pair(pair_id, obj["en"], obj["ru"], args.max_expansion, errors, warnings)

    print(f"Проверено пар: {total} | ERR: {len(errors)} | WARN: {len(warnings)}")
    for msg in errors:
        print(f"  [ERR]  {msg}")
    for msg in warnings:
        print(f"  [WARN] {msg}")

    if errors:
        print("Вердикт: [FAIL]")
        return 1
    print("Вердикт: [OK]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
