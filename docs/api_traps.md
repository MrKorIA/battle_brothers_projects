# Жёсткое правило API и проверенные ловушки

Правило коротко (в корневом `AGENTS.md`): **запрещено выдумывать функции, константы и сигнатуры**.
Каждое использование незнакомого метода/константы сначала проверяется по источникам (grep по
определениям), не подтвердилось — не использовать, спросить или перестроить решение.

## Референс-ваниль `!project/data_014`

Путь: `Z:\GameMods\Battle Brothers\mods\!project\data_014` — полная декомпилированная распаковка
скриптов игры (merged dump `scripts/` из архивов `data_001.dat`–`data_022.dat`, ~3100 файлов `.nut`),
а не только файлы локализации. **Актуальна с 2026-11-07.** Сигнатуры свежие — например, там
`setEscortedEntity( _e, _fastEscort = false )` с двумя параметрами. Незнакомые методы/константы
сверять напрямую grep'ом по определениям в этом каталоге.

**ЛОВУШКА ВРЕМЕНИ:** при следующем обновлении игры референс снова расходится с установленной
ванилью — сигнатуру из него при конфликте перепроверять по установленной игре: извлечь
`scripts/.../X.cnut` из `data_001.dat` → `bbsq.exe -d` (XXTEA-расшифровка, bin лежит в
`Z:\GameMods\Battle Brothers\mods\bbros\bin`) → `nutcracker.exe` (там же) даёт исходник.

Ловушки тактических локаций и скриптованных боёв — в `docs/locations/tactical_location_guide.md`.

## Константы и сигнатуры

- `Const.EntityType.Donkey` не существует (есть `CaravanDonkey`).
- У тайла нет `hasObject()`.
- Скилловый `onDamageReceived(_attacker, _damageHitpoints, _damageArmor)` ничего не возвращает.
- У `CombatInfo` обязателен `TerrainTemplate`.
- `fillVisibility(Player, true)` — отключение тумана войны.
- `Navigator().teleport()` в фазе развёртывания — мёртвая блокировка (игрока расставлять
  `addEntityToMap`, паттерн tutorial_contract).
- `Tactical.getEntityByID()` возвращает обычную таблицу сущности, у неё нет `isNull()`. Если поле
  позже заменяется на `WeakTableRef` (например, `hellpit_tail.m.Body`), начальное присваивание тоже
  оборачивать в `this.WeakTableRef(...)`: иначе проверка `isNull()` падает уже во время `onInit`.
- `createColor` и `doesBrushExist` — нативные функции корня (`::createColor(...)`, `::doesBrushExist(...)`),
  а не методы таблицы сущности. Внутри методов класса сущности `this.createColor`/`this.doesBrushExist`
  находятся через метатаблицу класса, но вызов `actorTable.createColor(...)` из внешнего хелпера падает
  с `the index 'createColor' does not exist` (проверено игровым запуском в фазе 02 From the Deep).
  Аналогично передача сущности/навыка в `typeof x == "instance"` не гарантирована: у сущностей `typeof`
  бывает `"table"` (`docs/api_traps.md` выше). Методы спрайтов (`setBrush`, `varyColor`, `varySaturation`,
  `varyBrightness`, `resetBrush`) вызываются прямо на объекте из `getSprite(...)` — они на спрайте.

## Squirrel-синтаксис

- **Squirrel BB не поддерживает битовые составные присваивания** (`|=`, `&=`, `^=`, `<<=`, `>>=`) —
  ваниль пишет `a = a | b`, иначе парсер падает с «expression expected».
- `clone` — зарезервированное слово Squirrel, его нельзя использовать именем переменной
  (парсер сообщает «expression expected» в позиции выражения; проверено `bbros/bin/sq.exe`); для копий объектов —
  `cloneItem` и т.п. Сам оператор `clone t` делает ПОВЕРХОСТНУЮ копию таблицы: вложенные массивы и таблицы
  остаются общими по ссылке (`c.arr.push(2)` меняет и `t.arr`, проверено `sq.exe`). Не использовать `clone`
  для «безопасного» превью сущности/предмета с последующей мутацией вложенных массивов/таблиц без их явной копии.
- **`<-` и `=` для слотов таблиц:** `t.key <- value` создаёт НОВЫЙ слот, но при существующем ключе просто
  перезаписывает его БЕЗ ошибки (проверено `sq.exe`). А `t.missing = value` по отсутствующему слоту падает
  `the index 'missing' does not exist`. Поэтому новые члены хука (`q.X <- ...`), новые ключи `this.m` (`this.m.MyField <- ...`,
  если их нет в литерале `m` в `create`) объявляются через `<-`; `=` годится для слотов, которые гарантированно уже есть.
  После загрузки старого сейва (где `create` не вызывался) модового ключа в `m` может не быть — читать через
  `"MyField" in this.m` и инициализировать дефолтом, иначе падение `the index ... does not exist`.
- Сырой перенос строки внутри строкового литерала `"..."` запрещён парсером (`Error [newline in a constant]`,
  проверено `sq.exe`) — переносы только через экранированное `\n`. Теги и плейсхолдеры переводов — в
  `docs/texts/glossary_ru.md`.
