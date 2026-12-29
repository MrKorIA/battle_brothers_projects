# 00C. Кризис, поселения и дороги

**Статус:** исследование завершено; подтверждён рабочий путь для всего мирового цикла, включая дороги во время кампании. Блокирующих `\\TODO [RECON]` нет.
**Назначение:** техническая основа фаз 36 и 38–43, а также связанной с ними замены бандитских лагерей из фазы 27.
**Границы фазы:** игровой код, сборка и игровые тесты не выполнялись. Ниже — подтверждённое поведение исходников, выбранные алгоритмы, карта сериализации и обязательная тестовая матрица для реализации.

Сокращения путей:

- `data_014` — `Z:\GameMods\Battle Brothers\mods\!project\data_014`;
- ссылки вида `файл:метод:строки` ведут к фактически прочитанному исходнику;
- имена `fd_*`, `FromTheDeep`, `fdCaptureOrder` и ключи новостей ниже — предлагаемые новые ID проекта, а не существующие ванильные API;
- отчёт `mod_horde_invasion/docs/phase0_recon.md` использован как навигатор; выводы ниже перепроверены по `data_014` и текущему коду модов.

## 1. Итоговое решение

1. Кризис встраивается в штатный `GreaterEvil`, а не в отдельный параллельный счётчик. Это сохраняет предупреждение, силу кризиса, ежедневное убывание, новости, амбицию, музыку и завершение кампании (`data_014/scripts/factions/faction_manager.nut:updateGreaterEvil:888-1053`).
2. Для From the Deep добавляются `GreaterEvilType.FromTheDeep = 6` и `GreaterEvilTypeBit.FromTheDeep = 32`. В репозитории значения 5/16 уже заняты Ордой (`mod_horde_invasion/mod_horde_invasion/hooks/config/world.nut:2-4`). В `GreaterEvilTypeBit.All` добавляется бит 32, существующие значения не меняются.
3. Одна постоянная фракция регулярных цвергов создаётся при формировании фракций кампании. Аванпосты появляются только при переходе в Live, после успешного поиска главного места. Дополнительные места не выдаются принудительно: результатом может быть ровно 1, 2 или 3 аванпоста.
4. Горная гряда определяется как связная компонента тайлов `TerrainType.Mountains` по шести соседям. Все аванпосты выбираются на проходимых соседних с ней тайлах одной компоненты, в полосе `0.25H–0.70H` по `SquareCoords.Y` от юга.
5. Дороги строятся подтверждённым способом: `Navigator.findPath` с собственной стоимостью рельефа, затем побитовое добавление `tile.RoadDirections` и создание/обновление спрайта `tile.spawnDetail`. Runtime-прецедент есть в Stronghold (`mod_stronghold_2-russian/scripts/entity/world/settlements/stronghold_player_base.nut:buildRoad:1018-1071`).
6. Стандартную дорожную стоимость ванили копировать без изменения нельзя: у `Mountains` там стоимость **1**, то есть генератор намеренно дешево проводит дороги через горы (`data_014/scripts/mapgen/templates/world/worldmap_generator.nut:buildRoads:2076-2100`). Для From the Deep `Mountains`, `Impassable`, `Ocean` и `Shore` получают нулевую проходимость; путь через горы запрещён.
7. Стартовая волна распределяется как 10 армий у главного аванпоста и по 5 у каждого дополнительного: итого 10/15/20. Первая часть главной волны получает приказы захвата ближайших благородных поселений, остальные — raids/патрули. Точная сила и число ранних захватов остаются предметом `\\TODO [BALANCE]`.
8. Захват реализуется собственным сериализуемым order по образцу `conquer_order`: ванильный order жёстко ограничен `isCivilWar()` (`data_014/scripts/ai/world/orders/conquer_order.nut:onExecute:51-57`). Человеческий `settlement.m.Sprite` не меняется; владелец, баннер и башня меняются отдельно.
9. После победы выставляется постоянный `fd_cold_peace`. Аванпосты и захваченные поселения не возвращаются прежним владельцам. Дипломатия, контракты, найм и магазины переключаются по этому флагу, который не зависит от последующих кризисов.
10. Все списки в `World.Flags` хранятся как индексированные скалярные ключи. `tag_collection` для прочих типов вызывает `writeString`, поэтому массивы и таблицы в нём сериализовать нельзя (`data_014/scripts/tools/tag_collection.nut:onSerialize:86-115`).

## 2. Полный цикл Greater Evil

### 2.1. Что уже делает ваниля

| Элемент | Подтверждённое поведение | Источник |
|---|---|---|
| Поля | `Type`, `LastType`, `TypesUsed`, `Phase`, `NextPhaseTime`, `Strength`, `LastUpdate` хранятся в `m.GreaterEvil` | `data_014/scripts/factions/faction_manager.nut:6-14` |
| Warning | После таймера и при силе отряда ≥160 начинается Warning; для `Random` выбирается конкретный тип | `data_014/scripts/factions/faction_manager.nut:updateGreaterEvil:911-972` |
| Live | После следующего таймера и при силе ≥180 начинается Live; сила равна `GreaterEvilStartStrength` | `data_014/scripts/factions/faction_manager.nut:updateGreaterEvil:973-1001` |
| Война | Каждый новый день сила меняется на `GreaterEvilDailyStrength`; победа откладывается, пока есть активный контракт | `data_014/scripts/factions/faction_manager.nut:updateGreaterEvil:1003-1017` |
| Победа | При `Strength <= 0` добавляется новость конца, `LastType = Type`, `Type = Random`, `Phase = NotSet`, назначается пауза 25–35 дней | `data_014/scripts/factions/faction_manager.nut:updateGreaterEvil:1017-1050` |
| Сила | Базовые значения: старт 125, день −1, армия −2, локация −4, обычный контракт −6, критический −12 | `data_014/scripts/config/factions.nut:10-17` |
| Сейв | Все семь полей Greater Evil сериализуются штатно; собственную дублирующую запись делать не нужно | `data_014/scripts/factions/faction_manager.nut:onSerialize/onDeserialize:1118-1125,1150-1157` |
| Выбор игрока | JS пишет `settings.lateGameCrisis = this.mEvil`; `asset_manager.setCampaignSettings` переносит значение в `GreaterEvil.Type` | `data_014/ui/screens/menu/modules/campaign_menu/new_campaign_menu_module.js:gatherSettings:1062-1076`; `data_014/scripts/states/world/asset_manager.nut:setCampaignSettings:362-377` |
| События | `event_manager.create` инстанцирует все файлы из `scripts/events/events/`; отдельная ручная регистрация каждого файла не нужна | `data_014/scripts/events/event_manager.nut:create:61-77` |
| Новости | `addNews` принимает произвольный строковый ключ, а intro/outro получают его через `hasNews`/`popNews`; новости сериализуются | `data_014/scripts/statistics/statistics_manager.nut:addNews:58-80`; `onSerialize/onDeserialize:109-119,158-168` |

### 2.2. Новые записи для From the Deep

