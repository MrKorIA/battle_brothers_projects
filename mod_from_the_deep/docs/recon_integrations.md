# 00E. Animal Companions 2 и остальные интеграции

**Статус:** исследование завершено; подтверждён рабочий путь необязательных интеграций для фаз 53–55. Блокирующих `\\TODO [RECON]` нет.
**Назначение:** техническая основа BackgroundBonuses, ссылочных тултипов и гарнизонов Reforged Lite, уровней и переприучивания механопаука Animal Companions 2.
**Границы фазы:** игровой код, сборка и игровые тесты не выполнялись. Ниже — поведение фактических исходников, выбранные схемы реализации, сериализация и обязательная тестовая матрица.

Сокращения путей:

- `data_014` — `Z:\GameMods\Battle Brothers\mods\!project\data_014`;
- `modern_hooks` — `Z:\GameMods\Battle Brothers\mods\!project\mod_modern_hooks`;
- `AC` — `AC_2-russian`;
- `BB` — `BackgroundBonuses-russian`;
- `RFL` — `mod_reforged_lite`;
- ссылки вида `файл:метод:строки` ведут к фактически прочитанному исходнику;
- имена `fd_*`, `FD_*`, `FromTheDeep` и предлагаемые ключи ниже — новые ID проекта, а не существующие API.

## 1. Итоговое решение

1. Все три интеграции включаются через `::Hooks.hasMod("<ID>")`; обязательными остаются только уже заявленные `mod_msu` и `mod_modern_hooks`. `Hooks.hasMod` — прямое членство в реестре модов (`modern_hooks/modern_hooks/public_globals.nut:hasMod:13-16`). В `require` необязательные ID не добавляются.
2. Основная очередь From the Deep содержит только `">mod_msu"`, `">mod_modern_hooks"`. Интеграционные моды (`mod_AC`, `backgroundBonuses`, `mod_reforged_lite`) загружаются после From the Deep и сами хуками меняют нашу реализацию (уточнение пользователя при фазе 01, заменяет ранее предложенные мягкие `>ID`). Их ID не добавляются в `require` и `queue` From the Deep. Флаги наличия проверяются через `hasMod` (регистрация ID происходит в `!mods_preload` до очередей), а собственные интеграционные данные/точки расширения From the Deep готовятся без расчёта на уже применённые хуки этих модов.
3. AC-регистрация добавляет один новый числовой тип **28** в конец `TypeList` и одну запись в конец `Library`. В `ClassToType` механопаук не добавляется: общий навык приручения выдан всем управляемым людям и использует именно эту таблицу (`AC/scripts/!mods_preload/mod_AC.nut:541-552`; `AC/scripts/companions/player/companions_tame.nut:onVerifyTarget:178-223`). Поэтому вражеский механопаук нельзя приручить любым братом.
4. Базовый предмет и выпуск паука работают без AC. Фабрика `FromTheDeep.createSpiderItem()` возвращает базовый `fd_mechanical_spider_item`, а при AC — его AC-вариант с Level/XP/Quirks. Скрипты From the Deep не наследуют классы из `scripts/companions/**`: при отсутствии AC такие родители не загружаются.
5. Выпуск выполняется собственным active skill с проверкой `background.fd_engineer`, включая автоматический выпуск при смерти владельца. Общий `companions_unleash` сам такой проверки не имеет (`AC/scripts/companions/onequip/companions_unleash.nut:isUsable/onUse:81-89,144-179`).
6. Уровни используют штатные `item.addXP/updateLevel`, но собственный `updateLevel` паука строит отдельный whitelist quirks. Глобальные `AttainableQuirks*` не изменяются и не подменяются временно. Стандартный алгоритм выдаёт три повышения атрибутов и по quirk на уровни до 11 (`AC/scripts/!mods_preload/mod_AC.nut:updateLevel:1592-1701`).
7. Органическая регенерация, Nine Lives, яд, Nimble, Stalwart и автоматический `good_boy` запрещены; неизвестные quirks по умолчанию запрещены. На 11-м уровне выдаётся собственный механический quirk, добавленный в конец обоих массивов сериализации AC.
8. Ежечасное бесплатное уменьшение `Wounds` из AC для паука отменяется. Ранения предмета меняются только боем и обслуживанием за `ArmorParts`; иначе механизм бесплатно восстанавливался бы каждый час (`AC/scripts/!mods_preload/mod_AC.nut:34-70`).
9. BackgroundBonuses реализуется переопределениями в собственных десяти background-классах и общим helper с runtime-guard. И `getGenericTooltip`, и `getTooltip` получают запись бонуса: это два разных пути показа, которые BB последовательно дополняет (`BB/scripts/!mods_preload/mod_backgroundBonuses_combined.nut:mason_background:2126-2160`; `character_background.nut:getGenericTooltip:113-127`).
10. Аура нанятого Тана — отдельный неcериализуемый эффект союзников на время боя. Его `onUpdate` динамически проверяет живого Тана на соседнем тайле, поэтому перемещение и смерть не требуют постоянного добавления/удаления эффектов. В базовом моде helper отключён, и ауры нет.
11. Реестр From the Deep для RFL находится в самом From the Deep и вызывает `::ReforgedLite.ModSkillTooltips.addSkills/addTerms` только после загрузки RFL. Движок оборачивает готовый `getTooltip`, добавляет scoped terms и сам регистрирует классы вне `scripts/skills` в индексе Nested Tooltips (`RFL/mod_reforged_lite/tooltips/mod_skill_tooltips.nut:addSkill/addSkills:150-187`; `linkifyTooltip:189-209`).
12. Гарнизоны собственных поселений и локаций задаются ванильным `setDefenderSpawnList` уже в базовом моде. RFL-часть нужна для его raidable-пристроек захваченных поселений: после захвата и после load их списки Noble/Southern/HD заменяются на подходящие FD-списки. Существующие `Troops` при этом не пересоздаются.

## 2. Guard загрузки и таймлайн

### 2.1. Подтверждённые ID

| Интеграция | ID для `Hooks.hasMod` | Доказательство регистрации |
|---|---|---|
| Animal Companions 2 | `mod_AC` | `AC/scripts/!mods_preload/mod_AC.nut:mods_registerMod:1-2` |
| BackgroundBonuses | `backgroundBonuses` | `BB/scripts/!mods_preload/mod_backgroundBonuses_combined.nut:1-9` |
| Reforged Lite | `mod_reforged_lite` | `RFL/scripts/!mods_preload/mod_reforged_lite.nut:1-4,32-39` |