- **Особенности standalone `bbros/bin/sq.exe` для тестовых стендов** (проверено на прогоне фазы 05):
  `base` и `clone` — зарезервированные слова (нельзя как ключ `{ base = ... }` или `t.base` — переименовывать
  поле в `parent`); `loadfile` на несуществующем файле кидает исключение, а не возвращает `null` (откат путей
  мода на ваниль через `try { loadfile(modPath) } catch (e) { loadfile(vanPath) }`); метода строки `findLast`
  нет; рекурсивный `local function f()` не видит сам себя — объявлять `local f = null; f = function(...) ...;`.
  Важно: `sq.exe` при runtime-ошибке Squirrel возвращает `rc = 0` и печатает `AN ERROR HAS OCCURED` в stderr —
  проверять вывод, а не только код возврата. При моке BB-классов (`inherit`/`new`) алиасы уровней
  (`inst.item`, `inst.weapon`) должны вызывать свои методы с привязкой к реальному инстансу (`f.call(inst, ...)`),
  а не иметь `this` = таблица уровня: иначе виртуальный вызов `this.updateVariant()` внутри `item.onDeserialize`
  находит пустой `item.nut:updateVariant` на алиасе `item` и не зовёт переопределённый метод предмета. Удобная
  обёртка по числу параметров берёт `f.getinfos().parameters.len() - 1` (`this` входит в массив `parameters`).
  Фабрика `new` в моке обязана вызывать `o.create()` (иначе `m.Flags` и поля из `create()` остаются незаполненными).
- **Оператор `in` НЕ смотрит в делегаты** (`"x" in t` вернуло `false` при `t.setdelegate(b)` и `b.x = 1`, проверено
  `sq.exe`): для методов прототипа класса BB писать `("getItems" in item)` ошибочно — проверять метод через
  `typeof item.getItems == "function"` в `try/catch` или `obj[key]`. Для собственного слота таблицы использовать
  `t.rawin("key")` (не бросает при отсутствии, в отличие от чтения `t.missing`).
- На экземплярах нативного Squirrel `class` (`typeof obj == "instance"`) оператор `<-` запрещён («class instances do not
  support the new slot operator») и `setdelegate` принимает только таблицу. Классы BB (`inherit`) кастомные — их методы
  переопределяются в таблице прототипа `q` внутри хука Modern Hooks, а вызов через делегата `inst.method(...)` биндит `this`
  в экземпляр. При захвате оригинала вручную вне `MH.hook` не использовать `@(__original)` (эта привязка работает только
  через Q-обёртку Modern Hooks): сохранять `local orig = q.method; q.method <- function(...) { return orig.call(this, ...); }`.

## Const.AI.Behavior.ID: только динамическая выдача ID

- **Запрещён хардкод индексов поведений и `COUNT` в `Const.AI.Behavior.ID`** (например
  `MSU.Table.merge(::Const.AI.Behavior.ID, { X = 91, COUNT = 92 })`). Поведения выдаются
  только через `::MSU.AI.addBehavior(name, scriptless_name, order, score)` (или собственный
  аналог «берём COUNT, пишем ключ, делаем COUNT++»). Порядок загрузки модов не гарантирован:
  мерж с хардкодом затирает `COUNT` модов, загрузившихся раньше, — их поведения остаются
  в таблице с ID >= урезанного COUNT, и каждый `BehaviorMult[id]` падает
  «the index 'N' does not exist» (ваниль `agent.create()` делает
  `BehaviorMult.resize(Const.AI.Behavior.ID.COUNT)`; повторяется при каждом evaluate ИИ).
  Реальный кейс: скавенский `RatAttackWarpfire = 91, COUNT = 92` (коммит 9adcd30) резал COUNT
  давкула (99 → 92; дальше +3 от других модов → 95) и валил боёв культистов — `ModDavkulSacrificeStick`
  оставался в таблице со значением 95.
- Число в сообщении об ошибке — это ID поведения; «the index 'X' does not exist» в Squirrel
  одинаково выглядит для выхода за границы массива и отсутствующего ключа таблицы.
- Проверка «какие ID реально выданы»: `foreach (k, v in ::Const.AI.Behavior.ID)` —
  целочисленные значения; COUNT должен быть на 1 больше максимального.

## Хуки и перехват чужих модов

- Мод `mod_useful_pack` (`mod_crisis_duration_setting`) полностью переписывает `updateGreaterEvil`
  на уровне инстанса — классовые хуки на него молча в тени; лечится мягкой сортировкой
  `queue(">mod_crisis_duration_setting", ...)` + обёрткой через `mods_hookNewObject` (хуки
  применяются к инстансу в порядке регистрации, см. `mod_hooks/!!redirect.nut`), реакции на смену
  состояния — хуком `update` + флаги `World.Statistics.getFlags()`.
- Обёртки modern hooks обязаны повторять сигнатуру оригинала включая параметры по умолчанию
  (`function update(_ignoreDelay = false)`, а не `update()`), иначе падение «fewer total
  parameters» при загрузке.
- Тот же класс падений — `q.X = @(__original) {...}` по функции, которой НЕТ в классе/предках
  («failed to set function ...: there is no function to set»): modern hooks требует существующий
  оригинал, НОВЫЕ члены объявляются только через `q.X <- {...}` (урок: перенос contract-хука
  Reforged, где `getSecondsRequiredToTravel` — новый метод ванильного класса, в ванили её нет —
  инлайн внутри `getDaysRequiredToTravel`).
- Хуки компонуются только при вызове `__original`: назначение `q.X = @() function() ...` полностью
  заменяет предыдущую реализацию. Если наша обёртка должна примениться после такого хука, добавлять
  мягкий порядок `queue(">mod_msu", ">mod_имя", ...)`. Пример: Reforged Lite так заменяет
  `sling_stone_skill.getTooltip` и заново добавляет предупреждение о ближнем бое.