| Запись | Предлагаемое значение и назначение |
|---|---|
| `Const.World.GreaterEvilType.FromTheDeep` | `6`; тип сохраняется в U8, поэтому фиксированное значение подходит новой кампании |
| `Const.World.GreaterEvilTypeBit.FromTheDeep` | `32`; добавляется в `TypesUsed` при победе |
| `GreaterEvilTypeBit.All` | `прежнее значение | 32`; существующие биты не переупорядочиваются |
| `isFromTheDeepInvasion()` | `Type == FromTheDeep && Phase == Live`, по образцу остальных предикатов (`data_014/scripts/factions/faction_manager.nut:41-64`) |
| `crisis_fd_start` / `crisis_fd_end` | Новости для special intro/outro; отдельной регистрации строкового ключа не требуется |
| `crisis_fd_town_captured` | Новость с `Conqueror`, `Defeated`, `City`, по модели `conquer_order` (`data_014/scripts/ai/world/orders/conquer_order.nut:94-100`) |
| `event.crisis.fd_warnings` | `Score` только при `Type == FromTheDeep && Phase == Warning`, по образцу `horde_warnings_event` (`mod_horde_invasion/scripts/events/events/crisis/horde_warnings_event.nut:onUpdateScore:35-57`) |
| `event.crisis.fd_intro` / `fd_outro` | `IsSpecial = true`, высокий score по новости и `popNews` в `onPrepare`, по образцу `horde_intro_event` (`mod_horde_invasion/scripts/events/events/crisis/horde_intro_event.nut:37-48`) |
| `ambition.defeat_from_the_deep` | Предлагается при Live после `make_nobles_aware` и reputation 1500; успех при `Type == Random && LastType == FromTheDeep`, как у ванильной амбиции (`data_014/scripts/ambitions/ambitions/defeat_greenskins_ambition.nut:onUpdateScore/onCheckSuccess:40-69`) |
| `menu-screen.new-campaign.EvilFromTheDeep` | Новый case в `tooltip_events.general_queryUIElementTooltipData`; стандартные case находятся в `data_014/scripts/ui/screens/tooltip/tooltip_events.nut:2030-2140` |
| JS radio | Обёртка `NewCampaignMenuModule.prototype.buildCompanyCrisisSelectionPanel`; при `ifChecked` задаётся `this.mEvil = 6`, tooltip привязывается к новому ID. Подтверждённый паттерн — `mod_horde_invasion/ui/mods/mod_horde_invasion/js_hooks/new_campaign_menu_module.js:5-28` |
| Финал кампании | Ветка `asset_manager.getGameFinishData` для `LastType == FromTheDeep`; без неё общий экран победы не получил бы текст кризиса (`data_014/scripts/states/world/asset_manager.nut:getGameFinishData:1653-1685`) |

Для случайного выбора From the Deep включается в **обе** ветки ванили: неиспользованные типы (`TypesUsed`) и повторный пул с исключением `LastType`. Добавление только в первую ветку сделало бы повторный кризис невозможным (`data_014/scripts/factions/faction_manager.nut:919-970`).

Точный алгоритм в `faction_manager.update`: до оригинала запомнить `OldType/OldPhase/TypesUsed/LastType`; после оригинала обнаружить именно переход `Random + NotSet → Warning`. Пусть `N` — число ванильных кандидатов в той же ветке на основании сохранённых `TypesUsed/LastType`. Если From the Deep допустим, с вероятностью `1 / (N + 1)` заменить выбранный ванильный тип на From the Deep; в остальных случаях оставить результат оригинала. Это даёт равную вероятность каждому из `N + 1` типов, сохраняет фактические таймеры и проверки силы оригинала и не требует собственной копии `updateGreaterEvil`. Для совместимости с другими кризис-модами их кандидаты должны входить в `N`; это проверяется отдельным тестом, а не предполагается автоматически.

### 2.3. Последовательность «новая кампания → холодный мир»

```text
Новая кампания, mEvil = 6 или последующий Random
  → штатный NotSet
  → Warning: толчки, warning event, ни одного аванпоста
  → фактический переход в Live внутри updateGreaterEvil
  → fdEnsureLiveWorld:
       найти главное место и 0–2 дополнительных;
       заранее рассчитать и проверить дорожную сеть;
       если главного места нет — отменить переход, отложить на день;
       иначе создать 1–3 аванпоста, дороги, баннеры, гарнизоны;
       выставить fd_crisis_active, добавить crisis_fd_start;
       выставить военную дипломатию и создать стартовую волну 10/15/20
  → intro event
  → армии, захваты, первая дорога захваченного поселения;
       кризисные контракты Благородных домов, лагеря и разломы;
       −2 за армию, −4 за локацию, −6/−12 за контракты, −1 в день
  → Strength <= 0 и нет активного контракта
  → штатный сброс Type/Phase, LastType = FromTheDeep;
       TypesUsed |= 32, crisis_fd_end;
       fd_crisis_active = false, fd_cold_peace = true;
       прекращение захватов и военного спавна, мирные альянсы;
       удаление человеческих предложений в захваченных поселениях;
       включение найма, магазинов и контрактов цвергов
  → outro event и амбиция завершения кампании
  → постоянный холодный мир, включая последующие другие кризисы
```

Точка интеграции — обёртка `faction_manager.update`: оригинал ежедневно вызывает `updateGreaterEvil` (`data_014/scripts/factions/faction_manager.nut:update:187-213`). Наблюдение после оригинала повторяет более устойчивый к instance-overrides паттерн текущей Орды (`mod_horde_invasion/mod_horde_invasion/hooks/factions/faction_manager.nut:28-64`).

**Правило неудачи размещения.** После того как оригинал перешёл в Live, но до новости и стартовой волны, `fdEnsureLiveWorld` проверяет весь план. Если главного места нет, в том же вызове восстанавливаются `Phase = Warning`, нулевая сила и `NextPhaseTime = now + 1 day`; `fd_crisis_active`, intro и армии не создаются. На следующий день поиск повторяется по всем грядам. Дополнительные аванпосты и дороги включаются в план только после успешной проверки, поэтому не остаётся частично построенной сети. Создание главного аванпоста нельзя заменить молчаливым пропуском: это нарушило бы `TZ.md` §11.2.

Допустимая оптимизация — кэшировать кандидатов во время Warning скалярными ключами, но перед Live заново проверять `IsOccupied`, рельеф и дистанции: за 20 дней другие faction actions могут изменить карту.

## 3. Фракция и создание аванпостов

### 3.1. Регистрация фракции

Регулярная фракция наследует `scripts/factions/faction`, получает динамически добавляемые `Const.FactionType.FromTheDeep`, `Const.Faction.FromTheDeep` и `Const.FactionTrait.FromTheDeep`. Подтверждённый способ дополнения всех связанных массивов — `addFaction` в `mod_Jurchen/scripts/!mods_preload/!config/mod_jin_config.nut:56-101`. Мародёры получают отдельный тип и отдельную фракцию, как требует `TZ.md` §9.1.

Создание экземпляра выполняется в `faction_manager.createAlliances` до ванильного цикла альянсов: `setID(m.Factions.len())`, имя, banner, `setDiscovered(true)`, `addTrait`, `m.Factions.push`. Этот порядок подтверждён `mod_Samurai/scripts/!mods_preload/mod_wushi.nut:createZhujiancunFaction/createAlliances:23-31,67-75`.