Проверка `::mods_getRegisteredMod` тоже встречается в референсах, но modern hooks реализует её через `Hooks.hasMod`; для нового кода используется прямой современный вызов (`modern_hooks/scripts/!mods_preload/!!zz_modern_hooks_patch_mod_hooks.nut:70-91`). Пример необязательного include с ранним return уже есть в `mod_stronghold_southern_visuals/scripts/!mods_preload/mod_stronghold_southern_visuals.nut:11-23`.

### 2.2. Где выполняются интеграции

```text
!mods_preload From the Deep
  → register + require только mod_msu/mod_modern_hooks
  → Normal queue только после mod_msu / mod_modern_hooks (три optional мода грузятся позже и хукают нас сами)
       базовый load.nut
       if hasMod("backgroundBonuses")  → включить FD BackgroundBonus helper
       if hasMod("mod_AC")            → AC registry + AC item support + wound guard
       if hasMod("mod_reforged_lite") → FD tooltip registry + captured-attached garrison hook
  → scripts/** загружаются после очередей
  → modern hooks finalize применяет уже зарегистрированные хуки
```

RFL подключает свой движок до реестров в `RFL/mod_reforged_lite/load.nut:16-25`; его `ModSkillTooltips.addSkill` регистрирует хук без проверки Prototype, поскольку очередь выполняется до загрузки `scripts/**` (`mod_skill_tooltips.nut:20-26,150-173`). From the Deep соблюдает то же правило: не проверять `Hooks.BBClass[src].Prototype` и не откладывать регистрацию в `MSU.QueueBucket.AfterHooks`.

Для RFL важен порядок: по уточнению пользователя RFL загружается после From the Deep и хукает нашу реализацию, поэтому `>mod_reforged_lite` в очереди FD не используется. В фазе 54 предпочтителен вариант, при котором RFL читает/оборачивает экспортированный в `::FromTheDeep` реестр ссылочных тултипов FD сам; если FD сам вызывает `ModSkillTooltips.addSkills`, вызов ставится в бакет Modern Hooks после Normal queue RFL, но до загрузки классов `scripts/**` (не `MSU.QueueBucket.AfterHooks`). Проверку Prototype до загрузки классов не делать.

## 3. Сводная таблица «функция → API → guard → save → тест»

| Функция | API/файл | Guard загрузки | Сериализация | Основной тест |
|---|---|---|---|---|
| Тип паука AC | `Const.Companions.TypeList/Library`, `companions_library.nut:11-40,79-80,891-919` | `hasMod("mod_AC")` | Числовой Type пишется в encoded name, `mod_AC.nut:1772-1848` | Создать, сохранить, загрузить: тот же Type 28 и Script |
| Предмет без AC | Ванильный `accessory/wardog_item`, `data_014/scripts/items/accessory/wardog_item.nut:create/onEquip/onActorDied:63-109,116-165` | Всегда; AC-ветка отключена | Собственные Name/Wounds; Variant сохраняет `item.nut:704-732` | Инженер выпускает и возвращает паука без AC |
| Предмет с AC | AC foundation в `mod_AC.nut:995-1116,1472-1524` | AC | Type/Level/XP/Wounds/Attributes/Quirks в строке имени | После save/load совпадают все семь групп данных |
| Выпуск только Инженером | Собственный active по подтверждённой схеме `companions_unleash.nut:134-179` | Базовый всегда; AC-поля только под guard | Active `IsSerialized=false`, как у AC (`companions_unleash.nut:6-21`) | Инженер может; Зверолов, Houndmaster и человек без FD-фона не могут |
| XP за убийства | `player.onActorKilled` AC, `mod_AC.nut:636-666`; companion-kill пример `companions_spider.nut:321-342` | AC | XP предмета | Убийство братом и убийство пауком дают XP ровно один раз |
| Level/attributes | `addXP/updateLevel`, `mod_AC.nut:1549-1701` | AC | Level, XP, восемь Attributes | Несколько уровней подряд, затем save/load |
| Quirks | Собственный whitelist поверх AC `updateLevel`; глобальные пулы `companions_quirks.nut:6-84` | AC | Новый quirk — в конец Serialize/Deserialize | На 100+ повышениях нет запрещённого/неизвестного ID |
| Сброс развития | Отдельный usable item, штатный `item.onUse(_actor,_item)`, `item.nut:700-702`; callback `character_screen.nut:1004-1037` | AC + выбранный FD Инженер | Результат сохраняется стандартным AC serializer | Уровень/XP/attributes/quirks сброшены; имя/variant/Wounds сохранены; не-Инженер получает отказ |
| Бесплатные Wounds AC | Wrapper `asset_manager.update`; прямое изменение в `mod_AC.nut:35-69` | AC | Wounds восстанавливаются из сейва | Час без Инженера/инструментов не меняет Wounds |
| Бонусы предысторий | `getGenericTooltip/getTooltip/onUpdate/onAnySkillUsed` собственных backgrounds | `hasMod("backgroundBonuses")` | Нет полей: свойства пересчитываются | Каждый из 10 фонов: с BB бонус есть, без BB отсутствует |
| Аура Тана | `onCombatStarted` background + ally effect `onUpdate`; вызов у player `player.nut:761-768` | BB | Эффект `IsSerialized=false`, `IsRemovedAfterBattle=true` | Сосед получает решимость; после отхода/смерти Тана теряет |
| Ссылочные тултипы | `ReforgedLite.ModSkillTooltips.addSkills/addTerms`, `mod_skill_tooltips.nut:32-39,150-187` | RFL | Реестр статический, save-полей нет | Все ссылки открываются; без RFL обычный текст |
| Гарнизоны FD-локаций | `location.setDefenderSpawnList/createDefenders`, `location.nut:131-168,611-701` | Базовый мод | Список восстанавливается в onDeserialize; Troops уже в save | Бой и повторный вход с RFL и без него |
| Raidable-пристройки захваченных городов | RFL `attached_location.createDefenders/onDeserialize`, `RFL/.../attached_location.nut:116-138,179-206` | RFL + владелец FD | Фактические Troops сериализуются; список повторно назначается после load | После save/load защитники FD, без дублей |
| Мятежники | Только их собственные entity/equipment файлы | Не зависит от RFL | Обычный контрактный snapshot | Гарнизонная интеграция не добавляет им табарды |

## 4. Animal Companions 2