- В тактическом бою `actor.getBackground()` может возвращать `null` даже при наличии предыстории
  (подтверждено пастухом: `getBackground() == null`, но `hasSkill("background.shepherd") == true`).
  Проверять предысторию через контейнер навыков (`this.hasSkill(...)` в `skill_container` или
  `this.getContainer().hasSkill(...)` в навыке), а не через `actor.getBackground()`.
- `mod_nested_tooltips` полностью заменяет `$.fn.bindTooltip` и показывает предметные тултипы через
  `MSU.NestedTooltip.onShowTooltipTimerExpired/createTooltip`, минуя ванильный `TooltipModule.showTooltip`.
  Горячие клавиши/кастомный рендер нужно подключать к обоим путям; инициализацию обёрток MSU после
  загрузки всех JS делать через `setTimeout(..., 0)`, иначе зависимость от алфавитного порядка модов.
- В `Skill+...` для навыков, читающих характеристики предмета (`split_shield.getShieldDamage` и подобные),
  обязателен контекст `itemId:<id>,itemOwner:<owner>[,entityId:<id>]`. Без него Nested открывает навык
  на пустой кукле, падает и молча возвращает базовый тултип. Контекст добавлять в `tooltip_events`,
  где известны владелец и интерфейс, а не в `item.getTooltip`, который его не знает.
- MSU `getRangedTooltip` безусловно читает `m.AdditionalAccuracy` и `m.AdditionalHitChance`;
  у ванильного `throw_spear_skill` их нет — для Nested-совместимости задавать нулевые значения.
- Нельзя сохранять `entityId` выбранного бойца в `source.data('msu-tooltip-parameters')`: слоты тайника
  переиспользуются при смене персонажа и начинают показывать старую экипировку. Обогащать копию
  запроса (либо восстанавливать исходные параметры в `finally`) и для stash/ground обновлять ID при каждом показе.
- У `firelance` нет ни `MeleeWeapon`, ни `RangedWeapon`: только `Weapon | Ammo`, хотя на экипировке это
  ближнее копьё с `thrust`. При классификации оружия нельзя требовать явный `MeleeWeapon`; для оружия
  без `RangedWeapon` нужен fallback к ближнему бою.
- Ванильный `setupUITooltip` после переноса тултипа под элемент не обрабатывает переполнение нижнего
  края экрана, поэтому последние hint-строки могут быть невидимы. Нужен clamp: при переполнении
  `top=10`, тултип смещается в сторону от источника, затем обе координаты ограничиваются экраном.
  Такой clamp есть в `mod_item_comparison`; в Reforged Lite он применяется ко всем тултипам
  с `.hint-child-text-container` (в том числе к спискам рецептов в `children`).

## Nested Tooltips (`mod_nested_tooltips`) и DummyPlayer вне кампании

- В `mod_nested_tooltips` (`tooltip_events.nut:37`, `general_querySkillNestedTooltipData` — код строки 37 не менялся
  между 0.5.6 и 0.5.7, есть и в 0.5.4/0.5.5) при `item != null` вызывается `::MSU.getDummyPlayer().getItems()`. Но
  `MSU.getDummyPlayer()` создаёт dummy только если `MSU.__canCreateDummyPlayer == true` И `::World.State != null`
  (`msu/utils/~nested_tooltips/globals.nut:3-12`); `__canCreateDummyPlayer` ставится в `true` только в хуке `world_state.init`.
  В тактическом сценарии из главного меню (без загруженной кампании) `getDummyPlayer()` возвращает `null`, и вызов падает с
  `the index 'getItems' does not exist` (`null.getItems()` в Squirrel даёт ровно это сообщение — проверено `sq.exe`).
  Падает ЛЮБОЙ предмет с `item != null` — и экипированный (`isEquipped = true`), и в тайнике (`isEquipped = false`,
  `itemOwner = "character-screen-inventory-list-module.stash"`). В 0.5.7 дополнительно менялся JS передачи `tooltipParams`
  (`setPassThroughData`) и добавлены companion-окна/колбэки, поэтому запросы вложенных навыков чаще приходят с заполненными
  `itemId`/`itemOwner` (даже для тайника), хотя строка 37 сама не менялась.
- Не путать с dummy из коммита `44abeb04`: там чинился `::ItemComparison.getDummyPlayer()` (`ItemComparison.DummyPlayer`),
  у которого условие создания допускает `::Tactical.isActive()` и который раньше падал в `brawler_background.buildDescription`
  на `World.EntityManager`. Этот dummy УЖЕ безопасно создаётся в тактическом сценарии (`setScenarioOnly(true)` +
  `buildAttributes()` в `ItemComparison.getDummyPlayer`). У самого `MSU.__createDummyPlayer()` внутри `setStartValuesEx`,
  поэтому принудительно вызывать его вне кампании НЕЛЬЗЯ — словит ту же ошибку `EntityManager`.
- **Проверенное в игре решение (в `mod_item_comparison`):** оборачивать САМ слот `::MSU.getDummyPlayer` на таблице `::MSU`
  (`ensureNestedTooltipsDummyBridge` — мост ставится идемпотентно по `::MSU.rawin("__ItemComparisonDummyBridge")` из
  `getSkillText` и `onQueryUIItemTooltipData` до показа ссылок навыков). Если оригинальный `MSU.getDummyPlayer()` (вызванный
  через `original.call(this)` с сохранением `this` = `MSU`) вернул не-null — возвращаем его; иначе — `ItemComparison.getDummyPlayer()`.
  Тогда работает и сам `general_querySkillNestedTooltipData` без правок чужого zip (экипировка клона на dummy, поиск навыка,
  возврат `existingItem`), и `getDummyPlayer().getSkills()`/`getID()` на строках 94 и `msu_tooltips.nut:46`.