Собственный trait содержит только действия From the Deep. Ванильные `FactionTrait.Actions` показывают, что trait автоматически заполняет deck действиями (`data_014/scripts/factions/faction.nut:addTrait:404-413`; `data_014/scripts/config/faction_traits.nut:32-174`).

Особые свойства:

- `PlayerRelation = 0` и `IsRelationDecaying = false` на войне; иначе естественный возврат к 50 со временем сделал бы фракцию союзной игроку (`data_014/scripts/factions/faction.nut:normalizeRelation/updatePlayerRelation:267-280,326-355`);
- постоянный roster тейгов создаётся в `onUpdateRoster` с проверкой целевого размера, а не безусловным `create` при каждом update; `faction.getRandomCharacter()` выбирает работодателя (`data_014/scripts/factions/faction.nut:getRandomCharacter/onUpdateRoster:140-149,639-663,742-744`);
- собственные `getBannerSmall`, `getUIBanner`, `getUIBannerSmall` возвращают ресурсы фазы 36/56C. Базовые методы формируют путь по номерному баннеру, а для строкового world banner используется `BannerPrefix` (`data_014/scripts/factions/faction.nut:getUIBanner/getPartyBanner:70-93`);
- `faction.onSerialize/onDeserialize` сохраняет ID, класс, отношения, альянсы, settlements, units, trait cooldowns и `m.Flags` (`data_014/scripts/factions/faction.nut:onSerialize/onDeserialize:746-839,842-919`). Дополнительные поля мода поэтому хранятся в `faction.getFlags()`, а не в новых несериализуемых `m`-полях.

### 3.2. Правильная последовательность создания settlement

`World.spawnLocation("scripts/entity/world/settlements/fd_outpost", tile.Coords)` создаёт наследника `settlement`. Его `onInit` сам добавляет сущность в `EntityManager.Settlements` (`data_014/scripts/entity/world/settlement.nut:onInit:1915-1919`). Далее:

1. задать имя из последовательности «Железные Врата», «Угольный Бастион», «Каменный Предел»;
2. вызвать `build()` один раз: именно он вызывает `onBuild`, добавляет здания и приписные локации (`data_014/scripts/entity/world/settlement.nut:build:1196-1217`);
3. вызвать `faction.addSettlement(outpost, true)`: это добавляет faction ID, владельца и world banner (`data_014/scripts/factions/faction.nut:addSettlement:371-389`; `data_014/scripts/entity/world/settlement.nut:setOwner:196-207`);
4. открыть settlement при необходимости и обновить дорожные/тепловые свойства после построения сети.

Для runtime-reference Samurai подтверждает `spawnLocation` и `addSettlement` (`mod_Samurai/scripts/!mods_preload/mod_wushi.nut:340-356`), но просто копировать его `onSpawned` недостаточно: `location.onSpawned` создаёт лут, а не здания (`data_014/scripts/entity/world/location.nut:onSpawned:444-528`). Мировой генератор вызывает `updateProperties` и `build` для settlements (`data_014/scripts/mapgen/templates/world/worldmap_generator.nut:refineSettlements:2043-2051`).

Аванпост задаётся как `IsMilitary = true`. В этом случае `settlement.isEnterable` проверяет альянс владельца с игроком и не требует локальной `Settlement`-фракции, которой у аванпоста нет (`data_014/scripts/entity/world/settlement.nut:isEnterable:159-179`). Во время войны он закрыт, при холодном мире открывается дипломатией.

### 3.3. Кандидаты и одна горная гряда

**Построение компонентов.** Один проход по `getMapSize()` с `isValidTileSquare/getTileSquare`; каждый ещё не посещённый тайл `Type == Mountains` запускает flood-fill по `hasNextTile/getNextTile`. Полученный `RangeID` присваивается всей связной компоненте. Эти API используются ванилью для мировых тайлов и дорог (`data_014/scripts/mapgen/templates/world/worldmap_generator.nut:buildRoadSprites:2357-2369`; `mod_Samurai/scripts/!mods_preload/mod_wushi.nut:223-240,259-317`). Гряды через негорной проход искусственно не склеиваются.

**Общий фильтр места:**

- `0.25H <= SquareCoords.Y <= 0.70H`, где `H = getMapSize().Y`; такой же принцип нормализованной полосы применяет Samurai (`mod_Samurai/scripts/!mods_preload/mod_wushi.nut:223-241`);
- `!IsOccupied && !HasRoad && !HasRiver`; эти поля проверяются и в reference (`mod_Samurai/scripts/!mods_preload/mod_wushi.nut:283-296`);
- тип не входит в `Mountains`, `Impassable`, `Ocean`, `Shore`, `Desert`, `Snow`; числовые ID подтверждены `data_014/scripts/config/world.nut:20-41`;
- хотя бы один из шести соседей — `Mountains` текущей компоненты;
- расстояния до уже существующих settlements и выбранных аванпостов не меньше утверждённых минимумов через `tile.getDistanceTo`.

**Главный аванпост.** Дополнительно существует подходящее благородное settlement на расстоянии 4–6, с приоритетом расстояния 5. Оно должно быть живым/активным, не южным, иметь `getOwner() != null` и `getOwner().getType() == FactionType.NobleHouse`. Тип владельца подтверждён `data_014/scripts/factions/noble_faction.nut:create:69-79`, `isSouthern` по умолчанию false у северных settlements и переопределяется южными (`data_014/scripts/entity/world/settlement.nut:isSouthern:84-92`; `city_state.nut:78`). Выбранная цель сохраняется в плане для первых армий.

**Дополнительные аванпосты.** Используют тот же `RangeID`, что и главный. Они не обязаны иметь отдельную цель на расстоянии 5, но должны проходить общие дистанции до settlements и других аванпостов. Недостаток второго или третьего места уменьшает итоговое число, а не переносит аванпост в другую гряду.

### 3.4. Алгоритм выбора 1/2/3 мест

1. Для каждой компоненты собрать главных кандидатов и отдельный способный стать дополнительными frontier-тайлы.
2. Отсортировать главных по числу доступных дополнительных мест, затем по `abs(distanceToNoble - 5)` и стоимости рельефа; случайный tie-break использовать через игровой `Math.rand`, чтобы сохранять разнообразие кампаний.
3. Для каждого главного кандидата попытаться набрать два дополнительных **с возвратом**: после выбора первого пересчитывать дистанции для второго, при неудаче пробовать следующий первый. Это исключает ложный результат «только 2», если жадный первый выбор перекрыл единственную допустимую пару для третьего.
4. Остановиться на первом плане с наилучшим доступным числом мест по приоритетам шага 2. Результат 1 допустим всегда при наличии главного; 2 и 3 создаются только из фактически найденных мест.
5. До создания сущностей рассчитать дороги по §4. Если маршрут к дополнительному месту невозможен, это место исключается и выполняется backtracking. Если остался только главный, дорожная сеть из одного узла валидна.
6. Только после успешной проверки создать settlements, записать ID/координаты и применить дороги. Повторный вызов при `fd_outposts_ready` лишь проверяет существующие ID и не создаёт дубликаты.