### 4.1. Новые записи строго в конец

Текущий последний `TypeList.XXMobAnkheg = 27`; `Library` имеет 28 записей с индексами 0–27 (`companions_library.nut:11-40,79-80,891-920`). Поэтому:

| Реестр | Добавление | Позиция/значение |
|---|---|---|
| `Const.Companions.TypeList` | `FDMechanicalSpider = 28` | После `XXMobAnkheg`; числа 0–27 не меняются |
| `Const.Companions.Library` | Запись паука с `Type = 28`, `ID = "accessory.fd_mechanical_spider"` | `Library.push(...)`, индекс 28 |
| `Const.Companions.SerializeQuirks` | `"quirk.fd_optimized_assembly"` | После `quirk.regenerative`, индекс 65 |
| `Const.Companions.DeserializeQuirks` | `"scripts/skills/effects/fd_optimized_assembly_quirk"` | После `companions_regenerative`, индекс 65 |

Индексы 0–64 двух quirk-массивов соответствуют друг другу по текущему коду (`companions_quirks.nut:85-158,159-232`). Их порядок критичен: serializer сохраняет числовой `find(ID)`, deserializer использует его как индекс пути (`mod_AC.nut:1772-1784,1821-1827`). Новые ID вставляются только в конец и строго на одинаковую позицию.

`ClassToType` и `AttainableQuirks*` не получают глобальных FD-записей. Первая таблица открыла бы универсальное приручение; вторые — выдали бы механические quirks органическим компаньонам.

### 4.2. Запись Library

Обязательные поля подтверждены полным примером сетеплёта (`companions_library.nut:410-439`) и потребителями в foundation:

- `ID`, `Type`, `Name`, `NameUnleashed`, `Description`, `DescriptionUnleashed`;
- `IconLeashed(variant)`, `IconUnleashed`, `Value`, `PartyStrength`, `MaxPerCompany`, `Variant()`;
- непустой `BasicQuirks` и восемь `BasicAttributes`, `PreferredAttribute`;
- `Script` на собственный тактический класс паука, `ArmorScript = null`;
- звуки, `Unleash` и `Leash`; `Unleash.onActorDied = true`.

`setType` читает именно эти поля, заполняет Name/Variant/Attributes/Quirks и вызывает `updateCompanion` (`mod_AC.nut:setType:1077-1100`). `updateCompanion` затем берёт ID/Description/Value/Script/ArmorScript/sounds (`1106-1116`). Пустых Script или звуковых массивов быть не должно: выпуск и inventory sound индексируют их напрямую (`companions_unleash.nut:144-158`; `mod_AC.nut:1177-1180`).

`Name()` выбирает из собственного `Const.Strings.DwarfSpiderNames`; он не смешивается со `SlitherachnoNames`. Базовые характеристики, PartyStrength, MaxPerCompany и стоимость остаются предметом балансировки фазы 55/61, а не исследовательским фактом.

### 4.3. Один тактический класс, два предметных режима

Собственный `fd_mechanical_spider` уже содержит общий признак `racial.fd_mechanism`, естественную броню 50 и особую усталость из 08A–08B. Фаза 55 добавляет в этот же класс методы, ожидаемые AC:

- `setItem`, `setName`, `setVariant` — вызовы выпуска (`companions_unleash.nut:144-152`);
- `applyCompanionScaling` — перенос восьми Attributes и Quirks по образцу `companions_spider.nut:402-431`;
- `onActorKilled` — распределение XP, если паук сам убил цель (`companions_spider.nut:321-342`);
- `onDeath` — отвязка Item и удаление аксессуара при окончательной гибели, как у AC (`companions_spider.nut:274-293`).

После переноса Attributes:

1. BaseProperties получает HP/Stamina/etc предмета; Armor остаётся `[50, 50]`, а не значение 20 из органического сетеплёта.
2. `FatigueRecoveryRate` и обычные приросты не включаются; после добавления Quirks вызывается `FD_syncDamageFatigue`.
3. Skills обновляются, затем текущие HP инициализируются от итогового MaxHP; только после этого штатная логика применяет `(100 − Wounds)%`. Это учитывает HP-mult quirks вроде Colossus, чей `onAdded` обращается к `setHitpoints` (`data_014/scripts/skills/perks/perk_colossus.nut:16-29`).
4. Мораль остаётся `Ignore`; собственный setter не разрешает Confident/Fleeing. Проверка Houndmaster в общем AC-навыке не используется.

Фабрика предметов изолирует save-класс:

- без AC — `scripts/items/accessory/fd_mechanical_spider_item`, базовый выпуск и Wounds;
- с AC — `scripts/items/accessory/fd_ac_mechanical_spider_item`, наследник ванильного `wardog_item`, к которому AC применяет foundation (`mod_AC.nut:1853-1855`).

Оба используют один actor Script. Основной мод не ссылается на AC-классы в inherit; `Const.Companions` читается только внутри AC-ветки. Поддерживается новая кампания с неизменным набором модов; удаление AC из уже существующего сейва с AC-предметом не является отдельной миграцией версии 1.

### 4.4. Выпуск, возврат и смерть

Собственный `fd_unleash_mechanical_spider_skill` повторяет подтверждённый spawn path:

```text
isUsable:
  владелец имеет background.fd_engineer
  предмет не выпущен, Script не null, навык ещё не использован
onVerifyTarget:
  целевой тайл пуст
onUse:
  Tactical.spawnEntity(item.getScript(), x, y)
  entity.setItem/setName/setVariant
  faction = PlayerAnimals
  applyCompanionScaling()
  item.setEntity(entity)
  применить Wounds к HP, затем FD_syncDamageFatigue
```

Это последовательность AC `companions_unleash.nut:134-179`, но с FD-guard и без смены морали. Один раз за бой обеспечивается `IsUsed`, сбрасываемым в `onCombatFinished` (`76-100`).

Возврат на поводок сохраняет `Wounds = floor((1 − HitpointsPct) × 100)`, удаляет actor с карты и ставит `item.Entity = null` (`companions_leash.nut:127-140`). После боя `item.onCombatFinished` также сохраняет Wounds и очищает Entity (`mod_AC.nut:1486-1494`). При смерти паука его собственный `onDeath` отвязывает и снимает предмет; при смерти владельца auto-unleash вызывается только если владелец всё ещё проходит FD-Инженер-guard (`1496-1524`).

### 4.5. XP и уровни