- **Антипример (проверено в игре — НЕ сработало):** обёртка `general_querySkillNestedTooltipData` на прототипе
  `::getroottable().tooltip_events` через `MSU.QueueBucket.AfterHooks.push` — файл попадал в zip, `AfterHooks` исполнялся
  после `__finalizeHooks`, но вызовы на живом `::TooltipEvents` всё равно уходили в старую функцию строки 37 (в игровом логе
  повторялось падение 0.5.7 с той же строки 37). Не полагаться на позднюю замену метода прототипа `tooltip_events`; замена
  глобального слота на таблице `::MSU` от чтения на этапе исполнения не зависит.

## Сериализация (`onSerialize` / `onDeserialize`) и сейвы

- Ваниль пишет и читает поля **явно и строго в одном порядке** — пример `scripts/items/item.nut:704-732`:
  `onSerialize(_out)` пишет `_out.writeBool`, `writeU16`, `writeF32`, `writeF32`, `writeU8`, `m.Flags.onSerialize`,
  а `onDeserialize(_in)` читает `readBool`, `readU16`, `readF32`, ... в том же порядке. Модовые поля `this.m.*`
  сами в сейв не попадают. Если дописывать поля руками в конец `onSerialize` — читать их в конце `onDeserialize`
  строго в том же порядке; новые поля на старых сейвах читать только с проверкой версии
  `_in.getMetaData().getVersion() >= N` (или версии сейва мода), иначе старый сейв ломает смещение потока чтения.
- **Ваниль НЕ вызывает `create()` при загрузке сейва.** То, что `create()` создаёт/настраивает (модовые поля `m`,
  кэши, автодетект режимов, связи), нужно восстанавливать в `onDeserialize` (у пристроек/предметов смотреть, какие
  хуки ванильного `onDeserialize` или сеттеров срабатывают повторно — `setSettlement` в `onDeserialize` вызывал
  `onSpawned` и накапливал лут в сейве каждый лоад: нужны гард `MSU.Serialization.isLoading` или проверка на уже
  накопленные данные; у Reforged Lite пример `Loot.len() > 2` в пристройках).
- В `world_state.onSerialize` порядок блоков ванили (`world_state.nut:3779-3781`): **`World.Flags` →
  `FactionManager` → `EntityManager`** (затем `Assets` и др.). Если при записи нужно заранее положить список ID
  в `World.Flags`, чтобы он попал в сейв ДО записи менеджеров, ставить запись до `__original` в хуке
  `world_state.onSerialize` (проверенный пример — `HD_BountyHunterIDs` в Reforged Lite).
- **Безопасная альтернатива ручным сдвигам бинарного потока для модов на MSU (есть и в MSU 1.8.0 из референсов, сигнатуры сверены по MSU 1.8.0 и 1.9.0):**
  у экземпляра мода MSU (`this.Mod` у классов/модулей MSU, `::MSU.Mod` у самого MSU, у модов `::<NS>.Mod`) есть аддон
  `.Serialization` (`msu/systems/serialization/serialization_mod_addon.nut`):
  - `<Mod>.Serialization.flagSerialize(_id, _tableOrArrayOrPrimitive, _flags = null)` — сериализует таблицу/массив/
    примитив через `::MSU.Serialization.serialize` и складывает кусками в контейнер флагов (по умолчанию `World.Flags`)
    под своими ключами от `_id` (`FlagSerializationEmulator` — `storeDataInFlagContainer`). Бинарный порядок полей
    ванильного потока при этом НЕ сдвигается!
  - `<Mod>.Serialization.flagDeserialize(_id, _defaultValue, _object = null, _flags = null)` — читает обратно
    (при отсутствии флага возвращает `_defaultValue`).
  - Для штатного `onSerialize` BB-объекта (предмет/скилл/юнит) MSU прямо предписывает: передавать в него эмуляторы
    `<Mod>.Serialization.getSerializationEmulator(_id)` и `getDeserializationEmulator(_id, ...)` (для BB-объектов
    `flagSerialize` бросает `InvalidType` — сообщение в `serialization_system.nut`).
  - `::MSU.Serialization.isLoading()` и `isSaving()` (`msu/utils/serialization.nut`) — проверки фазы сейв/лоад.
  - `Mod.Serialization.isSavedVersionAtLeast(_versionStr, _metaData)` — сравнение версии сейва с версией мода
    (используется самим MSU: `::MSU.Mod.Serialization.isSavedVersionAtLeast("1.1.0", _in.getMetaData())`).
- Интерфейс/JS ↔ SQ и тултипы при сейвах: кастомные `elementId`/`itemOwner`/ссылки держать ASCII и версионируемыми —
  ссылки/ключи в сохранённых сценах событий и предметах переживают ребаланс только если идентификаторы стабильны.

## Спавн, экипировка, контрактные бои

- `assignRandomEquipment` движком НЕ вызывается — только явно (`tactical_entity_manager.spawnNewEntity`
  для отрядов с карты мира, контракты/ивенты руками), голый `Tactical.spawnEntity` в
  событиях/объектах экипировку не раздаёт (лечение: вызов из конца `onInit` юнита — повторный вызов
  безвреден, методы обычно защищены `hasEmptySlot`; слепой вызов на юните без такого метода падает
  с «index does not exist»).