`\\TODO [BALANCE]` Утвердить минимальные дистанции дополнительных аванпостов до старых settlements и друг друга, а также допуск «примерно 5» для главного. Для исследования принят диапазон 4–6; Samurai использует запрет `<= 3`, но не доказывает оптимальное значение для From the Deep (`mod_Samurai/scripts/!mods_preload/mod_wushi.nut:288-296`). Проверены: `mod_wushi.nut:191-356`, `worldmap_generator.nut:createSettlements/refineSettlements:1815-1906,2043-2051`, `settlement.nut`, `faction_action.nut:getTileToSpawnLocation:191-356`.

## 4. Дорожная сеть

### 4.1. Подтверждённый путь API

Ванильный генератор:

1. создаёт `navSettings = World.getNavigator().createSettings()`;
2. задаёт `ActionPointCosts`, `RoadMult`, `StopAtRoad = false`;
3. получает путь `World.getNavigator().findPath(from, to, navSettings, 0)`;
4. читает текущий тайл через `path.getCurrent()` и продвигается `path.pop()`;
5. для каждого тайла добавляет направления предыдущего/следующего через `RoadDirections | DirectionBit[dir]`.

Источник: `data_014/scripts/mapgen/templates/world/worldmap_generator.nut:buildRoads:2063-2175`.

Во время кампании Stronghold использует те же вызовы, а затем для каждого тайла делает `clear(DetailType.Road)` и `spawnDetail(RoadBrushes.get(RoadDirections), ZLevel.Road, DetailType.Road, false)` (`mod_stronghold_2-russian/scripts/entity/world/settlements/stronghold_player_base.nut:buildRoad:1018-1071`). Следовательно, отдельный mapgen-only API для фазы 39B не требуется: есть подтверждённый runtime-путь. Сама ванильная генерация спрайтов показывает тот же вызов (`worldmap_generator.nut:buildRoadSprites:2429-2443`).

### 4.2. Стоимость и выбор маршрутов

Базовая таблица берётся из `buildRoads`, но модифицируется:

```text
Impassable = 0
Ocean      = 0
Shore      = 0
Mountains  = 0
Plains     = 10
Swamp      = 50
Hills      = 50
Forests    = 40
Urban      = 1
Farmland   = 30
Badlands   = 30
Tundra     = 10
Steppe     = 10
Snow       = 30
Desert     = 10
Oasis      = 10
RoadMult   = 0.15
StopAtRoad = false
```

Это не новый API, а параметр подтверждённого `findPath`. Нулевая стоимость используется ванилью для запрещённого рельефа (`worldmap_generator.nut:buildRoads:2076-2100`). `TerrainTypeNavCost` без изменений не подходит ещё и потому, что у Mountains там скоростная стоимость 40, а у дорожной таблицы ванили — 1 (`data_014/scripts/config/world.nut:TerrainTypeSpeedMult/TerrainTypeNavCost:64-84,438-445`).

Для двух аванпостов проверяется один маршрут. Для трёх перебираются все три возможных spanning tree; выбирается валидное дерево с наименьшей суммарной стоимостью путей и предпочтением уже существующих дорог. Это гарантирует связность без лишнего цикла. Путь отклоняется, если он пустой, содержит Mountains или занятый промежуточный тайл, либо итоговые направления не имеют brush.

Перед изменением карты все маршруты собираются во временную таблицу `tile.ID -> plannedDirections`, включая пересечения нескольких новых дорог. Для каждого тайла проверяется `RoadBrushes.has(plannedDirections)`. Методы `has/get` и предупреждение при отсутствующем brush подтверждены `data_014/scripts/config/world.nut:477-509`. Только после полной проверки выполняется OR с настоящим `RoadDirections`; частичная дорога через неподдерживаемый перекрёсток не создаётся.

### 4.3. Применение, идемпотентность и связанные обновления

Для каждого затронутого тайла:

1. `RoadDirections |= новые биты` — повторный вызов не меняет значение;
2. `clear(DetailType.Road)` — убирается прежний дорожный detail перед одним новым;
3. `spawnDetail(...)` — создаётся актуальный brush;
4. после всей сети для каждого settlement вызывается `updateProperties`, который пересчитывает `ConnectedTo` и `ConnectedToByRoads`, в том числе через `RoadOnly = true` (`data_014/scripts/entity/world/settlement.nut:updateProperties:1517-1560`);
5. после новых settlements вызываются `World.EntityManager.updateSettlementHeat()` и `buildRoadAmbushSpots()`. Первый пересчитывает влияние settlements, второй — список тайлов у дорог для засад (`data_014/scripts/entity/world/entity_manager.nut:buildRoadAmbushSpots/updateSettlementHeat:138-280`); стартовый вызов засад показан в `world_state.startNewCampaign:1083-1113`.

`ConnectedTo` и `ConnectedToByRoads` сериализуются settlement (`settlement.nut:onSerialize/onDeserialize:2044-2057,2136-2148`), но пересчёт после строительства обязателен для текущей сессии. Созданные связи дополнительно записываются индексированными ключами мода для идемпотентности и диагностики; дорожные биты не удаляются при save/load и не перестраиваются заново.

### 4.4. Дорога первого захваченного поселения

Отдельная операция `fdBuildFirstCaptureRoad(capturedSettlement)`:

- если `fd_first_capture_road_built` уже истинен — возвращает существующий результат, ничего не меняя;
- сортирует аванпосты по `capturedTile.getDistanceTo(outpostTile)` и выбирает ближайший;
- строит маршрут тем же helper, с запретом Mountains и проверкой brush;
- при неудаче не выставляет флаг и пишет явный `logWarning`, чтобы следующий вызов не принял отсутствие дороги за успех;
- при успехе записывает endpoints и выставляет глобальный one-shot флаг, а также `fd_capture_road_built` через `capturedSettlement.getFlags().set(...)`;
- повторный захват/загрузка не дублирует дорогу. Последующие захваты проходят ту же проверку one-shot, но повторно не строят первую дорогу.

Если ближайший аванпост недостижим без гор, операция возвращает `false`; скрытая замена на дальний аванпост или прямая линия не разрешена. Это тестируемый географический отказ, а не отсутствие API.

## 5. Армии, захваты и мародёры

### 5.1. Стартовая волна и последующий спавн

`faction.spawnEntity` принимает tile, имя, флаг уникального имени, spawn template и ресурсы, назначает фракцию и возвращает party (`data_014/scripts/factions/faction.nut:spawnEntity:529-561`). Для From the Deep используются готовые списки фазы 25.

Базовое распределение:

| Аванпосты | Главный | Дополнительный 1 | Дополнительный 2 | Всего |
|---|---:|---:|---:|---:|
| 1 | 10 | — | — | 10 |
| 2 | 10 | 5 | — | 15 |
| 3 | 10 | 5 | 5 | 20 |

Для каждой армии задаётся controller order chain: `move_order` к цели, затем raid или собственный capture, затем возвращение/despawn. Подтверждённый шаблон — `send_greenskin_army_action` (`data_014/scripts/factions/actions/send_greenskin_army_action.nut:onExecute:120-180`) и его адаптация Ордой (`mod_horde_invasion/scripts/factions/actions/send_horde_army_action.nut:128-178`).