AC добавляет опыт аксессуарам всех братьев при убийстве братом и дополнительный killer XP владельцу (`mod_AC.nut:636-666`). `addXP` применяет коэффициент 0.67, GlobalXPMult и ветеранский множитель после 11 (`1549-1590`). Для паука используется этот метод без изменения глобальных коэффициентов; Инженер не получает чужие множители Зверолова/Houndmaster (`1559-1574`).

Если убил сам паук faction PlayerAnimals, его собственный `onActorKilled` повторяет подтверждённое распределение group XP братьям и их аксессуарам (`companions_spider.nut:321-342`). Повторный вызов player-hook за одну смерть исключается тестом; никакого второго FD XP-счётчика не создаётся.

Собственный `updateLevel` сохраняет структуру AC:

- while по `Const.LevelXP` поддерживает несколько уровней за одно начисление;
- PreferredAttribute + два разных случайных атрибута на уровень;
- до 11 включительно один разрешённый quirk за уровень;
- на 11 — `fd_optimized_assembly_quirk` вместо `good_boy`.

Исходный цикл и правила видны в `mod_AC.nut:1670-1700`. Whitelist вычисляется заново с исключением уже имеющихся quirks; исчерпание пула означает только атрибуты, без заполнения запрещёнными значениями.

### 4.6. Запрещённые quirks

| ID | Причина запрета | Источник |
|---|---|---|
| `perk.nine_lives` | При смертельном уроне напрямую восстанавливает 11–15 HP в обход repair-helper | `actor.nut:1586-1594` |
| `quirk.regenerative` | Каждый ход бесплатно добавляет 10% MaxHP | `companions_regenerative.nut:onTurnStart:32-55` |
| `quirk.poison_coat` | Органический яд как случайная особенность механизма; накладывает `goblin_poison` | `companions_poisonous.nut:onTargetHit:39-71` |
| `perk.nimble` | Без body/head item формула даёт 40% входящего HP-урона и не учитывает естественные 50 брони паука | `perk_nimble.nut:getChance:53-71` |
| `perk.stalwart` | Даёт полный иммунитет к отбрасыванию/захвату, которого базовые механизмы по ТЗ не имеют | `perk_stalwart.nut:onUpdate:16-19` |
| `quirk.good_boy` | Органический автоматический quirk 11-го уровня; заменяется механическим | `mod_AC.nut:1695-1698`; `companions_good_boy.nut:1-37` |
| `perk.recover`, любые bleeding/poison/regeneration additions других модов | Не входят в разрешённый whitelist; Recover создаёт active снижения усталости, а новые внешние quirks не проходят аудит по умолчанию | `perk_recover.nut:16-27`; `recover_skill.nut:onUse:53-63` |

Остальные текущие `AttainableQuirks` рассмотрены как кандидаты только после whitelist: `Fast Adaptation`, `Crippling Strikes`, `Colossus`, `Pathfinder`, `Adrenaline`, `Coup de Grace`, `Dodge`, `Hold Out`, `Steel Brow`, `Backstabber`, `Anticipation`, `Relentless`, `Overwhelm`, `Lone Wolf`, `Underdog`, `Berserk`, `Head Hunter`, `Fearsome`, `Killing Frenzy`, `Indomitable`, `Devastating Strikes`, `Battering Ram`, `Sundering Strikes`, `Huge`, `Lucky`, `Berserker Rage`, `Healthy`, `Soften Blows`. Их перечисление здесь не утверждает окончательный баланс; фаза 55 может сузить список, но не расширить его без новой сверки механики.

`Relentless` меняет только FatigueToInitiativeRate и Wait-initiative (`perk_relentless.nut:16-20`), `Berserk` возвращает 4 AP и не восстанавливает fatigue (`perk_berserk.nut:18-49`), поэтому они не создают второй счётчик усталости. Все вызовы `setFatigue` у разрешённых активов всё равно проходят собственный механический setter.

### 4.7. Сброс развития только Инженером

В текущем AC нет retrain/reset-операции: поиск по AC находит только setters и перенос развития при бронировании собак (`mod_AC.nut:907-992,1703-1770`). Поэтому фаза 55 добавляет собственный расходуемый `fd_spider_recalibration_item`.

Подтверждённый UI-путь: если usable item из stash успешно возвращает `true` из `onUse`, `character_screen` удаляет именно source item, обновляет skills и возвращает новые UI data; при `false` показывает ошибку и ничего не удаляет (`data_014/scripts/ui/screens/character/character_screen.nut:general_onEquipStashItem:1004-1037`). Сам аксессуар паука нельзя делать таким usable item: успешный сброс удалил бы паука, а `false` всегда показывал бы ошибку экипировки.

Алгоритм calibration item:

1. Проверить вне боя выбранного `_actor`: `getBackground().getID() == "background.fd_engineer"`; player API подтверждён `player.nut:getBackground:143-146`.
2. Цель — `_item`, если она передана, иначе accessory слот актора, как у wardog upgrade (`wardog_armor_upgrade_item.nut:onUse:69-76`). Требуется Type 28 и `!isUnleashed()`.
3. Сохранить Name, Variant, Wounds. Вызвать `setType(28)` — он сбрасывает Attributes и Quirks на Basic, но не Level/XP/Wounds (`mod_AC.nut:1077-1100`). Затем явно `setLevel(1)`, `setXP(0)`, восстановить Name/Variant/Wounds и вызвать `updateCompanion`.
4. Вернуть `true` только после фактического сброса развитого паука. Повтор на level 1/XP 0/Basic quirks, неправильный владелец/предмет или выпущенный паук → `false`, без удаления calibration item и без изменения паука.
5. Результат сохраняется штатной строкой AC; дополнительного World.Flag или второго serializer не нужно.

`\\TODO [BALANCE]` Определить цену и источник `fd_spider_recalibration_item`; базовый функционал сброса от этого числа не зависит.
`\\TODO [ASSET]` Подобрать или создать иконку calibration item в фазе 55/аудите 00F; пустой путь запрещён.

### 4.8. Сериализация и бесплатное исцеление AC

AC сохраняет не объект Entity, а одну строку: исходное имя + `\nmod_AC=` + Type, Level, XP, Wounds, восемь Attributes и индексы Quirks (`mod_AC.nut:1772-1848`). `Entity`, `Skill` и активные unleash/leash заново создаются при equip; боевая ссылка не сохраняется. `item.onSerialize` отдельно сохраняет Variant (`item.nut:704-732`).