- Из состояний/экранов контракта (их таблицы, `this` = Table) `this.new` недоступен, а
  `this.Contract.new(...)` падает с «the index 'new' does not exist» (подтверждено логом игры;
  `new` резолвится только на `this` методов инстанса) — создавать объекты из стейта/скрина через
  метод инстанса контракта: `this.Contract.myMethod()`, внутри которого обычный `this.new(...)`.
- Скриптованный бой с пустым `CombatInfo.Entities` молча не стартует — `showCombatDialog` считает
  `hasOpponents` по этому списку и при нуле просто выходит (`world_state.nut`), ошибки в логе нет,
  врагов спавнить в `BeforeDeploymentCallback` при этом поздно — начальный гарнизон обязан быть в
  `Entities`, а вот записи `Entities` движок сам экипирует (`setupEntity`: `assignRandomEquipment`,
  фракция из поля `Faction`, поле `Callback` на записи — точка для кастома, паттерн
  `raze_attached_location_contract.nut`; следить за `Variant` — у части troop-таблиц он >0, и тогда
  КАЖДЫЙ боец станет минибоссом).
- Итоговые экраны контракта после боя показывать из `update()` по флагам, которые ставят
  `onCombatVictory`/`onRetreatedFromCombat` (паттерн free_greenskin) — прямой `setScreen`+
  `showActiveContract` из них всплывает ещё в тактике и ломается на карте.
- Конец боя считается по `isNoCombatantsLeft` — только не-`IsNonCombatant` враги держат бой,
  поэтому объекты-цели (бочки и т.п.), которые должны удерживать поле, спавнить с
  `m.IsNonCombatant = false` на инстансе (не трогая класс-зависимость).

## Brush-спрайты трупов

- Порядок вызовов `spawnDetail` в `human.onDeath` не определяет итоговое наложение corpse-спрайтов
  сам по себе: у спрайта в `metadata.xml` есть флаг визуального слоя `f`. Для человеческих трупов
  ваниль использует `64FE` у тела, `64F6` у головы и `64F0` у шлема (референс —
  `bbros/bin/entity_0/metadata.xml`). Если скопировать телесный `64FE` в `_dead`-шлем, голова
  рисуется поверх него. Перед паковкой кастомного corpse-шлема сверять `f` с ванильным шлемом,
  а не с телом; `HideCorpseHead = true` — не исправление слоя, а удаление головы целиком, поэтому
  для открытых шлемов/капюшонов оно не подходит.

## Смерть юнита: оверлеи стрел/дротиков на броне и пересборка кисти

- `human.nut:onDeath` (`data_014/scripts/entity/tactical/human.nut:178-202`) при попадании стрелы или дротика
  безусловно вызывает `_tile.spawnDetail(appearance.CorpseArmor + "_arrows" / "_javelin")` (если `CorpseArmor`
  пуст — `appearance.Corpse + "_arrows" / "_javelin"`) БЕЗ проверки `doesBrushExist`. Если такого sprite ID
  нет в brush, в логе `Unknown Brush requested: ...`, `spawnDetail` возвращает `null`, и `decal.Scale = 0.9`
  падает с `trying to set 'null'` (обрыв `onDeath`, в т.ч. через хуки `mod_AC`/`mod_msu`).
- Вывод: для каждой кастомной брони с непустым `SpriteCorpse` в её brush обязаны существовать
  `<SpriteCorpse>_arrows` и `<SpriteCorpse>_javelin`. PNG может быть общим: в ванили и в
  `from_the_deep_entity` `bust_*_dead_arrows.png` / `bust_*_dead_javelin.png` — отдельные маленькие оверлеи
  стрел/дротика, а не полный труп. Голые тела цвергов (`bust_naked_body_001–003`) такие варианты уже имеют.
- Шлемы такого не требуют: `HelmetCorpse = m.SpriteCorpse` (`helmet.nut:239,255`) и спавнится напрямую без
  суффиксов (`human.nut:259,292`). В ветке обезглавливания `human.nut:284-296` без `doesBrushExist` кладутся
  `_dead` волос и `beard_top` — скрытый `beard_top` должен иметь `HasBrush == false`, а не пустую кисть.
- Записи в `metadata.xml` исходного каталога кисти не попадают в игру от обычного `build.bat` (он упаковывает
  старый бинарный `brushes/<name>.brush`). После правки `metadata.xml` нужен `build_brushes.bat` (или явный
  `bbrusher pack` + перепаковка zip) при закрытой игре и по разрешению пользователя.

## Шлемы и щиты: `ReplaceSprite`, `IconLarge` и варианты

- `helmet.nut:updateAppearance` при `ReplaceSprite == false` (дефолт ванильных шлемов) рисует `SpriteDamaged`
  в `app.HelmetDamage` ПОВЕРХ `app.Helmet` (`helmet.nut:231-235`), а `armor.nut:updateAppearance` всегда
  заменяет `app.Armor = m.SpriteDamaged` (`armor.nut:239-241`). Ванильные `*_damaged` у части шлемов —
  прозрачные оверлеи трещин, а кастомные полноразмерные спрайты с bbox, равным alive — нет. Для полных
  кастомных `*_damaged` обязательно ставить `m.ReplaceSprite = true` (тогда `Helmet = SpriteDamaged`,
  `HelmetDamage = ""`), иначе шлем на кукле задваивается при износе.