Первая ограниченная группа главной волны сразу идёт к сохранённым благородным целям, чтобы не задержать все захваты raids приписных локаций. Остальные армии получают ближайшие targets без `isIsolatedFromLocation` (`settlement.nut:isIsolatedFromLocation:1605-1611`) и исключением home/origin активного контракта по образцу ванильной action (`send_greenskin_army_action.nut:64-109`).

Последующий спавн — собственная faction action с `isFromTheDeepInvasion`, per-outpost `LastSpawnTime`, общим cap живых армий и остановкой при низкой силе кризиса. `getLastSpawnTime/setLastSpawnTimeToNow` существуют у location (`data_014/scripts/entity/world/location.nut:126,202`), cooldown и unit cap — у ванильных army actions (`send_greenskin_army_action.nut:11-29`). Спавн прекращается при `fd_cold_peace`; существующие orders захвата проверяют тот же статус и снимаются.

`\\TODO [BALANCE]` Подобрать силу стартовых армий, число прямых capture-групп, cap последующих армий и cooldown так, чтобы было несколько захватов в первые дни без уничтожения всего соседнего региона. Числа 10/15/20 являются требованием ТЗ, их боевые ресурсы пока не утверждены.

### 5.2. Собственный capture order

`fd_capture_order` наследует `world_behavior` и повторяет только нужную часть `conquer_order`:

- поля `TargetTile`, `TargetID`, `Time`, `Start`, `IsSafetyOverride`, `IsBurning`;
- сериализация координат, ID, времени и override по образцу `conquer_order.onSerialize/onDeserialize` (`conquer_order.nut:30-49`);
- движение через `move_order`, ожидание на цели, защита тайлов активного контракта и отключение бегства армии;
- gate `isFromTheDeepInvasion() && !fd_cold_peace`, после чего order снимается без захвата;
- поиск именно `TargetID` среди `World.getAllEntitiesAndOneLocationAtPos`, как в `destroy_order`, чтобы не захватить случайную соседнюю сущность (`data_014/scripts/ai/world/orders/destroy_order.nut:onExecute:94-128`).

После ожидания:

1. Проверить живой northern settlement с владельцем NobleHouse и отсутствие `fd_captured`.
2. Сохранить прежнего владельца для новости, удалить его ally со локальной `Settlement`-фракцией и его ID из `settlement.m.Factions` через `removeFaction`, как в ванильном захвате (`conquer_order.nut:101-113`).
3. `fdFaction.addSettlement(settlement)` переносит владельца; `fdFaction.addAlly(localSettlementFactionID)` и `localSettlementFaction.cloneAlliesFrom(fdFaction)` воспроизводят дипломатию захвата.
4. `settlement.setBanner(fdFaction.getBannerSmall())` обновляет и сохраняемый `m.Banner`, и brush (`data_014/scripts/entity/world/location.nut:setBanner:238-246`).
5. `settlement.getFlags().set("fd_captured", true)`; основной `m.Sprite` не изменяется.
6. Вызвать общий `fdApplyCapturedVisuals`, добавить `conquered_situation` на 3 дня при необходимости и новость. `conquered_situation` уже реализует сброс магазина и экономические последствия (`data_014/scripts/entity/world/settlements/situations/conquered_situation.nut:18-29`).
7. Вызвать `fdBuildFirstCaptureRoad` ровно через one-shot проверку.

Permanent Destruction не превращает эти settlements в руины: собственный order выполняет захват, а не ветку уничтожения `destroy_order` (`destroy_order.nut:102-116`). Аванпосты используют стандартную для settlements нерушимость `IsDestructible = false` (`settlement.nut:create:734-748`), потому что обязаны остаться в холодном мире.

### 5.3. Сила кризиса при уничтожении

Ванильный `entity_manager.onWorldEntityDestroyed` уменьшает силу только для фракций известных кризисов (`data_014/scripts/entity/world/entity_manager.nut:onWorldEntityDestroyed:329-433`). Нужен after-hook:

- если Live From the Deep, `_isLocation == false` и faction регулярных цвергов — `addGreaterEvilStrength(GreaterEvilStrengthOnPartyDestroyed)`;
- если `_isLocation == true` и faction регулярных цвергов — `addGreaterEvilStrength(GreaterEvilStrengthOnLocationDestroyed)`;
- сохранить ванильные проверки расстояния, союза с игроком и видимого тактического боя, чтобы не начислять силу за далёкие/не игровые уничтожения;
- мародёры не начисляют прогресс победы над регулярным вторжением.

Кризисные контракты фаз 41–42 добавляют `CommonContract`/`CriticalContract` в своих проверенных точках завершения, как ванильные контракты (`data_014/scripts/contracts/contracts/siege_fortification_contract.nut:1543,1600`).

### 5.4. Каждый пятый бандитский лагерь

`build_bandit_camp_action` выбирает один из трёх классов, создаёт его и затем присоединяет к бандитской фракции (`data_014/scripts/factions/actions/build_bandit_camp_action.nut:onExecute:40-90`). Для фазы 27:

- целевой hook только на эту action заменяет выбранный script на соответствующий marauder variant при `(fd_bandit_camps_created + 1) % 5 == 0`;
- counter увеличивается **только после успешного `camp != null`**, поэтому неудачный поиск тайла не пропускает пятый лагерь;
- marauder camp получает `onSpawned`, свой banner и `marauderFaction.addSettlement(camp, false)`, а не bandit faction;
- действие работает во время и после кризиса, потому что gate не зависит от `isFromTheDeepInvasion`;
- `fd_bandit_camps_created` хранится в `World.Flags` и переживает save/load.

Удаление уже созданного ванильного лагеря ради замены не используется: выбор класса происходит до `spawnLocation`, поэтому не возникает ruins/loot/лишних событий.

## 6. Визуал, контрактодатели и холодный мир

### 6.1. Баннер и башня

Основной world sprite человеческого settlement остаётся нетронутым. Владельца меняет `addSettlement`, баннер — `setBanner`. Для каждой приписной локации с `getTypeID() == "attached_location.stone_watchtower" || "attached_location.wooden_watchtower"` общий helper назначает:

```text
m.Sprite          = fd_world_watchtower_01
m.SpriteDestroyed = fd_world_watchtower_01_ruins (если ресурс утверждён; иначе явный ASSET TODO фазы 56C)
body brush        = активный/destroyed sprite по текущему isActive()
lighting brush    = fd_world_watchtower_01_light
```

Сами ID ванильных башен и их `m.Sprite`/lighting подтверждены `data_014/scripts/entity/world/attached_location/stone_watchtower_location.nut:create/onInit:3-13,192-197` и `wooden_watchtower_location.nut:3-13,130-135`. `setActive` выбирает body brush именно из этих полей (`data_014/scripts/entity/world/attached_location.nut:setActive:82-97`). Если у захваченного settlement нет башни, фаза 40A создаёт одну собственную attached location по стандартному `buildAttachedLocation`, который ставит entity, связывает settlement и вызывает `onBuild` (`settlement.nut:buildAttachedLocation:1100-1127`).