Риски и решения:

- **Новый quirk без обоих массивов:** serializer получает `find(ID) == null`; обе записи обязательны до первого сохранения паука с этим quirk.
- **Пустой Quirks:** BasicQuirks паука намеренно непустой, чтобы не попадать в особый разбор пустого `Q=` (`mod_AC.nut:1821-1827`).
- **Смена Type ID:** запрещена; сейв хранит число, а не строковый ключ.
- **Бесплатное восстановление:** AC каждый hourly update уменьшает Wounds на 2 у equipped/stash companions (`mod_AC.nut:35-69`). Единый FD wrapper `asset_manager.update` из 00D до оригинала запоминает Wounds всех Type-28 предметов, после оригинала восстанавливает их и только затем выполняет собственный оплаченный maintenance. Второй вложенный AC-wrapper не создаётся: иначе внешнее восстановление снимка могло бы отменить уже выполненный платный ремонт. Обычные companions сохраняют AC-правило.
- **Смерть:** уничтожение предмета выполняется в собственном actor.onDeath, поэтому посмертный generic heal не воскрешает и не оставляет «осиротевший» аксессуар.

## 5. BackgroundBonuses

### 5.1. Минимальная архитектура

Общий `FromTheDeep.BackgroundBonuses` всегда существует, но имеет `Enabled = ::Hooks.hasMod("backgroundBonuses")`. Каждый собственный background вызывает его из своих `getGenericTooltip/getTooltip` и боевых callbacks. При `Enabled == false` происходит ранний return к базовому поведению; ни записи в тултипе, ни числового бонуса, ни ауры нет.

Это соответствует структуре BB, но не требует хукать собственные классы глобально. BB подтверждает нужные callback-сигнатуры:

- пассивные свойства — `onUpdate(_properties)` (`miner_background:2300-2304`);
- оружие/щит — `getMainhandItem` или Offhand + `isItemType`, `isWeaponType` (`carpenter_background:3867-3883`; `item.nut:isItemType:131-134`);
- модификатор конкретной атаки — `onAnySkillUsed(_skill,_targetEntity,_properties)` (`assassin_background:168-179`);
- начало боя — `player.onCombatStarted` вызывает skills и items, затем update (`player.nut:761-768`).

Для каждого фона добавляется одна текстовая запись `id = 10`, `type = "text"`, `icon = "ui/icons/special.png"` в оба tooltip-метода, по шаблону BB. Числа остаются существующим `\\TODO [BALANCE]` из `TZ.md` §17.1.

### 5.2. Десять предысторий

| Предыстория | Техническая реализация бонуса | Сериализация/ограничение |
|---|---|---|
| Ратник | `onUpdate`: Offhand не null, `isItemType(ItemType.Shield)` и Condition > 0; небольшой Melee/RangedDefense | Stateless; разрушенный щит не даёт бонус |
| Гренадер | `onAnySkillUsed`: проверка собственного `fd_grenade` либо разрешённого throwing skill; бонус только этой атаки | Не менять урон/дальность остального оружия |
| Громобой | `onAnySkillUsed/onUpdate`: пороховое оружие распознаётся общим FD-helper | Не использовать `Const.Items.WeaponType.Firearm`: в ванильном `config/items.nut` такого enum нет |
| Шахтёр | `onUpdate`: Stamina; при атаке разрешённой киркой — небольшой DamageArmorMult | Не добавлять FatigueRecoveryRate |
| Инженер | Множитель фактического расхода `ArmorParts` в едином maintenance helper | Не создаёт HP и не ускоряет бесплатно; значение не сохраняется отдельно |
| Рунный кузнец | `onUpdate`: Bravery; множитель только дополнительного рунного стихийного урона в рунном helper | Не складывать с полным +20% «Мастера рун» как второй такой же бонус |
| Каменотёс | `onUpdate`: небольшие Hitpoints и Stamina | После update автоматона не относится к этому фону |
| Туннельный крысолов | `onAnySkillUsed/onUpdate`: цель имеет собственный признак троглодита; шахтный terrain проверяется подтверждённым LocationTemplate боя | Не определять троглодита по имени или фракции |
| Тан | Только aura-effect союзников, описанный ниже | Нет active Warcry, нет бонуса в базовом моде |
| Автоматон | Множитель цены гильдии либо расхода `ArmorParts` в уже существующих quote/maintenance helpers | Не добавлять HP recovery; скидка применяется один раз |

**Огнестрел:** ванильная ручница возвращает `getAmmoID() == "ammo.powder"` (`handgonne.nut:58-61`), базовый weapon — пустую строку (`weapon.nut:113-116`). FD-огнестрел использует тот же AmmoID, поэтому helper распознаёт его по `getAmmoID` и/или собственному сериализуемому item flag; несуществующий `WeaponType.Firearm` не используется. Существующее упоминание этого enum в BB зависит от чужого расширения и не является ванильным API.

**Граната:** ванильный fire bomb — `ItemType.Tool`, а не Throwing Weapon (`fire_bomb_item.nut:create:3-20`). Поэтому проверка только `WeaponType.Throwing` пропустила бы FD-гранату; собственный skill/item ID проверяется явно.

### 5.3. Аура Тана без накопления и устаревших эффектов

На `onCombatStarted` собственный Tan background проходит `Tactical.Entities.getInstancesOfFaction(actor.getFaction())`, как существующие BB-аулы (`pimp_background:2694-2713`). Каждому размещённому союзнику, кроме самого Тана, добавляется `effects.fd_tan_command`.

Эффект:

- `IsRemovedAfterBattle = true`, `IsSerialized = false`, `IsStacking = false`;
- `onUpdate` проверяет живых союзных actors с `background.fd_tan`, `isPlacedOnMap()` и `tile.getDistanceTo(myTile) <= 1`;
- при наличии хотя бы одного добавляет малый Bravery; при отсутствии не добавляет;
- повторные Таны не суммируют несколько одинаковых эффектов; базовое правило — аура не стакается.

Такой расчёт динамичен при перемещении союзника: его собственный `actor.onMovementFinished` завершает skills/items callbacks и обновление (`actor.nut:2698-2701`), а `skill_container.onMovementFinished` вызывает update (`skill_container.nut:954-972`). Дополнительно собственный Tan background в `onMovementFinished` адресно вызывает `ally.getSkills().update()` для всех размещённых союзников той же фракции: при движении самого Тана чужой контейнер сам не обязан пересчитываться. В `onDeath/onCombatFinished` Тана выполняется такой же адресный update союзников; `onDeath` навыка вызывается через `skill_container.onDeath` (`skill_container.nut:925-932`). Поэтому смерть Тана делает проверку ложной сразу после обновления. Не требуется изменять чужие properties из `Tan.onUpdate` или вручную добавлять/удалять эффект после каждого шага.