- `helmet.nut:updateVariant` склеивает 2-значный `bust_<VariantString>_XX` и кладёт инвентарный PNG в `m.Icon`,
  обнуляя `m.IconLarge` (`""` → `item.getIconLarge()` возвращает `null`, `item.nut:76-79`). Для 3-значных
  номеров (`001`) всегда переопределять `updateVariant` и вызывать его в `create()`. `item.onDeserialize`
  сам вызывает `this.updateVariant()` (`item.nut:731`), поэтому кастомный `updateVariant` без побочных
  эффектов корректно восстанавливает и `Variant`, и пути иконок/спрайтов.
- У щитов (`shield.nut`) нет `SpriteCorpse`: разбитый щит снимается, а на землю падает декаль
  `this.m.ShieldDecal` через `tile.spawnDetail(m.ShieldDecal)` (`shield.nut:245,251`) — это brush sprite ID
  (например `dp_shield_001_destroyed`), а не путь к PNG. Базовый `shield.nut:onEquip` добавляет только
  `generic_item`; наследование напрямую от `scripts/items/shields/shield` требует своего `onEquip` с
  добавлением `scripts/skills/actives/shieldwall` и `scripts/skills/actives/knock_back` (иначе у щита нет
  штатных умений).
- Наследование от конкретных ванильных шлемов/щитов (`full_helm`, `padded_nasal_helmet`, `wooden_shield` и т.п.)
  приносит чужие `onPaint`/`setPlainVariant`/`onPaintInCompanyColors`, которые сбрасывают `m.Variant` на
  ванильные номера (2, 95, 148, bannerID+10) и ломают кастомную нумерацию. Наследоваться от базового
  `helmet`/`shield`/`armor` и брать от ванильной основы характеристики, звуки и флаги `Hide*`/`Vision`.

## Оружие: `ArmamentIcon`, bloodied и экипировка слотов

- На кукле боевой спрайт оружия задаётся полем **`m.ArmamentIcon`**, а не `m.Sprite`: `weapon.nut:updateAppearance`
  (`:421-435`) ставит `appearance.Weapon = m.ArmamentIcon` (для Offhand — `appearance.Shield`) и `TwoHanded` по
  `BlockedSlotType`. `weapon.nut:setBloodied` (`:162-183`) проверяет `doesBrushExist(m.ArmamentIcon + "_bloodied")`
  и ставит этот ID в `appearance.Weapon`/`Shield` (иначе обычный `ArmamentIcon`). Поэтому кастомному оружию в
  `updateVariant()` достаточно ставить `m.ArmamentIcon` (`dp_weapon_XXX`), `m.Icon` и `m.IconLarge` — `m.Sprite`
  в `weapon.nut` не читается, а сериализация `Variant` и `item.onDeserialize → this.updateVariant()` восстанавливают
  всё три поля.
- `item_container.equip` (`item_container.nut:441-512`) НЕ снимает предмет в занятом слоте и для двуручного
  оружия (`BlockedSlotType != null`) требует свободный (`null`, не `-1`) слот в `BlockedSlotType` — иначе молча
  возвращает `false`. Снятие `unequip` двуручного оружия очищает маркер `-1` (`:536-545`); вызов `unequip(null)` /
  `unequip(-1)` — безопасный холостой выход (`:516`), а `getItemAtSlot` при маркере `-1` возвращает `null` (`:168`).
  При замене оружия после `assignRandomEquipment()` снимать Mainhand и Offhand ДО `equip` нового оружия, а щит
  ставить только при `!items.hasBlockedSlot(Offhand)` (или на 1H оружие).
- Для оружия на базе `three_headed_flail.nut` переносить не только навыки `cascade_skill`/`hail_skill`, но и поле
  `m = { LastSkillUse = 0 }` с переопределённым `onDamageDealt` (гард `m.LastSkillUse == Const.SkillCounter`): без
  него износ брони цели `lowerCondition()` сработает на каждый из ударов каскада в одном применении навыка.

## Эффекты на предметах (onEquip/onUnequip)

- Эффект на броне/предмете (тултип + механика, живущие пока предмет надет) вешается override
  `onEquip()` предмета + `this.addSkill(this.new("scripts/skills/effects/..."))` — паттерн
  ванильного оружия (`fighting_spear.nut`), переживает сейв/лоад (SkillPtrs не сериализуются, при
  десериализации предметы переэкипируются).
- ОБЯЗАТЕЛЬНА симметричная явная снятка: override `onUnequip()` с удалением эффекта по ID +
  `skill.getItem() == this` через `removeSelf()` — полагаться на `clearSkills()`/`SkillPtrs`
  НЕЛЬЗЯ: `removeFromContainer()` (передача лута вне unequip) обнуляет контейнер без `onUnequip`,
  и эффект остаётся на актёре навсегда — для эффектов с апгрейдом в `onCombatFinished` это эксплойт
  (апгрейд срабатывает без брони/чужой брони); эффект дополнительно проверяет
  `getItem().getContainer() == getContainer().getActor().getItems()` перед манипуляцией предметом.
- В `onCombatFinished` скилла скилл-контейнер находится в IsUpdating — `Skills.remove()` в это
  время молчаливый no-op, `add()` уходит в отложенный SkillsToAdd, снять скилл можно только
  `removeSelf()`; замена экипированного предмета (unequip + equip нового) внутри onCombatFinished
  безопасна — контейнер сам применит мутации после итерации (образец:
  `mod_Skaven_faction/scripts/skills/effects/warp_shard_upgrade_effect.nut`).