`m.Sprite` и lighting ванильной attached location **не входят** в её serializer: сохраняются settlement ID и `IsActive` (`attached_location.nut:onSerialize/onDeserialize:189-224`). Поэтому `fdApplyCapturedVisuals` вызывается и при захвате, и после полной загрузки через after-hook `world_state.onDeserialize`. К этому моменту выполнены десериализации flags, factions, entities и statistics (`data_014/scripts/states/world_state.nut:onDeserialize:3827-3885`), владельца и `fd_captured` можно проверить без угадывания промежуточного порядка.

### 6.2. Контрактодатель и фильтрация контрактов

Ванильная faction action задаёт `contract.setEmployerID(_faction.getRandomCharacter().getID())`, например `destroy_orc_camp_action` (`data_014/scripts/factions/contracts/destroy_orc_camp_action.nut:onExecute:74-80`). Поэтому замена портрета достигается не JS-хаком: мирные FD actions создают контракт от единой FD faction, чей roster состоит из тейгов. `contract` сериализует `EmployerID`, faction, home и origin (`data_014/scripts/contracts/contract.nut:onSerialize/onDeserialize:1635-1656,1715-1736`).

Разделение периодов:

- **Война:** кризисные actions Благородных домов выбирают цели FD и используют благородный roster; восемь адаптированных контрактов остаются фазами 41–42.
- **Захваченные во время войны:** FD faction уже присутствует, но её мирные contract actions gated по `fd_cold_peace`.
- **Холодный мир:** только перечисленные FD actions; человеческие действия локальной Settlement-фракции не создают новых предложений.

Для запрета новых человеческих предложений достаточно точечного override `settlement_faction.isReadyForContract`: если её settlement имеет `fd_captured`, возвращается `false`. Все ванильные contract actions вызывают этот метод перед созданием, тогда как caravan/defence/situation actions продолжают работать (`data_014/scripts/factions/settlement_faction.nut:isReadyForContract:79-89`; пример contract action `destroy_orc_camp_action.nut:onUpdate:14-22`).

Уже открытые человеческие предложения этого конкретного settlement удаляются через `World.Contracts.removeContract` без вызова штрафного `cancel` для игрока. Метод убирает faction contract, вызывает `onClear` и удаляет open contract (`data_014/scripts/contracts/contract_manager.nut:removeContract:141-159`). Активный контракт не отменяется принудительно: capture order заранее отступает с тайлов, используемых активным контрактом, как ванильный order (`conquer_order.nut:61-69`). `settlement.getContracts` собирает предложения всех присоединённых factions, поэтому простой смены владельца для очистки недостаточно (`settlement.nut:getContracts:533-548`).

### 6.3. Найм, магазины и дипломатия после победы

При `fd_cold_peace` однократно:

1. `fdFaction.setPlayerRelation(max(50, текущее))`; альянс игрока начинается с relation ≥20 (`faction.nut:updatePlayerRelation:326-355`).
2. FD и все NobleHouse/Settlement factions обмениваются `addAlly` в обе стороны; сами методы идемпотентны (`faction.nut:addAlly:454-472`). Альянсы сериализуются (`faction.nut:768-773,874-881`).
3. Для каждой захваченной локальной Settlement-фракции повторяется `cloneAlliesFrom(fdFaction)`, поскольку её список был снимком военной дипломатии на момент захвата (`conquer_order.nut:109-127`).
4. Отключаются army/capture actions; caravan, market, tavern и мирные FD contract actions включаются по `fd_cold_peace`.
5. Аванпосты открываются благодаря владельцу-союзнику; здания уже созданы `build()` и сериализуются settlement (`settlement.nut:onSerialize/onDeserialize:2015-2028,2092-2106`).
6. В захваченных settlements перед `settlement.updateRoster` во временную копию `m.DraftList` добавляется небольшой вес предысторий цвергов; после оригинала исходный список восстанавливается. Оригинал клонирует `m.DraftList`, затем даёт attached locations/buildings/situations добавить свои варианты (`settlement.nut:updateRoster:1414-1445`). Аванпосты имеют собственный постоянный DraftList в классе, автоматон в него не входит.

`fd_cold_peace` не вычисляется как `Type == Random`: позднее может начаться другой Greater Evil. Постоянный флаг устанавливается один раз при завершении From the Deep и сохраняет мирную логику независимо от текущего `Type`.

## 7. Карта сериализации

### 7.1. Что сохраняется штатно

| Данные | Механизм и источник |
|---|---|
| Greater Evil | Все семь полей в `faction_manager` (`faction_manager.nut:1118-1125,1150-1157`) |
| FD faction | ClassNameHash, ID, отношения, альянсы, settlements, units, deck cooldowns, `m.Flags` (`faction_manager.nut:1082-1158`; `faction.nut:746-919`) |
| Аванпосты и settlements | World entity по script hash; имя, описание, troops, `m.Flags`; settlement buildings, situations, road connections (`world_entity.nut:714-750,753-836`; `settlement.nut:1993-2067`) |
| Владелец и баннер | Faction settlement list содержит ID и owner flag; `addSettlement/setOwner` повторяется при deserialize (`faction.nut:776-805,883-899`); `location.m.Banner` также пишется (`location.nut:703-724`) |
| Армии и orders | Party пишет controller; controller пишет ClassNameHash каждого order и его state (`party.nut:onSerialize/onDeserialize:477-534`; `world_controller.nut:onSerialize/onDeserialize:164-242`) |
| Работодатель | `EmployerID`, faction, home, origin в contract (`contract.nut:1635-1656,1715-1736`) |
| Новости | Ключ, время и tag collection (`statistics_manager.nut:109-119,158-168`) |
| Башня | Класс attached location, settlement ID и IsActive штатно; FD brush восстанавливается общим helper после load (`attached_location.nut:189-224`) |
| Дороги | Сохранение native tile `RoadDirections` и road detail выполняет движок, отдельного Squirrel-serializer тайла в `world_state` нет (`world_state.nut:onSerialize/onDeserialize:3765-3792,3827-3853`). Runtime Stronghold также не ведёт отдельный road serializer и использует те же tile поля (`stronghold_player_base.nut:1018-1071`). Собственный endpoint journal нужен для идемпотентности, не как замена native save; фактический save/render проверяется в §10 |

### 7.2. Скалярные ключи мода

Все перечисленные ключи — bool/integer/float/string, поддержанные `tag_collection` (`tag_collection.nut:86-151`). Индексирование начинается с 0; новые индексы только добавляются, существующие не переупорядочиваются.