`\\TODO [BALANCE]` Значение Bravery и окончательное правило нескольких Танов; радиус первой реализации — соседние тайлы (`<= 1`) по ТЗ «соседним союзникам».

### 5.4. Сериализация

Пассивные бонусы вычисляются из background ID, экипировки и текущего боя; новых полей сейва нет. Background skill и его ID сохраняются стандартным roster serializer. Aura — временный боевой эффект, не World.Flag и не постоянный injury. Скидки ремонта участвуют только в новом quote/operation; уже сохранённые HP/Money/ArmorParts остаются фактическими и после load не получают повторную скидку или бесплатную операцию.

## 6. Reforged Lite: ссылочные тултипы

### 6.1. Собственный реестр

Предлагаемый файл: `mod_from_the_deep/integrations/reforged_lite/tooltip_registry.nut`. Он подключается только при RFL и делает:

```text
scope = "mod_from_the_deep"
ReforgedLite.ModSkillTooltips.addSkills([...], scope)
ReforgedLite.ModSkillTooltips.addTerms([...], scope)
```

В `addSkills` входят все player-facing новые актives, effects, perks, traits, racial skills и FD quirks, включая `fd_tan_command` при совместной загрузке BB. Внутренние AI behaviors, контроллеры и технические hidden skills без тултипа не добавляются. Пример оформления отдельного мод-реестра — `RFL/mod_reforged_lite/tooltips/hooks/ac_2/registry.nut:5-22`; guard внешнего мода — `hooks/mod_scourge_of_god/registry.nut:1-23`.

Движок не дублирует исходные описания: он получает готовый массив, пропускает title, линкифицирует text и вызывает parseString (`mod_skill_tooltips.nut:189-209`). Основной мод обязан возвращать полный ванильный тултип и без RFL.

### 6.2. Ссылки и scoped terms

- Ссылки на ванильные навыки: только `Skill+<basename>` существующего файла в `data_014/scripts/skills` или items.
- Ссылки на FD-навыки: файл обязан существовать и быть добавлен в реестр. Для классов вне `scripts/skills` RFL сам добавляет basename в `MSU.NestedTooltips.SkillObjectsByFilename` (`mod_skill_tooltips.nut:154-163`).
- Игровые термины: только существующие `Concept.*` из `RFL/mod_reforged_lite/tooltips/concepts.nut`; новые FD-механики сначала получают собственный Concept или не делаются Concept-ссылкой.
- Названия FD-навыков и все формы склонений — только scope `mod_from_the_deep`, чтобы не протекать в чужие описания. Границы слов и явные формы обязательны (`mod_skill_tooltips.nut:211-267`; `RFL/AGENTS.md:425-434`).
- Не ссылаться на полный Reforged `rf_*`, Reach или отсутствующие RFL-классы. В профиле RFL они прямо перечислены как красные флаги (`RFL/AGENTS.md:363-375`).

Перки имеют отдельный путь через perk-def, поэтому phase 54 проверяет не только тактический `getTooltip`, но и экран дерева перков: RFL разрешает scope через `perk.Script` и ClassScopes (`RFL/AGENTS.md:497-503`; `mod_skill_tooltips.nut:150-153,175-179`).

### 6.3. Порядок и сериализация

FD-реестр вызывается после RFL load, но в период регистрации RawHooks. `addSkills` не требует уже загруженного Prototype. Дополнительные оверлеи в AfterHooks не нужны. Реестр статический, save-полей нет; изменение текста не меняет формат сейва.

## 7. Reforged Lite: гарнизоны

### 7.1. Базовый ванильный механизм

`location` хранит `DefenderSpawnList`, `Resources`, `DefenderSpawnDay` (`data_014/scripts/entity/world/location.nut:1-30`). `setDefenderSpawnList` — простой setter (`131-134`), а `createDefenders` выбирает party по Cost/Resources и заполняет Troops через `Const.World.Common.addTroop` (`611-701`).

Собственные классы From the Deep:

| Объект | Список |
|---|---|
| Аванпост-settlement | `Const.World.Spawn.FD_SettlementDefenders` |
| Полевой лагерь/редут | `Const.World.Spawn.FD_RegularDefenders` |
| Разлом/шахтёрская локация | Подходящий смешанный FD-список регуляров/механизмов/троглодитов по фазам 25 и 40B |
| Захваченное settlement | `FD_SettlementDefenders` после смены владельца |
| Мародёрское логово | Отдельный `FD_MarauderDefenders`, без регулярных табардов |

Эти списки назначаются в `create` собственного класса и повторно в `onDeserialize` после родителя. Причина: `location.onSerialize` сохраняет DefenderSpawnDay/Resources/Banner/Loot, но не сам SpawnList (`location.nut:703-725`). Сгенерированные Troops уже сохраняются с EntityType ID/Variant/Strength/Script (`world_entity.nut:onSerialize/onDeserialize:714-727,753-803`), поэтому после load нельзя заново вызывать `createDefenders` или очищать живой список.

Cost всех party рассчитывается в собственной конфигурации фаз 25–26; RFL для базовых FD-гарнизонов не требуется.

### 7.2. Что именно добавляет RFL

RFL делает военные и производственные attached locations raidable и назначает им Noble/Southern/Militia/HD-списки (`RFL/mod_reforged_lite/hooks/entity/world/attached_location.nut:179-188,246-271`; примеры военных файлов в `attached_location/wooden_watchtower_location.nut:15-20`). При загрузке RFL восстанавливает своё raidable-состояние (`attached_location.nut:116-138`), поэтому однократной замены при захвате недостаточно.

FD integration wrapper на `attached_location.createDefenders/onDeserialize`:

1. Ранний return, если `getSettlement()` null или владелец settlement не FD-фракция/не имеет сохранённого FD-захвата.
2. Для FD-владельца выбрать список по типу пристройки: регулярный гарнизон для военной, меньший settlement/auxiliary список для производственной; мародёры не добавляются.
3. Вызвать оригинальный `createDefenders` с уже назначенным FD-списком либо назначить его после RFL onDeserialize, не трогая существующие Troops.
4. Не менять `IsRaidable`, lockdown, faction и combat callbacks RFL; интеграция отвечает только за состав.