- `armor.nut`/`helmet.nut` переопределяют `isDroppedAsLoot()` с порогами прочности (у врага —
  >30 и ≥25%) — гарантированное выпадение разрушенной вещи даёт флаг `ItemType.Named` (у
  Named-вещей врага условия прочности нет).

## Порт враждебной сущности в компаньона AC (паттерн `companions_xxmob_*`)

- В `onFactionChanged` НЕ копировать ванильный код врага — он либо не флипает спрайт body вовсе,
  либо флипает с `!isAlliedWithPlayer()` (арт собак/людей нарисован лицом вправо), а браши
  вражеских зверей из контент-модов нарисованы лицом влево — союзнику нужен
  `flip = isAlliedWithPlayer()` на все основные спрайты (body/head/injury/body_blood), иначе
  призванный питомец смотрит как враг.
- Класс обязан реализовывать все методы, которые зовут поведения выбранного companions-агента —
  `ai_gruesome_feast` требует `getSize()` (иначе «the index 'getSize' does not exist» в потоковом
  генераторе поведения → «resuming dead generator» → ход юнита не завершается, бой виснет;
  симптом — ошибка при первом же ходе призванного питомца).
- `onUpdate` агента-источника может тащить логику засады (`PreferWait = true` +
  `BehaviorMult[EngageMelee] = 0` у гуля — у ванили ещё и с оговорками: ≤3 раунда, пока гулов
  меньше прочих союзников; условие «гулов меньше» считает флаг «ghoul» у союзников — питомцу без
  флага среди братьев оно вечно true, т.е. неприменимо) — для атакующего питомца засаду вырезают
  целиком, иначе стоит на месте весь бой.
- `ai_engage_melee` сближает НЕ по дальности оружия, а по `Properties.EngageRangeMax/EngageRangeIdeal`
  (дефолт 1/1; авто-подстройка `setEngageRangeBasedOnWeapon` в ванили ниоткуда не вызывается) —
  питомцу с дальнобойной атакой (у жабы язык 3 клетки) в create() агента выставлять
  `EngageRangeMax/Ideal = 3` по паттерну ванильного `ghost_agent`, иначе питомец идёт в рукопашку
  вплотную; осторожность при этом даёт `PreferCarefulEngage = true` (обход вредных тайлов/зон
  контроля) — компромисс «осторожный, но атакующий» (образец: `companions_xxmob_toad_agent`).

## ИИ: движение к дистанции выстрела (`ai_engage_ranged`)

- Ванильный `ai_engage_ranged` подбирает клетку под выстрел ТОЛЬКО по скиллам из своего
  `m.PossibleSkills` (`quick_shot`, `fire_handgonne`, `miasma` и т.д.). Скилл кастомного оружия
  там нет → `m.Skill == null` → условие выбора цели `m.Skill != null && onVerifyTarget(...)`
  всегда ложно → кандидатов 0 → поведение вечный ноль: юнит стоит на месте, только defend/
  retreat/disengage. Симптом: «стрелок/огнемётчик не подходит на дистанцию выстрела».
- Лечение БЕЗ хука на класс (инстанс поведений своего агента): в `onAddBehaviors()` агента
  после `addBehavior(ai_engage_ranged)` — `this.getBehavior(this.Const.AI.Behavior.ID.EngageRanged)
  .m.PossibleSkills.push("actives.<id_скилла>")` (образец: `mod_Skaven_faction/scripts/ai/tactical/
  agents/rat_engineer_agent.nut`). Прецедент глобального хука на класс — nggh (`mod_nggh/hooks/
  ai/tactical/behaviors/ai_engage_ranged.nut`), но он бьёт по всем агентам игры.
- Косвенные ручки агрессивности ванильного ranged-поведения: `EngageDangerTolerance`
  (фильтр клеток `danger > CurrentDanger + 2 + tolerance`; дефолт 0 — не встаёт на клетку,
  до которой враг дойдёт за ход), `OverallDefensivenessMult` (множитель бонуса укрытия за
  союзниками/объектами и «отступления от опасности»). Проверка дальности у клетки идёт через
  `skill.onVerifyTarget`/`isInRange` — `isUsable()` скилла при этом считается от ТЕКУЩЕГО
  тайла юнита (ловушка: скилл, запрещённый «в зоне контроля», ломает оценку клеток, пока юнит
  реально в ЗоК — эвакуацией из ЗоК занимается `ai_disengage`, у инженера скавенов есть footwork).

## Партиклы: циклические конфиги vs разовые эффекты

- В конфигах партиклей `LifeTimeQuantity = 0` означает БЕСКОНЕЧНОЕ горение. Ваниль использует
  такие конфиги только для партиклей тайл-эффектов (`FireParticles`, `MiasmaParticles` — они
  гаснут через `p.die()` при снятии эффекта `Tactical.Entities.removeTileEffect`/
  `updateTileEffects`). Разовые вспышки (`spawnParticleEffect(false, ...)`) требуют конечного
  lifetime: эталон one-shot конфига — `FireLanceRightParticles` (LifeTimeQuantity = Quantity = 230).
  Передать циклический конфиг в one-shot = партиклы висят вечно (реальный кейс: варп-огонь
  скавенов + `spawnWarpExplosion`). Образец one-shot конфига: `WarpFireBurstParticles`
  (`mod_Skaven_faction/scripts/!mods_preload/!config/warhammer_tactical_particles.nut`).