| Ключ | Где | Назначение |
|---|---|---|
| `fd_crisis_active` | `World.Flags` | Live From the Deep инициализирован, защита от повторного старта |
| `fd_cold_peace` | `World.Flags` | Постоянный посткризисный режим |
| `fd_outposts_ready` | `World.Flags` | План settlements успешно создан |
| `fd_outpost_count` | `World.Flags` | 1–3 |
| `fd_main_outpost_id` | `World.Flags` | Железные Врата для сюжета и дорог |
| `fd_outpost_id_0..2` | `World.Flags` | Entity ID каждого аванпоста |
| `fd_outpost_x_0..2`, `fd_outpost_y_0..2` | `World.Flags` | Контрольные координаты и fallback поиск |
| `fd_outpost_range_id` | `World.Flags` | Диагностика единой гряды, не источник новых спавнов после load |
| `fd_initial_wave_spawned` | FD `faction.getFlags()` | Однократная волна 10/15/20 |
| `fd_next_army_spawn_time` | FD `faction.getFlags()` | Ограничение последующего спавна |
| `fd_road_count`, `fd_road_a_0..N`, `fd_road_b_0..N` | `World.Flags` | Журнал endpoints построенных дорог |
| `fd_first_capture_road_built` | `World.Flags` | One-shot дороги первого захвата |
| `fd_captured` | каждый settlement `getFlags()` | Захваченный статус, фильтры найма/контрактов/визуала |
| `fd_capture_road_built` | первое захваченное settlement `getFlags()` | Идемпотентность дороги конкретной цели |
| `fd_bandit_camps_created` | `World.Flags` | Детерминированный каждый пятый новый bandit camp |
| `fd_last_spawn_time` | каждый аванпост `getFlags()` при необходимости | Дополнение штатному `location.LastSpawnTime`, только если action понадобится отдельный канал |

При load ID разрешаются через `World.getEntityByID`, как это делает faction/order deserialization (`faction.nut:886-899`; `occupy_order.nut:onDeserialize:54-67`). Отсутствие живого ID логируется; повторный автоматический спавн аванпоста на load запрещён. Координаты служат проверкой расхождения и не дают права создать дубликат.

## 8. Минимальная карта файлов и хуков

| Место | Изменение | Фазы |
|---|---|---|
| `mod_from_the_deep/config/world.nut` | Новые Greater Evil type/bit, faction/trait/spawn config; записи только в конец | 01, 36, 38 |
| `scripts/factions/fd_faction.nut`, `fd_marauder_faction.nut` | Собственные классы, roster тейгов/мародёров, мирные/военные deck | 36, 38–43 |
| `faction_manager.createAlliances` | Создание двух factions до ванильных альянсов | 36 |
| `faction_manager.update` | Random inclusion, наблюдение Live/end, `fdEnsureLiveWorld`, cold peace | 38–40A, 43 |
| `entity_manager.onWorldEntityDestroyed` | −2/−4 только для регулярной FD faction | 38, 40A–40B |
| `states/world_state.onDeserialize` | Восстановление captured visuals после полной загрузки | 40A, 43 |
| `scripts/entity/world/settlements/fd_outpost.nut` | Статический внешний вид, DraftList, buildings, military enterable | 36–37B |
| `scripts/world/fd_world_placement.nut` | Компоненты гор, кандидаты, backtracking, план 1–3 | 39A |
| `scripts/world/fd_roads.nut` | Единый path/build/render/journal helper | 39B, 40A |
| `scripts/factions/actions/fd_send_army_action.nut` | Последующий спавн, caps, цели | 40A |
| `scripts/ai/world/orders/fd_capture_order.nut` | Сериализуемый захват по TargetID | 40A |
| `settlement_faction.isReadyForContract` | Запрет новых человеческих контрактов только для `fd_captured` | 40A, 43–44 |
| `settlement.updateRoster` | Небольшой FD draft только для captured, без постоянного изменения человеческого списка | 43 |
| `build_bandit_camp_action.onExecute` | Замена класса до spawn и counter только после успеха | 27 |
| `tooltip_events.general_queryUIElementTooltipData` | Только новый case, затем `__original` | 38 |
| JS hook `buildCompanyCrisisSelectionPanel` | Radio From the Deep и `mEvil = 6` | 38 |
| `asset_manager.getGameFinishData` | Текст завершения для `LastType == FromTheDeep` | 38 |
| Собственные events/ambition/contracts/actions | Новые классы, без глобальных хуков на каждый контракт | 38, 41–52B |

Глобальный hook на `conquer_order` не нужен: собственный order ограничивает изменения армиями From the Deep. Глобальный hook на все attached locations тоже не нужен: один post-load проход применяет визуал только settlements с `fd_captured`.

## 9. Риски совместимости и ограничения

1. **Другие Greater Evil моды.** Числа 6/32 свободны в проверенном монорепозитории, но перед совместным запуском с новым кризис-модом нужно проверить отсутствие коллизии и обе ветки Random. Простое суммирование вероятностей из отчёта Орды не является универсальным реестром.
2. **Изменение `updateGreaterEvil` другими модами.** Поэтому старт/конец отслеживаются в `faction_manager.update` после фактического результата, как в текущей Орде; пороги таймера/силы дублировать не требуется. `fdEnsureLiveWorld` выполняется до собственной новости.
3. **Откат при отсутствии главного места.** Оригинал уже очистил news при переходе Live (`faction_manager.nut:973-979`). Поэтому кандидаты желательно подготовить заранее; rollback остаётся гарантией от кризиса без бастиона, а не основным ежедневным сценарием.
4. **Дороги ванили через горы.** Использовать `buildRoads` или его roadCost без изменения нельзя: Mountains = 1. Каждый путь дополнительно проверяется по фактическим тайлам, а не только по возвращённому `!path.isEmpty()`.
5. **Перекрёстки.** OR по одному маршруту может создать направление без brush. Сначала проверяется объединённая сеть, затем меняется карта; `RoadBrushes.get` без `has` дал бы текст «Отсутствует текстура дороги» (`world.nut:498-508`).
6. **Save/load башни.** Изменение только текущего brush недостаточно: `m.Sprite` ванильной башни не сериализуется. Нужны `fd_captured` и повторный `fdApplyCapturedVisuals` после загрузки.
7. **Локальная фракция captured.** Простое удаление NobleHouse не отключает Settlement contracts. Требуются `isReadyForContract == false` и очистка уже открытых предложений без штрафной отмены активного контракта.
8. **World.Flags не является generic table serializer.** Массив ID вызовет `writeString(array)`. Использовать только индексированные scalar keys; не сериализовать WeakTableRef в flags.
9. **Faction roster.** Безусловный `roster.create` в каждом `onUpdateRoster` бесконечно добавляет тейгов; проверка `getSize()` и желаемого состава обязательна (`faction.nut:update:661`).
10. **Road caches.** Без `updateProperties` караваны и `isConnectedToByRoads` увидят старую сеть в текущей сессии; без `buildRoadAmbushSpots` останутся старые засадные тайлы.
11. **Счётчик бандитов.** Инкремент до `spawnLocation` или при `tile == null` нарушил бы правило «каждый пятый созданный», а не «каждая пятая попытка».
12. **Игровая проверка дорог.** Кодовый путь подтверждён, но native tile save/render должен быть проверен на реальном save/load в матрице §10; отсутствие дороги или дубликаты нельзя считать успешным тестом.

## 10. Тестовая матрица для фаз 36 и 38–43

### 10.1. Выбор и жизненный цикл кризиса