Предпросмотр и бой используют один список: `location.getTooltip` и `onBeforeCombatStarted` оба вызывают `createDefenders` при истёкшем сроке (`location.nut:248-255,347-357`). После захвата старые human Troops очищаются один раз самой операцией смены контроля, `DefenderSpawnDay` сбрасывается, и создаётся FD-гарнизон; обычный after-load wrapper ничего не очищает.

### 7.3. Мятежники и совместимость

Гарнизонный wrapper ограничен attached locations мира. Он не хукает `assignRandomEquipment`, tactical actor или spawn всех FD-юнитов. Поэтому сюжетные мятежники остаются в собственных классах без табардов. Проверяются отдельно обычный гарнизон, контрактная засада и оба боя переворота.

## 8. Реестр новых ID

Ниже — предлагаемые новые ID; они не являются существующими API. Для AC позиции обязательны, остальные регистрируются в конец соответствующих конфигов своих фаз.

| ID | Назначение |
|---|---|
| `Const.Companions.TypeList.FDMechanicalSpider = 28` | AC Type, строго после 27 |
| `accessory.fd_mechanical_spider` | Общий игровой ID предмета паука |
| `scripts/items/accessory/fd_mechanical_spider_item` | Базовый предмет без AC |
| `scripts/items/accessory/fd_ac_mechanical_spider_item` | AC-предмет с развитием |
| `scripts/items/misc/fd_spider_recalibration_item` | Расходуемый сброс развития |
| `actives.fd_unleash_mechanical_spider` | Выпуск только Инженером |
| `actives.fd_leash_mechanical_spider` | Возврат с сохранением Wounds |
| `quirk.fd_optimized_assembly` | Строковый ID механического quirk 11-го уровня |
| `scripts/skills/effects/fd_optimized_assembly_quirk` | Script quirk; Serialize/Deserialize index 65 |
| `background.fd_engineer` | Guard выпуска и recalibration; окончательный ID фиксируется фазой 30 |
| `background.fd_tan` | Guard источника ауры; окончательный ID фиксируется фазой 29 |
| `effects.fd_tan_command` | Временный aura-effect союзника |
| `mod_from_the_deep` | Scope FD terms в RFL |
| `Const.World.Spawn.FD_SettlementDefenders` | Гарнизон аванпостов/захваченных поселений |
| `Const.World.Spawn.FD_RegularDefenders` | Гарнизон регулярных полевых локаций |
| `Const.World.Spawn.FD_MarauderDefenders` | Гарнизон логов мародёров |

Существующие AC Types 0–27, Serialize/Deserialize indices 0–64 и порядок FD spawn lists после их создания не меняются.

## 9. Риски совместимости

1. **Отсутствующие классы AC.** Любой `inherit("scripts/companions/...")` в базовом скрипте создаёт скрытую зависимость. Используются собственные vanilla-skill классы и guarded data/API.
2. **Универсальное приручение.** Добавление в ClassToType дало бы навык всем управляемым людям; запись не создаётся.
3. **Legacy instance hooks AC.** Основные AC-функции внедрены в accessory/wardog base (`mod_AC.nut:1853-1855`). FD-вариант наследует именно ванильный wardog_item; отдельный неродственный accessory не получит Level/XP serializer автоматически.
4. **Прямое HP/fatigue.** Quirks проверяются на `setHitpoints`, `m.Hitpoints`, `setFatigue`, `m.Fatigue`; после AC scaling всегда вызывается FD sync.
5. **Прямые Wounds AC.** Их нельзя отменить override предмета, поскольку AC пишет `acc.m.Wounds` напрямую; нужен один ограниченный asset_manager wrapper.
6. **Серийные индексы.** Любое добавление quirk только в Serialize или в середину массива ломает старые сейвы. Обе записи добавляются одной правкой в конец.
7. **BackgroundBonuses enum.** `WeaponType.Firearm` не считается ванильным; используется ammo.powder/FD flag. Граната явно Tool.
8. **RFL timeline.** RFL грузится после FD и хукает его; FD не ставит `>mod_reforged_lite` в очередь. Реестр экспортируется в `::FromTheDeep` для RFL либо регистрируется FD до загрузки классов `scripts/**` (без Prototype-guard и без `MSU.QueueBucket.AfterHooks`).
9. **RFL attached onDeserialize.** Повторный RFL setup может вернуть Noble/Southern list; FD guard повторно назначает список после родителя, не пересоздавая Troops.
10. **Дубли гарнизонов.** Очистка разрешена только при фактическом захвате; hover/load не должен добавлять второй набор.
11. **Optional сочетания.** BB aura-effect включается только при BB, но при одновременном RFL добавляется в FD tooltip registry. AC quirk существует только при AC, поэтому RFL-реестр формирует список динамически и не регистрирует отсутствующий AC-only класс.
12. **Миграции.** Версия 1 поддерживает новую кампанию; включение/выключение optional модов в середине сейва не используется как способ обхода guard-тестов.

## 10. Тестовая матрица

### 10.1. Матрица запуска

Каждая строка — новая кампания и отдельная проверка лога на ошибки хуков/отсутствующие классы:

| № | BB | RFL | AC | Обязательный результат |
|---:|---|---|---|---|
| 1 | — | — | — | Базовые предмет/выпуск паука, описания и гарнизоны работают; нет Level UI, retrain, BB-бонусов и ауры |
| 2 | Да | — | — | Все 10 бонусов и aura; базовые гарнизоны без изменений |
| 3 | — | Да | — | FD nested links и гарнизоны; базовый паук без Level/XP |
| 4 | — | — | Да | Паук получает Level/XP/allowed quirks, retrain только Инженером; нет BB/RFL ссылок |
| 5 | Да | Да | — | Aura-effect имеет ссылочный тултип; raidable captured garrisons FD |
| 6 | Да | — | Да | Engineer discount применяется к AC/maintenance один раз; aura работает |
| 7 | — | Да | Да | AC quirks и FD skills имеют рабочие ссылки; Type/Quirks переживают save/load |
| 8 | Да | Да | Да | Все функции вместе; нет дублей XP, ремонта, хуков, гарнизонов и наград |

### 10.2. AC: предмет и бой

