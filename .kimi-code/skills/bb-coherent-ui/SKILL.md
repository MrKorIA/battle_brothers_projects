---
name: bb-coherent-ui
description: >-
  Интерфейс и UI-моды Battle Brothers на старом движке Coherent UI / WebKit: JS-хуки экранов,
  тултипов и списков, CSS-раскладка пергаментных панелей, мост Squirrel <-> JS (SQ.call, JSHandle,
  DataSource), modern_hooks registerJS/registerLateJS/registerCSS. Применять при любой работе с
  ui/**, *.css, *.js хуков, contentType тултипов и правках Squirrel-файлов scripts/ui/**.
whenToUse: >-
  Когда пишем или правим интерфейс Battle Brothers (JS/CSS экранов, тултипов, панелей, портретов,
  дерева перков, сравнения предметов, вложенных тултипов, настроек/кнопок), переносим JS из Reforged/MSU
  или отлаживаем «тултип не появляется / вёрстка развалилась / ошибка при нажатии / теги видны текстом».
---

# bb-coherent-ui — интерфейс Battle Brothers

Старый движок Coherent UI (WebKit), а не современный браузер. Список ниже — проверенные по коду
`Z:\GameMods\Battle Brothers\mods\!project\data_014\ui` (`data_014`), modern_hooks, MSU и нашим
коммитам факты. Таблицы `contentType`, `type` строк, ключей `TooltipIdentifier` и `itemOwner` —
в [references/tooltip-reference.md](./references/tooltip-reference.md).

## 1. Движок, JS и CSS (жёсткие ограничения)

- **Стек ванили:** Coherent UI (`ui/coherent.js`, `VERSION = [1, 11, 0, 0]`, глобальный `engine` с
  `engine.on` и `engine.call`), `jQuery 2.1.4` (`ui/extern/jquery-2.1.4.min.js`), `jquery-ui`,
  `jquery.transit`, `velocity.min.js`. Новые jQuery API из документации 3.x/4.x не вызывать без проверки
  в jQuery 2.1.4.
- **JS — строго ES5.** В ванильных `ui/screens/**` нет `=>`, `let` и `const` (0 совпадений). Пишем
  через `var`, `function` и `jQuery.proxy(fn, this)` (или замыкание `var self = this`). Не использовать
  стрелки, шаблонные строки (обратные кавычки), деструктуризацию, `let`/`const`, `fetch`, `async/await`, `Array.prototype.includes`
  (в старом WebKit её может не быть — в ванили везде `indexOf(...) !== -1`, проверено и в `coherent.js`).
  В `mod_reforged_lite` встречаются `.trim()` / `Array.isArray` — стандарт ES5 ок, но новые встроенные
  методы перед использованием проверять по ванильному `ui/`.
- **CSS — без современных фич:** в ванильном `ui/` **0** `display: grid`, **0** CSS-переменных `var(--...)`,
  **183** `float:`. Опора раскладки — `float` + абсолютное позиционирование + `rem`.
  `html { font-size: 62.5%; }` (`main.css:21`) → **1rem ≈ 10px**. Flexbox (`display: flex`) в ванили есть,
  но используется точечно. CSS Grid, `var(--x)`, `:has()` и современные селекторы в Coherent не использовать.
- **Не вставлять новые flex/float-дети в ванильные контейнеры с процентной раскладкой.** Реальные уроки:
  крестик исключённого таланта отдельным flex-child сломал строку `attributePredictionItem` (кладут ВНУТРЬ);
  плашка состояний перед `mStatusEffectsContainer` меняла раскладку ванильных умений при показе/скрытии —
  решено через `position: absolute` (`top: -4.2rem`) вне потока. Добавлять новые полосы характеристик лучше
  штатным `createRowsDIV` в существующий массив строк (как 8 строк по 12.2% в `mod_reforged_lite`).
- **Размеры и картинки:** ванильные размеры заданы жёстко (`width` + `max-width`), например
  `.tooltip-module` — `24.0rem`, `.tooltip-module.is-full-width` — `30.0rem`. Панельные рамки состоят
  из верхушки/низа фиксированной высоты и середины `repeat-y` — не растягивать одну целую текстуру рамки
  (урок карточки `rfl_combat_stats_frame_*`). Пути картинок в CSS — `url("coui://gfx/...")`, не `file` и не
  относительный путь от CSS к корню игры.
- **Шрифтовые классы ванили:** `default-font-small/normal/big/very-big`, `title-font-normal/big/very-big`,
  `text-font-*` (`ui/fonts.css`) + утилиты вроде `font-bold font-color-title` — брать их вместо кастомных
  неподключённых семейств. Для своего `.ttf` — `@font-face` (образец Arsenal в `mod_reforged_lite`).
- **z-index:** `.tooltip-screen` = `9000 !important`, `.root-screen` = `1`, прокси предметов
  `.ui-control.item.is-proxy` = `99999`, `.fps-container` = `10000` (`ui/z_indices.css`). В `z_indices.css`
  у многих значений `!important` — обычным `z-index` их не перебить.

## 2. Регистрация JS/CSS и порядок загрузки (modern_hooks)

Проверено по `!project/mod_modern_hooks` (`public_globals.nut`, `fps_module.js`, `!!zz_modern_hooks_patch_mod_hooks.nut`):

- `::Hooks.registerJS("ui/mods/<id>/a.js")`, `::Hooks.registerLateJS("ui/...")` и
  `::Hooks.registerCSS("ui/...")` принимают путь, **обязательно начинающийся с `"ui/"`** — иначе
  `::Hooks.error` и файл молча не попадёт в игру. `build.sh` упаковывает папку `ui/` в корень zip.
- **Не путать с легаси `::mods_registerJS("file.js")` от mod_hooks:** modern_hooks переопределяет его как
  `::Hooks.registerLateJS("ui/mods/" + path)` — путь там относительно `ui/mods/`, и грузится он как LateJS.
- Тайминг в `ModernHooksConnection.prototype.onConnection` (`fps_module.js`):
  1. Сразу вставляются все `<link>` для `CSSFiles` (стили модов приходят позже ванильных — перекрывать по
     специфичности, например `.tooltip-module.is-full-width`, а не голым классом без нужды).
  2. Элементы `JSFiles` добавляются в `<body>` как `<script>` в цикле **без `script.async = false`** и без
     `onload` у каждого; `Hooks.registerScreens()` и `SQ.call(..., "resumeOnInit", ...)` вызываются в
     `onload` **только последнего** файла `JSFiles` (при пустом списке — сразу).
  3. `LateJSFiles` вставляются как `<script>` уже **после** ответа Squirrel на `resumeOnInit` (и их
     `onload` тоже никто не ждёт).
- Следствия для кода:
  - В `registerJS` безопасно объявлять неймспейс мода (`var MyMod = {...}`) и оборачивать прототипы ванильных
    классов/экранов (`TooltipModule.prototype...`) на верхнем уровне, но **нельзя** рассчитывать, что к моменту
    исполнения нашего файла уже отработали все остальные `registerJS` модов.
  - Обёртки над JS чужих модов (`$.fn.bindTooltip` после `mod_nested_tooltips`, `MSU.NestedTooltip.*`) вешать
    через `registerLateJS` и/или `setTimeout(function(){ ... }, 0)` с проверкой `typeof MSU !== 'undefined'`.
    Именно так решена проблема алфавитного порядка загрузки модов в `docs/api_traps.md` и Reforged Lite.
  - Всегда защищать глобальные обращения: `if (typeof Screens === 'undefined' || !Screens.Tooltip || !Screens.Tooltip.isConnected()) return;`.
  - Перед обращением к своему глобальному объекту внутри поздних коллбеков — `if (typeof MyMod !== 'undefined')` (образец `tactical_stats.js`).
  - При переносе JS из Reforged проверять grep'ом КАЖДЫЙ вызываемый хелпер (`helper_*`, `Reforged.*`, `MSU.*`) в
    ванили/MSU и наши моды: неперенесённая зависимость падает с `TypeError: ... is not a function`.

## 3. Мост Squirrel ↔ JS: точные сигнатуры и ловушки

Проверено по `ui/screens.js`, `scripts/ui/screens/ui_module.nut`, `character_screen.nut`, `tooltip.nut`:

- Подключение в SQ: `this.m.JSHandle = this.UI.connect("WorldCharacterScreen", this)`; модуль экрана —
  `this.m.JSHandle.connectToModule("DataSource", this)` (у `ui_module` — `_host.connectToModule(this.m.ID, this)`).
  В JS у экрана модуль ищется `getModule('Name')` (реестр `mModules` задаётся `getModules()` → массив `{name, module}`).
  При уничтожении SQ обязан звать `this.UI.disconnect(handle)` и обнулять `m.JSHandle` (иначе в JS уйдут вызовы
  в мёртвый скрипт). Перед отправкой в JS проверять `isConnected()` / `m.JSHandle != null`.
- **SQ → JS:** `m.JSHandle.call("method", _data)` (синхронно) или `m.JSHandle.asyncCall("method", _data)`.
  В `screens.js` обработчик `callFromSQ` делает **`target[_methodName](_args)` — ровно ОДИН аргумент**.
  Несколько значений передавать одной таблицей `{ id = ..., value = ... }` и читать `_data.id` в JS.
  `null` допустим (`m.JSHandle.call("clear", null)`). Ошибка в `log.html`
  `TypeError: undefined is not a function (evaluating 'target[_methodName](_args)')` означает, что в JS
  экране/модуле нет метода с таким именем (или вызвали не на тот модуль — SQ `callFromSQ` резолвит модуль
  по `getModule(_moduleName)` и пишет в консоль `Attempted to call unknown module`).
- **JS → SQ:** `SQ.call(this.mSQHandle, 'methodName', _args, _callback)`:
  - Если `mSQHandle == null` или `undefined`, `SQ.call` только пишет `console.error("Undefined Script Handle!...")` и выходит.
  - Без `_callback` вызывается `asyncCallSQ` — **ответа не будет**. С `_callback` — `callSQ` и `_callback(ret)`
    (для тултипов `_callback` обязателен: в нём происходит `buildFromData`).
  - Параметры в SQ: если передан массив `_args = [a, b]`, функция в Squirrel должна быть объявлена как
    **`function foo(_data)` и читать `_data[0]`, `_data[1]`**, а НЕ `function foo(a, b)`! Подтверждено:
    `onQueryPerkInformation` → `general_onQueryPerkInformation(_data)` читает `_data[0]`
    (`character_screen.nut:462, 933`), `tooltip.nut:251` раздаёт `Listener(_data[0], _data[1], _data[2])`.
    Скаляр `_args` приходит скаляром; без `_args` вызывается `foo()` без параметров.
  - Если перехватываем функции хуков — сохранять параметры по умолчанию оригинала и не забывать `__original`
    (иначе хуки не компонуются, см. `docs/api_traps.md`).
- **Всегда проверять `undefined` в данных UI.** Коллбеки тултипов/клавиш могут получить `_data === undefined`
  или `null` (реальный пад при нажатии Shift в `mod_item_comparison`, коммит `52447d4`). В JS идиоматично
  `_data == null` (ловит и `null`, и `undefined`) или явное `_data === undefined` до чтения `_data.contentType`.
- **Поздние ответы от SQ:** пока летел ответ `queryData`/`SQ.call`, игрок уже сменил бойца или слот удалён.
  Для кэшей/асинхронных панелей вводить счётчик поколений/гвард (как `mRFLSelectionGeneration` в
  `mod_reforged_lite`, инвалидируемый на `clear`/`removeEntity`), иначе в DOM запишутся данные чужого юнита.
- **Ключи/идентификаторы на проводе — только ASCII.** Не передавать русские строки внутри `elementId`,
  `ExtraData` вложенных ссылок (`Skill+...`), имён коллбеков: транспорт JS↔SQ двойного кодирования превращает
  их в кракозябры (урок `RF_getOfferedByText` в Reforged Lite). Видимый русский текст передавать в полях
  данных/строк тултипа (`text`), а ключ — английский, имя подставлять в SQ по ключу.

## 4. Тултипы: жизненный цикл и проверенные грабли

- Базовый биндинг: `$(el).bindTooltip({ contentType: ..., ... })` / `.unbindTooltip()`.
  Но **`mod_nested_tooltips` (в `data` игры сейчас 0.5.7) полностью заменяет `$.fn.bindTooltip`** и открывает
  предметные/навыковые тултипы через `MSU.NestedTooltip` МИМО ванильного `TooltipModule.showTooltip`.
  Поэтому:
  - правки только `TooltipModule.prototype.showTooltip` на предметах/навыках с Nested Tooltips НЕ сработают;
  - перехватывать нужно `$.fn.bindTooltip` (или путь данных/массива тултипа на SQ), и учитывать оба пути показа;
  - баг «залипания» тайл-тултипа при залоченном стеке (`showTileTooltip` делает `return` при `TooltipStack.isLocked()`,
    не восстанавливая запрос) **присутствует и в 0.5.7** — патч Reforged Lite в `js_hooks/msu/nested_tooltips.js` актуален.
- **Два атрибута `class` в Coherent:** `bindToElement` у Nested Tooltips через jQuery `addClass` мог давал
  `<div class="image-layer" class="msu-tooltip-source">` — Coherent оставляет ВТОРОЙ `class`, и ванильная
  раскладка портретов/умений исчезает. При правке обёрток `bindTooltip` сохранять исходный `className` и
  перезаписывать один объединённый атрибут классов (рабочий патч — в `mod_reforged_lite/js_hooks/msu/nested_tooltips.js`).
- **`contentType` влияет и на размер, и на маршрут данных:**
  - Классы ширины ставит `TooltipModule.buildFromData` по `switch(_contentType)` (и перед этим сбрасывает старые
    size-классы на `mContainer` при `!shouldBeUpdated`). Например `skill`, `ui-item`, `ui-element` дают
    `is-full-width` (300px), а `entity` — нет (`entity` получает только `is-entity-content`, 240px).
    `settlement-status-effect` — это реальный CSS-класс `is-full-width is-status-effect-content`, не комментарий.
  - В `notifyBackendQueryTooltipData` для `ui-item` проверяется наличие ОБОИХ полей `'itemId' in _data && 'itemOwner' in _data`
    — если забыл `itemOwner`, запрос в SQ вообще не уходит. Для `ui-element` обязателен `elementId`.
    Для `verbatim` SQ не вызывается вообще — тултип берётся локально из `_data.tooltip` (быстрый способ
    показать заранее собранный массив строк тултипа без своего `elementId`).
  - **`ui-perk` не зовёт `skill.getTooltip()`:** тултип перка на экране персонажа строится из perk-def
    (`perk.Tooltip`) через `general_queryUIPerfTooltipData`. Правка `getTooltip` класса перка видна на предметах,
    но НЕ в дереве перков персонажа — для экрана персонажа хукать `general_queryUIPerfTooltipData`
    (урок Reforged Lite).
- **Куда писать свои SQ-обработчики:**
  - `contentType: 'ui-element'` + свой `elementId` → хук `general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner)`
    в `tooltip_events` (свой `elementId` и строка → возврат массива строк, чужой → `return __original(...)`;
    помнить, что ванильный ключ дальнего боя `character-stats.RangeSkill`, решимости `character-stats.Bravery`).
  - `contentType: 'ui-item'` + свой `itemOwner` → хук `onQueryUIItemTooltipData` / `general_queryUIItemTooltipData`
    с ранним возвратом для своего `itemOwner` (образец `tactical_stats_tooltips.nut:12` в Reforged Lite:
    `if (_itemOwner != "ReforgedLiteBag") return __original(_entityId, _itemId, _itemOwner);`). Привязку делать
    как в ванили: `{ contentType: 'ui-item', entityId: _entityId, itemId: ..., itemOwner: 'MyOwner' }`.
  - Ссылки на навыки внутри текста: `Skill+...` без контекста `itemId:...,itemOwner:...` на навыке, читающем
    свойства предмета (`split_shield`), падает на пустой кукле и молча отдаёт базовый тултип (см. `docs/api_traps.md`).
- **Строки тултипа и скрытые контейнеры:** массив таблиц `{ id, type, text, ... }`. Если ни одна строка не дала
  `title`/`headerText` (`!hasHeader && !hasHeaderText`) или не дала контента (`!hasContent`), ваниль ставит
  `display-none` на заголовок/контент — не ожидать пустой шапки. При повторном построении (`shouldBeUpdated == true`)
  ванильный код `hint` удаляет и пересоздаёт `hintContainer` в конце `mContainer` — не держать в своём кэше
  ссылку на старый `hint` div без проверки `.length`. При переносе HTML/тегов в текст тултипа могут потребоваться
  проход снятия экранирования по `.description` и `.text` (образец `rf_unescapeTagsOnElement` в Reforged Lite).
- **Размер и фон длинных тултипов:** ширина `.tooltip-module` = `24.0rem` (подложка 255px), `.is-full-width` =
  `30.0rem` (подложка 315px). Ванильные `tooltip_*_bottom.png` высотой **553px** — на очень длинных тултипах
  фон повторяется с видимым швом; лечится текстурами высотой 900px (реализация и пути `tooltip_*_bottom_900.png`
  — в `mod_reforged_lite/css/tooltip_module.css`). Если меняешь ширину класса в CSS — меняй и ширину фона/углов,
  и `max-width`, иначе текст вылезет за пергамент.
- **Позиционирование и clamp:** ванильный `setupUITooltip` после переноса тултипа под элемент не проверяет
  переполнение нижнего края экрана (последние `hint`-строки и дочерние подсказки невидимы). Нужен clamp
  координат `top`/`left` по экрану — готовый код в `mod_item_comparison` и `tooltip_module.js` Reforged Lite
  (для `.hint-child-text-container` / дочерних рецептов).

## 5. DOM, события, производительность, клавиатура

- **Переиспользуемые слоты:** ячейки инвентаря/тайника переиспользуют DOM-узлы при смене персонажа. Не хранить
  `entityId` в `source.data('msu-tooltip-parameters')` — слот начнёт показывать старую экипировку
  (`docs/api_traps.md:100`). Обновлять параметры на каждом показе или на чистой копии объекта запроса
  (`Object` shallow-копия через `jQuery.extend({}, _data)`), при `unbindTooltip` сбрасывать свой кэш.
- **Пулы узлов:** при возврате ячейки из пула явно сбрасывать `showAmount`/подпись количества (при отсутствии
  `showAmount` в новых данных остаётся старое число!), индекс и `owner`. Пул удалять в `destroyDIV`, на
  повторном `createDIV` не дублировать `bind` обработчиков (jQuery namespace `.off('.mynamespace').on(...)`).
- **Всплытие мыши:** jQuery `mouseover`/`mouseout` всплывают от дочерних иконок к строке характеристики и затирают
  её тултип ванильным (в `potential.js` пришлось вешать отдельные пространства имён `.rflRollIcon`). Использовать
  `mouseenter`/`mouseleave` (в jQuery не всплывают) или `_event.stopPropagation()` на дочерних плашках/иконках.
- **Не дёргать полный пересоздание UI ради одной цифры:**
  - `actor.m.IsDirty = true` запускает полный `updateEntity` (пересоздание портрета и всех умений) — давало
    пролаги и гонки. Обновлять адресно существующие узлы и менять текст `span` только если он изменился.
  - В журнале боя НЕ перемещать DOM-узел скролла обратно в список во время `log`/`expand`: `logEx` вызывается
    и из вложенных расчётов AI, изменение DOM там привело к **native critical exception**. Решение —
    экземплярный `findListScrollContainer`, возвращающий сохранённый `mEventsListScrollContainer`.
- **Клавиши и Escape:** `helper_handleContextualKeyInput(_key)` — это метод **Squirrel**-стейтов
  (`scripts/states/tactical_state.nut:3757`, `world_state.nut:3377`), а не JS-функция. В JS код клавиши Escape
  — `27` (`ui/keys.js`, `Escape: 27`). Для горячих клавиш модов в бою использовать MSU Keybinds на Squirrel
  (образец `::MSU.Key.State.Tactical` и `addSQKeybind` в `mod_reforged_lite/mod_reforged_lite/tactical/keybinds.nut`).

## 6. Проверка и диагностика

- Ошибки JS и `console.*` видны в `C:\Users\Ivan\Documents\Battle Brothers\log.html` строками
  `ConsoleAPI coui://ui/...` с полным стеком по файлам (`TypeError: undefined is not a function ...`). При
  «в UI ничего не произошло» искать в логе `ConsoleAPI`, `Attempted to call unknown`, `Undefined Script Handle`,
  `the index`, `Unknown mime type`. Пустой путь картинки (`Icon == ""`) в ссылках картинок даёт `<img src="coui://gfx/">`
  и спам `Unknown mime type` — скиллы/иконки без иконки фильтровать (урок Reforged Lite).
- Перед заявлением «фикс не сработал» проверять задеплоенный архив: `unzip -l` zip в
  `Z:\SteamLibrary\steamapps\common\Battle Brothers\data` (есть ли наши файлы `ui/` и новое время архива).
- Сборку `build.bat` запускать **только по явной просьбе пользователя и при закрытой игре**. Временные скрипты
  и дампы держать вне репо. После правок `.nut` — `python tools/nut_check.py <файлы>`.