1. Новая кампания с явным From the Deep: radio выбран, tooltip виден, `GreaterEvil.Type == 6`; до Warning нет settlements/армий мода.
2. Random: From the Deep выпадает в первом пуле; после победы бит 32 добавлен, повторный пул не зависает и допускает From the Deep снова по правилам `LastType`.
3. `None`: мирные аванпосты, армии и события From the Deep не появляются; флаги старта и холодного мира не выставляются.
4. Warning → Live: warning event один раз, intro один раз, `fd_crisis_active` установлен после готовности главного бастиона.
5. Сохранение в Warning, сразу после Live и до прочтения intro: после load нет повторных settlements, новости/intro не дублируются.
6. Победа при `Strength <= 0` с активным контрактом откладывается до его завершения; затем outro, амбиция и финальный экран имеют текст From the Deep.
7. Запуск следующего другого кризиса не отключает `fd_cold_peace`, найм, магазины и мирные контракты.

### 10.2. Карта с одним найденным местом

1. Главный находится в `0.25H–0.70H`, соседствует с Mountains и имеет благородную цель на 4–6; пустыни/снега/занятые/road/river исключены.
2. Создан ровно один «Железные Врата», `fd_outpost_count == 1`, `fd_main_outpost_id` указывает на него; дополнительные имена не использованы.
3. Стартовая волна ровно 10, живые parties принадлежат одной FD faction и не дублируются после load.
4. Дорожная сеть из одного узла валидна, лишних road details нет; `updateProperties` не сообщает ложную связь.
5. Повторный `fdEnsureLiveWorld` и save/load не создают второй главный.

### 10.3. Карта с двумя местами

1. Оба аванпоста принадлежат одной `RangeID`, имеют правильные имена и минимальные дистанции; третий не создаётся принудительно.
2. Между ними ровно одна связная дорога, стартовая волна 15 = 10 + 5.
3. На горном барьере `findPath` огибает его; каждый тайл результата проверен, ни один не `Mountains`.
4. После save/load дорога видна, `RoadOnly`-путь между settlements существует, journal и `ConnectedToByRoads` совпадают с картой.

### 10.4. Карта с тремя местами

1. Все три в одной гряде; backtracking находит допустимую пару дополнительных мест там, где жадный выбор вернул бы только два.
2. Выбранное spanning tree связно, имеет два ребра и минимальную стоимость из трёх вариантов; волна 20 = 10 + 5 + 5.
3. На пересечении дорог итоговые направления имеют brush; каждый affected tile содержит один road detail после повторного вызова.
4. Существующие дороги не удалены, новые детали не дублируются, засадные тайлы и дорожные связи пересчитаны.

### 10.5. Отсутствие места и дорожные отказы

1. Нет главного кандидата в первой гряде, но есть в другой: выбирается другая гряда; Live не начинается без главного.
2. Нет главного нигде: переход отложен, нет intro/армий/частичных дополнительных settlements; на следующий день поиск повторяется.
3. Нет пути без Mountains: helper возвращает `false`, флаг успеха не установлен, прямой дороги через гору нет, предупреждение присутствует.
4. Итоговый перекрёсток не имеет brush: карта не изменяется частично; выполняется backtracking либо явный отказ плана.
5. После появления препятствия между Warning и Live повторная валидация отклоняет занятый кандидат.

### 10.6. Армии и захваты

1. В первые дни прямые capture-группы двигаются к благородным целям; активный contract home/origin защищает тайл от захвата.
2. Save/load во время движения и ожидания capture восстанавливает `TargetID`, таймер и order; повторного спавна армии нет.
3. После захвата сохраняются человеческий body sprite и settlement entity, меняются owner/banner/башня; `fd_captured` установлен.
4. Permanent Destruction включён: settlement всё равно захвачен, а не уничтожен; аванпост остаётся нерушимым.
5. Первый захват создаёт дорогу к ближайшему аванпосту ровно один раз; последующие захваты и повторный вызов не дублируют её.
6. Уничтожение армии/лагеря регуляров рядом с игроком в бою даёт −2/−4; мародёры и далёкие AI-события не дают прогресса ошибочно.
7. При победе оставшиеся capture orders снимаются, последующий военный спавн прекращается, мирный найм/торговля включаются.

### 10.7. Визуал, работодатель и холодный мир

1. Для settlements с каменной и деревянной башней: после захвата и после save/install/load отображаются FD body и light; активное/руинное состояние не теряется.
2. Settlement без башни получает одну FD attached tower, без дубликата при повторном helper/load.
3. Во время войны кризисный контракт имеет благородного работодателя; после мира FD контракт — тейга из FD roster, `EmployerID` переживает save/load.
4. В captured после перехода нет старых открытых человеческих предложений и новых человеческих contracts; активный контракт игрока не был штрафно отменён.
5. В аванпосте доступны все предусмотренные здания/магазины/найм; в captured — только небольшой FD draft, человеческие основные здания не размножаются.
6. После мира NobleHouse и captured Settlement factions не воюют с FD; мародёры остаются враждебными обеим сторонам.
7. Несколько вызовов `onUpdateRoster` не увеличивают roster тейгов сверх заданного размера.

### 10.8. Мародёрская последовательность и совместимость

1. Четыре успешно созданных обычных лагеря, пятый — marauder; неудачный поиск тайла между ними не меняет последовательность.
2. Save/load после четырёх сохраняет counter; следующий успешный camp снова marauder, уже существующие лагеря не заменяются.
3. Последовательность продолжается после победы; лагерь принадлежит marauder faction и не даёт силу кризиса при уничтожении.
4. Повторить основные сценарии с `mod_horde_invasion` и без него: нет конфликта 5/16 против 6/32, случайные кризисы обоих типов доступны, завершение каждого имеет свой текст.

## 11. Готовность фаз реализации и новые `\\TODO`

- **36:** подтверждены создание фракции/settlement, `build`, владелец, roster, buildings, military enterable и мировые sprite hooks.
- **38:** подтверждены Greater Evil, UI, events/news/ambition, случайный выбор, сериализация и завершение кампании.
- **39A:** выбран алгоритм компонентов гор, фильтров и backtracking для 1/2/3 мест, включая повторный поиск и запрет дубликатов.
- **39B:** подтверждён runtime API дорог и спрайтов; выбраны запрет Mountains, проверка перекрёстков, идемпотентность и обновления связей. **Блокера по дорогам нет.**
- **40A–40B:** подтверждены spawnEntity/order chain, собственный capture, визуал, strength hooks и marauder counter.
- **41–43:** подтверждены источник работодателя, фильтрация человеческих предложений и постоянный cold peace с восстановлением после load.

Новые пометки фазы 00C:

1. `\\TODO [BALANCE]` — минимальные дистанции дополнительных аванпостов до settlements/друг друга и окончательный допуск дистанции главного до благородной цели. Проверены `mod_wushi.nut:191-356`, `worldmap_generator.nut`, `settlement.nut`, `faction_action.nut`.
2. `\\TODO [BALANCE]` — боевые ресурсы 10/15/20 армий, число прямых ранних захватов, cap и cooldown последующего спавна. Проверены `send_greenskin_army_action.nut`, `send_horde_army_action.nut`, `faction.nut:spawnEntity`, `entity_manager.nut:onWorldEntityDestroyed`.

Новых `\\TODO [ASSET]` и `\\TODO [RECON]` фаза 00C не добавила. Мировые ресурсы, включая light/ruins башни, остаются в уже существующем реестре `TZ.md` §22 и закрываются фазами 36/56C, а не этим исследованием.