1. Создать паука Инженером, проверить DwarfSpiderName, icon, Value, Attributes и непустой BasicQuirks.
2. Выпустить на пустой соседний тайл; повторный выпуск запрещён. Попытка Звероловом/Houndmaster/другим братом запрещена, включая смерть владельца.
3. Вернуть на поводок: Wounds соответствуют HP, Entity очищен, аксессуар остаётся у владельца.
4. Завершить бой без leash: те же фактические Wounds сохранены; следующий бой разрешает выпуск один раз.
5. Убить паука: предмет удалён/отвязан, нет живого Entity или повторного посмертного spawn.
6. Сохранить/загрузить leashed spider: Type 28, Name, Variant, Level, XP, Wounds, Attributes и все Quirks совпадают.
7. Сохранить/загрузить после боя: нет дубликата предмета или второго компаньона.

### 10.3. AC: XP, quirks и особая усталость

1. Брат убивает врага: XP предмета увеличивается по AC один раз; убийство самим пауком также даёт групповой XP без двойного начисления.
2. Начислить XP для нескольких уровней одним вызовом: три attribute roll на уровень, quirks только whitelist, нет пропуска LevelXP threshold.
3. Прогнать достаточно уровней/повторных кампаний, чтобы покрыть весь пул: Nine Lives, Regenerative, Poisonous, Nimble, Stalwart, Good Boy и неизвестные внешние quirks не появляются.
4. На 11 появляется ровно один `quirk.fd_optimized_assembly`; после save/load он остаётся тем же ID и открывает тултип.
5. При 100 HP/200 Stamina DamageFatigue 0; при 50 HP — 100. AC scaling, повторный выпуск, Pathfinder, Adrenaline, Berserk и level-up не создают независимую усталость.
6. Естественная броня остаётся 50 после любого quirk; мораль Ignore, яд/кровотечение/ожог/ванильные injuries не добавляются, разрешённые stun/daze/net/root работают.
7. Час на карте без Инженера и без инструментов не уменьшает Wounds. Обычный wardog в том же отряде сохраняет AC healing.
8. Инженер + ArmorParts уменьшает Wounds/восстанавливает HP ровно на оплаченную величину; без инструментов ремонт останавливается.

### 10.4. AC: recalibration

1. Развитый паук с сохранённым именем/variant/Wounds: Инженер успешно применяет calibration item.
2. После успеха Level = 1, XP = 0, Attributes = Basic, Quirks = Basic; имя/variant/Wounds прежние; source calibration item удалён один раз.
3. Зверолов, Houndmaster, обычный брат и другой FD-фон не могут применить; предмет и паук не меняются.
4. Попытка на другом companion Type, unleashed spider и повтор на уже базовом пауке возвращает false без расхода.
5. Save/load после сброса не возвращает старые Attributes/Quirks и не создаёт второй calibration item.

### 10.5. BackgroundBonuses

1. Для каждой из 10 предысторий сравнить Generic/roster tooltip и фактические properties с BB и без него.
2. Ратник: целый щит даёт бонус, сломанный/снятый — нет; Гренадер: только grenade/заявленный throwing; Громобой: ammo.powder работает, лук/арбалет не получает бонус.
3. Шахтёр/Каменотёс не получают FatigueRecoveryRate; Инженер/Автоматон получают скидку только на фактический расход/quote, без отрицательных ArmorParts.
4. Рунный кузнец: бонус решимости и только дополнительный стихийный урон; «Мастер рун» не дублируется как второй полный бонус.
5. Крысолов: бонус против всех вариантов троглодитов, не против обычного человека с другой фракцией; шахтный бой определяется корректно.
6. Тан: соседний союзник получает Bravery, сам Тан и дальний союзник — нет. После отхода, смерти Тана и завершения боя бонус исчезает.
7. Два Тана не создают неограниченные stacks; load кампании не добавляет постоянный Bravery.
8. Без BB нет ни одного из этих бонусов; в частности, нанятый Тан полностью сохраняет базовое отсутствие коммандирской ауры.

### 10.6. RFL: тултипы и гарнизоны

1. Автоматически пройти все строки FD registry: класс существует; каждый `Skill+` basename и `Concept.*` разрешается кликом без «Key not found».
2. Проверить active/effect/perk/trait/racial и perk-def на экране дерева; без RFL те же описания остаются полными обычным текстом.
3. Проверить русские склонения scoped terms и отсутствие FD-ссылок в описаниях чужих модов.
4. При совместной BB: aura-effect линкифицируется; при совместной AC: mechanical quirk линкифицируется. Без optional владельца эти классы не регистрируются.
5. Аванпост, каждый тип полевого лагеря/разлома, мародёрское логово и захваченный settlement показывают и создают заявленные FD-гарнизоны с RFL и без него.
6. Под RFL захватить settlement с военной и производственной пристройками: после первого создания защитников там FD-состав, старые Noble/Militia/HD не добавляются.
7. Save/load до появления защитников и после их создания: SpawnList снова FD, фактические Troops не дублируются, повторный hover/бой не пересоздаёт их без ванильного срока.
8. Провести бой с локацией, отступить и повторно войти; проверить отсутствие пустого гарнизона и ложного `onCombatLost`.
9. Сюжетные мятежники в засаде и обоих финальных боях остаются без табардов; регулярный гарнизон сохраняет табарды.

## 11. Готовность фаз и TODO

- **53:** подтверждены оба tooltip-пути, stateless property bonuses, ammo.powder вместо несуществующего ванильного Firearm enum и динамическая aura-effect схема.
- **54:** подтверждены RFL `addSkills/addTerms`, внешний scoped registry, правильный таймлайн, ванильный DefenderSpawnList и повторное назначение FD-списков для raidable attached locations после load.
- **55:** подтверждены Type 28/Library, foundation serializer, XP/Level, собственный quirk whitelist, spawn/leash/death lifecycle, запрет AC healing и отдельный calibration item с Engineer guard.

Новых `\\TODO [RECON]` нет. Новые отложенные решения фазы 00E:

1. `\\TODO [BALANCE]` Цена и источник `fd_spider_recalibration_item`; значение Bravery ауры и правило нескольких Танов. Остальные числа бонусов и BasicAttributes уже покрыты реестром `TZ.md` §17.1/§22.2.
2. `\\TODO [ASSET]` Иконка `fd_spider_recalibration_item`; проверить в полном аудите 00F и закрыть в фазе 55. Иконки самого паука, его unleash/leash и mechanical quirk также проверяются общим аудитом ассетов, без выдуманных путей в этом отчёте.