- Эффект огня на земле (эталон — огненная бомба, `throw_fire_bomb_skill.nut`): ставится на ВСЕ
  тайлы зоны, включая занятые, с немедленным поджогом стоящих (`spawnFireOnTile(tile, player, true)`);
  занятые тайлы пропускать или давать шанс <100% — значит в плотном бою огня не будет вовсе
  (нет эффекта → нет тултипа тайла, нет урона в конце хода).

## ИИ: `onBeingAttacked` только для свойств

- `skill_container.buildPropertiesForDefense` вызывает `skill.onBeingAttacked` не только при реальной атаке,
  но и из `getHitchance`/`getExpectedDamage` во время оценки целей AI. В этом методе нельзя менять
  счётчики/состояние, наносить урон, добавлять эффекты или писать в `Tactical.EventLog`: AI получает
  фантомные эффекты, а вызов журнала из вложенного расчёта может завершиться native critical exception.
  Для урона, эффектов, счётчиков и сообщений использовать `onDamageReceived` (попадание) и при необходимости
  `onMissed` (промах): оба вызываются после фактического броска атаки, а не при оценке AI. Общий эффект
  выносить в отдельную функцию, чтобы не дублировать его и не вызывать дважды за одну атаку.
  Пример: `bb_vanilla_plus/scripts/skills/actives/ai_boar_passive.nut`.

## Squirrel: `array.filter`

- Коллбек `array.filter` в BB получает ДВА аргумента — `function(_index, _value)` (или `@(_, _value) ...`).
  Вариант с одним параметром падает с `wrong number of parameters` в момент вызова. Проверено через
  `bbros/bin/sq.exe`: двухпараметрический коллбек корректно фильтрует массив.

## Сценарные бои (Scenarios) vs World.Assets

- Модовые фракции и `Const.FactionAlliance`/`FactionColor`/`FactionBase`: при добавлении фракции в `Const.Faction` с инкрементом `Const.Faction.COUNT` запись в `Const.FactionAlliance` (и параллельные массивы) ОБЯЗАТЕЛЬНО пушится сразу при создании фракции, чтобы её индекс массива равнялся `Const.Faction.<Name>`. В сценариях `tactical_entity_manager` (`getHostilesNum`, `isAlliedWith` и др.) итерирует `i != Const.Faction.COUNT` и берёт `Const.FactionAlliance[i]`: пропуск push в одном моде (кейс: `mod_cultist_config.nut` у davkul) сдвигает массив для всех следующих фракций и даёт `the index '<N>' does not exist` (N = последний индекс фракции, напр. StrongholdEnemies=24 при COUNT=25), а у остальных фракций ломает союзы в сценарии.

- В тактическом сценарии из главного меню `World` существует, но ключей `Assets` и `FactionManager` в нём может не быть (на свежем запуске ключа `Assets` вообще нет — `the index 'Assets' does not exist`), а `World.State` равен `null`. После выхода из кампании `world_state.onFinish` ставит их в `null`, но ключ `Assets` остаётся. Проверка обязательно в два шага: `("Assets" in ::World) && ::World.Assets != null`.
- Вне кампании также нет `World.EntityManager` (`the index 'EntityManager' does not exist`): его дёргает `character_background.buildDescription()` (вызывается в `player.setStartValuesEx()`). Поэтому для служебных/тестовых бойцов в сценарии (превью скиллов предметов и т.п.) `setStartValuesEx` не используем — добавляем предысторию с `setScenarioOnly(true)` + `buildAttributes()` (при `IsScenarioOnly` `buildDescription` выходит сразу). Хуки тултипов (`tactical_helper_addHintsToTooltip` в Stronghold и др.) обязаны проверять `("State" in this.World) && this.World.State != null` до `World.State.getCurrentTown()`.
- Хуки `player.getHiringCost`/`getTryoutCost`/`getDailyCost` и `background.onUpdate`/тултипов, берущие `::World.Assets.getOrigin()` или `getMoney()`, падают в сценарии: `tactical_state` после `m.Scenario.generate()` сам открывает `CharacterScreen` (`showCharacterScreen(true)` -> `convertEntityToUIData` -> `addCharacterToUIData` -> `_entity.getDailyCost()` -> `getCurrentProperties`). Причём `player.setScenarioValues()` выдаёт случайную предысторию из всего `Const.CharacterBackgrounds` (включая модовые хуки на ванильные предыстории, как `disowned_noble`/`peddler` в BackgroundBonuses).
- Тактические сценарии модов в меню «Сценарии» добавляются хуками `main_menu_state` (`scenario_menu_module_onQueryData` — дописать в `__original()` динамический `id` (max существующих ID из `__original()`, но не ниже 22, и строго `< 100` — иначе `loading_screen_onScreenShown` пустит бой в `WorldState`; выбранный ID сохранить в `m`, чтобы `onSiblingAdded` сравнивал с ним, а не с хардкодом), `name`/`description`; `onSiblingAdded` — при своём `SelectedScenarioID` и `_stateName == "TacticalState"` вызвать `tacticalState.setScenario(...)` и выйти ДО `__original`, иначе ванильный `default` перезапишет сценарий на `scenario_combat_basics`). Перезаписывать `scripts/states/main_menu_state.nut` целиком нельзя — ломает чужие сценарии и хуки. Пример: `mod_Skaven_faction/mod_warhammer/hooks/states/main_menu_state.nut`.
