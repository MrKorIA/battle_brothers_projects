# 00D. Контракты, ремонт и гильдия

**Статус:** исследование завершено; подтверждён рабочий путь для обычных контрактов, двухэтапного финала, ремонтных услуг и совмещённого интерфейса гильдии. Блокирующих `\\TODO [RECON]` нет.
**Назначение:** техническая основа фаз 37A–37B и 41–52B.
**Границы фазы:** игровой код, сборка и игровые тесты не выполнялись. Ниже — подтверждённое поведение исходников, выбранные схемы реализации, сериализация и обязательная тестовая матрица.

Сокращения путей:

- `data_014` — `Z:\GameMods\Battle Brothers\mods\!project\data_014`;
- ссылки вида `файл:метод:строки` ведут к фактически прочитанному исходнику;
- имена `fd_*`, `FD_*`, `FromTheDeep` и предлагаемые ключи сохранений ниже — новые ID проекта, а не существующие ванильные API;
- отчёты `mod_horde_invasion/docs/phase4_handover.md` и `phase5_finalization.md` использованы как навигатор; поведение перепроверено по `data_014` и текущему коду Орды.

## 1. Итоговое решение

1. Обычные контракты строятся на штатном наследнике `scripts/contracts/contract`: faction action создаёт предложение, `Offer.end` создаёт мировые цели и активирует контракт, `Running` обрабатывает цель и бой, `Return` выдаёт награду. Отдельного параллельного контрактного менеджера не нужно.
2. Восемь кризисных контрактов адаптируются как собственные классы с сохранением оригинальных состояний и CombatID. У `siege_fortification` и `decisive_battle` нельзя сокращать машину состояний до одного `Running`: их побочные этапы хранятся в активном state и флагах.
3. Пещера — собственная world location, создаваемая через `getTileToSpawnLocation` и `World.spawnLocation`; свиноферма — существующая `attached_location.pig_farm`, которой временно назначаются troops и `setOnCombatWithPlayerCallback`. Цели хранятся как `WeakTableRef`, а в сейве — как entity ID.
4. «Восстание машин» использует модель `return_item_contract`: движущийся/ожидающий party с уникальным target ID. «Пропавший обоз» добавляет физический квестовый груз в inventory party; возчник учитывается отдельным tactical flag. «Сердце прототипа» использует destination settlement и однократную засаду в `Running.update`.
5. Два боя финала проходят внутри одного активного контракта по модели `arena_tournament_contract`: CombatID первого боя переводит контракт в сериализуемый `FinalIntermission`, откуда запускается второй бой. Первый бой не выдаёт лут между этапами.
6. Для точного повтора второго боя после смерти Тана используется отдельный campaign-checkpoint через подтверждённые `World.State.saveCampaign/loadCampaign`. Ваниль не имеет общего in-memory serializer/clone всего актёра; ручной снимок только HP и предметов не восстановил бы погибших, сундук, прогресс и все побочные последствия. Checkpoint сохраняется один раз после завершения первого боя и восстановления фактического расхода ресурсов.
7. После первого боя нужно скорректировать стандартный выход из боя: `world_state.onCombatFinished` перезаряжает оружие и вызывает `refillAmmo`. До этих операций фиксируются заряды/боеприпасы и общий Ammo pool; после возврата на карту они восстанавливаются. HP, броня, травмы, погибшие и уже удалённые расходники остаются фактическими.
8. «Водоотливная станция» получает собственный объект-насос, активный ремонт Инженером и скрытый контроллер раундов/волн. После выполнения ремонта и минимального срока обороны бой принудительно завершается как `EnemyRetreated`; обычное отступление до этого — провал.
9. Гильдия — собственный наследник `building` со `Stash`, который открывает стандартный `ShopDialogModule`. В тот же Squirrel/JS-модуль добавляется панель ремонта только при `Shop.getID() == "building.fd_engineer_guild"`; стандартные покупка/продажа и `onLeaveButtonPressed → Parent.onModuleClosed` сохраняются.
10. HP, временные и постоянные повреждения обслуживаются тремя операциями одного backend-helper. Предпросмотр и списание используют один расчёт цены; повторный callback после успешной операции видит уже здоровое состояние и ничего не списывает.
11. Мировой ремонт использует существующий ресурс `ArmorParts` как инструменты. Ежечасный wrapper `asset_manager.update` вызывает repair-helper только при фактической смене часа; дневное восстановление механических травм находится в их собственном `onNewDay` и не вызывает ванильное лечение.

## 2. Жизненный цикл контракта

### 2.1. Подтверждённый путь

| Шаг | Поведение | Источник |
|---|---|---|
| Создание предложения | Action создаёт класс, задаёт faction/employer и вызывает `World.Contracts.addContract` | `data_014/scripts/factions/contracts/return_item_action.nut:onExecute:36-42`; `hunting_lindwurms_action.nut:onExecute:53-60` |
| Инициализация | `contract.create` создаёт `Flags`, `TempFlags`, states/screens и случайные множители | `data_014/scripts/contracts/contract.nut:create:209-244` |
| Первый показ | `showContract` вызывает `start`; `start` задаёт Home/Origin, intro и state `Offer` | `data_014/scripts/contracts/contract_manager.nut:showContract:316-335`; `contract.nut:start:269-289` |
| Экран | `setScreen` клонирует шаблон, привязывает Contract/Flags и вызывает необязательный `start` | `contract.nut:setScreen:370-430` |
| Выбор | `processInput` получает результат option; строка означает следующий screen, `0` закрывает текущий показ | `contract.nut:processInput:342-368`; `contract_manager.nut:processInput:338-356` |
| Принятие | `Offer.end` получает аванс, создаёт цель, затем `setActiveContract`; переход в `Running` обычно выполняется через `Overview` | `data_014/scripts/contracts/contracts/hunting_lindwurms_contract.nut:Offer:42-108`; `return_item_contract.nut:Offer:51-112` |
| Мировой update | Менеджер вызывает `Active.update`, а базовый класс — `updateSpawnedUnits` и `ActiveState.update` | `contract_manager.nut:update:47-89`; `contract.nut:update:254-267` |
| Смена state | `setState` вызывает `end` старого, привязывает новый, вызывает его `start` и обновляет UI | `contract.nut:setState:432-465` |
| Бой | `startScriptedCombat` закрывает event UI и передаёт CombatInfo в `world_state` | `contract_manager.nut:startScriptedCombat:365-370`; `world_state.nut:startScriptedCombat:1390-1469` |
| Победа/отступление | `tactical_state.onBattleEnded` передаёт CombatID активному контракту; базовый класс перенаправляет callback активному state | `data_014/scripts/states/tactical_state.nut:onBattleEnded:2110-2152,2246-2253`; `contract.nut:onActorKilled/onRetreatedFromCombat/onCombatVictory:968-998` |
| Уничтожение мировой цели | `onPartyDestroyed/onLocationDestroyed` также маршрутизируются в активный state | `contract.nut:1000-1014`; `contract_manager.nut:404-417` |
| Награда | Success-screen начисляет деньги/репутацию/отношения и вызывает `finishActiveContract` | `hunting_lindwurms_contract.nut:Success:560-590` |
| Очистка | `finishActiveContract` вызывает `contract.clear`, удаляет ссылку и обновляет мир UI | `contract_manager.nut:finishActiveContract:228-276`; целевые callback'и снимаются в `onClear`, например `hunting_lindwurms_contract.nut:onClear:636-660` |

**Обязательное правило экранов:** если у собственного screen объявлен `function start()`, он вызывается при каждом новом `setScreen`; награды и one-shot операции в нём защищаются флагом. Ванильный турнир использует такие защиты `RewardsApplied`: `arena_tournament_contract.nut:Won2/Won3:793-855`.

### 2.2. State-machine типового контракта

```text
Open contract
  → Offer: Task → Negotiation → Overview
  → Offer.end: advance, создать Target/Destination, setActiveContract
  → Running.start: selection + OnCombatWithPlayerCallback
  → Running.update:
       цель исчезла/уничтожена → Victory/BattleDone → Return
       цель недоступна/истёк срок → Failure → finishActiveContract(true)
       игрок атаковал → Encounter → scripted/combat dialog
  → combat callback по CombatID:
       победа → флаг/изменение цели → Return
       отступление → провал, повторный штурм или сохранение Running по правилам контракта
  → Return.update: игрок у Home → Success
  → оплата + relation/reputation + gemstones при выполненном условии
  → finishActiveContract → onClear: selection/callback/troops/ситуация
```

Ссылки цели не заменяются проверкой «любая соседняя цель»: `Running.update` в `return_item_contract` ждёт именно исчезновения сохранённого `Target`, а `hunting_lindwurms_contract` различает CombatID `Lindwurms` (`return_item_contract.nut:124-176`; `hunting_lindwurms_contract.nut:113-193`).

### 2.3. Восемь кризисных адаптаций

| Контракт | Подтверждённая структура, которую сохраняют фазы 41–42 |
|---|---|
| `siege_fortification` | `Offer → Running → Running_Wait/TakingAction/NighttimeEncounter/SecretPassage/ReliefAttack/DefendersSallyForth → Return`; CombatID разных штурмов и событий обрабатываются отдельно (`siege_fortification_contract.nut:60-825`) |
| `raze_attached_location` | Одна приписная цель; временные `Enemy`, `setAttackable`, troops, scripted combat `RazeLocation`, затем восстановление faction и очистка (`raze_attached_location_contract.nut:53-262`) |
| `raid_caravan` | Движущийся Target, destination interception, survivor/bribe-ветки и `Return`; callback ставится на конкретный party (`raid_caravan_contract.nut:75-300`) |
| `privateering` | Несколько `Objectives`, отдельный `CurrentObjective`, score за локации/отряды, search party и срок (`privateering_contract.nut:87-535`) |
| `last_stand` | `Running_Wait` порождает три мировые волны, `Running_Wave` ставит callbacks; `Militia` уменьшается по `onActorKilled`, а не пересоздаётся после каждого боя (`last_stand_contract.nut:98-349`) |
| `hold_chokepoint` | `Running_Defend`, мировые волны и scripted `HoldChokepoint`; ожидание/ultimatum/reinforcements остаются отдельными экранами (`hold_chokepoint_contract.nut:82-423`) |
| `decisive_battle` | Многоэтапные Scouts/Requisition/InterceptSupplies/Deserters/FinalBattle с отдельными Return-after states (`decisive_battle_contract.nut:88-758`) |
| `break_greenskin_siege` | `Running → Running_BreakSiege → Return`, осадные отряды/орудия и провал при потере защищаемых войск (`break_greenskin_siege_contract.nut:61-316`) |

Для From the Deep меняются faction/spawn lists, баннеры, музыка, тексты и фильтры целей. ID состояний, CombatID, поля и порядок сериализации копируются из соответствующего класса; это сохраняет уже проверенные ветки и уменьшает риск потери цели после load.

## 3. Цели, предметы и засады

### 3.1. Создаваемая пещера

1. Получить свободный тайл через `contract.getTileToSpawnLocation`; helper проверяет границы, Ocean, `IsOccupied`, дороги, рельеф и дистанции до settlements/locations (`data_014/scripts/contracts/contract.nut:getTileToSpawnLocation:1231-1370`). Для пещеры отдельно задать запрет Ocean/Shore и нужный северный рельеф.
2. `World.spawnLocation("scripts/entity/world/locations/fd_mine_cave_location", tile.Coords)` создаёт цель; сохранить `WeakTableRef`.
3. Назначить фракцию через `faction.addSettlement(cave, false)`, вызвать `onSpawned` и добавить выбранный состав через `addUnitsToEntity`. Этот путь фактически использует `deliver_item_contract` для создаваемого bandit hideout (`deliver_item_contract.nut:257-273`).
4. Три боевых варианта выбираются один раз в `Offer.end`, сохраняются во `Flags`: троглодиты; мёртвые троглодиты и мантикоры; две враждебные faction-группы. Для третьего варианта `p.Entities` содержит две разные фракции, а не одну общую группу.
5. Победа по уничтожению/деактивации именно `Destination`; повторный `Running.update` не создаёт вторую пещеру. `onClear` снимает callback и selection.

### 3.2. Свиноферма и защищаемая пристройка

ID подтверждён: `attached_location.pig_farm` (`data_014/scripts/entity/world/attached_location/pig_farm_location.nut:create:3-13`). Выбирается существующая активная пристройка у Home либо подходящего captured settlement. Дальше применяется проверенная схема `raze_attached_location`:

- сохранить `Destination` и прежнюю faction;
- добавить троглодитов, при редком варианте — мантикору;
- включить selection/attackable и собственный `onDestinationAttacked`;
- собрать CombatInfo с `TerrainTemplate`, `Tile` и нужным LocationTemplate;
- после боя убрать только контрактные troops, callback и временную faction, не разрушая саму свиноферму (`raze_attached_location_contract.nut:Running.start/onDestinationAttacked:100-198`; `Return.start:236-247`).

### 3.3. Физический груз и квестовые деньги

`world_entity.addToInventory` добавляет строковый script path, а `onDropLootForPlayer` создаёт предметы из этого списка при победе (`data_014/scripts/entity/world/world_entity.nut:addToInventory/onDropLootForPlayer:213-225,644-657`). Поэтому «Пропавший обоз» может хранить один уникальный `fd_cargo_item` в inventory мародёрского party. После победы игрок подбирает его штатным loot UI; Return проверяет quest marker и удаляет конкретный предмет через `Stash.remove`.

`money_item.setAmount(5000)` одновременно задаёт `Value = 5000`, а иконка уже равна `supplies/money.png` (`data_014/scripts/items/supplies/money_item.nut:setAmount/create:20-37`). Однако у него `IsConsumed = true`, а `consume` автоматически начисляет деньги (`money_item.nut:85-88`). `asset_manager.consumeItems` потребляет такие предметы из сундука после боя (`asset_manager.nut:consumeItems:1333-1355`; вызов после боя — `world_state.nut:1621-1624`). Следовательно, для взятки нужен `fd_bribe_money_item` на основе `money_item` с `IsConsumed = false`; присвоение выполняется только явным выбором, который удаляет предмет и начисляет ровно 5000.

У этого наследника обязателен собственный serializer суммы: `money_item` не переопределяет `onSerialize/onDeserialize`, а базовый `item` сохраняет Condition/PriceMult/Flags, но не `Amount` и не `Value` (`data_014/scripts/items/item.nut:onSerialize/onDeserialize:704-732`). `fd_bribe_money_item.onSerialize` после родителя пишет `Amount`; `onDeserialize` после родителя читает его и вызывает `setAmount(savedAmount)`, восстанавливая одновременно Amount и Value. Иначе после load сюжетные 5000 превратятся в предмет с нулевой суммой. Три отдельных `scripts/items/loot/gemstones_item` выдаются вместе с ним; ID предмета — `misc.gemstones`, а его Value статически задаётся в `create` (`gemstones_item.nut:create:3-14`).

`item.getInstanceID()` вычисляется из текущего объекта и не должен сохраняться как постоянный идентификатор после load (`data_014/scripts/items/item.nut:getInstanceID:66-69`). Для квестовых предметов использовать сериализуемые `item.getFlags()`: `fd_contract_id`, `fd_quest_role`; `item.Flags` входит в `item.onSerialize/onDeserialize` (`item.nut:704-732`). Живой поиск возможен через `Stash.getItemByInstanceID`, но поиск после load — перебором `Stash.getItems()` по этим флагам (`stash_container.nut:216-247,302-325`).

### 3.4. Засада без потери Destination

`deliver_item_contract` подтверждает основу: Destination — WeakTableRef на settlement, `Running.start` включает selection, `Running.update` проверяет прибытие и запускает дорожные encounters (`deliver_item_contract.nut:121-275`). Для этапа 2:

1. Destination = главный аванпост из сохранённого ID фазы 39A; регулятор — отдельный квестовый предмет с marker из §3.3.
2. `AmbushDone = false` хранится в постоянных `Flags`, а не `TempFlags`.
3. На подходящем дорожном тайле вне поселения один раз показать экран засады и запустить scripted combat `FD_RegulatorAmbush`; замаскированные регуляры создаются с фракцией мятежников и без табардов.
4. Победа ставит `AmbushDone = true`; отступление не завершает доставку и не повторяет награду. Повторная попытка следует экрану контракта, а не новому party спавну.
5. Destination сохраняется независимо от боя, поэтому после победы/загрузки `Running.update` по-прежнему распознаёт прибытие в главный аванпост. При доставке marker-предмет удаляется один раз, затем контракт переходит к финальному предложению.

## 4. Двухэтапный финал «Совет и сталь»

### 4.1. Что уже доказывает ванильный турнир

`arena_tournament_contract` запускает несколько `CombatInfo` с одним CombatID `Arena`, передаёт выбранных живых братьев через `Players`, а в `onCombatVictory` увеличивает сериализованный `Round`; следующий screen запускает следующий бой (`data_014/scripts/contracts/contracts/arena_tournament_contract.nut:startTournamentRound:541-582`; `Running:610-657`). Состав, HP, броня и травмы остаются в общем player roster.

При завершении боя:

- `gatherBrothers` убирает действительно погибших, добавляет survivor/retreated и не воскрешает погибших между раундами (`data_014/scripts/states/tactical_state.nut:gatherBrothers:634-715`);
- `player.onCombatFinished` оставляет минимум 1 HP у выжившего, но не лечит остальные HP и не чинит броню; расходники уже удалены через `item.removeSelf` (`player.nut:onCombatFinished:779-810`; `item.nut:removeSelf:472-476`);
- `actor/player` сериализуют HP как процент, предметы и навыки; item serializer хранит Condition, ammo и Flags (`actor.nut:onSerialize/onDeserialize:4001-4023`; `item_container.nut:1111-1168`; `weapon.nut:592-608`; `injury.nut:362-385`).

Для финала используется обычный боевой режим, а не `IsArenaMode`: arena меняет survivor/XP/музыкальные правила. У первого боя `IsLootingProhibited = true`, чтобы между этапами не было бесплатного лута и auto-loot refill.

### 4.2. Выбранная state-machine

```text
FinalOffer
  → FirstBattleReady
  → scripted CombatID = FD_CitadelApproach
       отступление/поражение → FinalFailed, второй бой и награда запрещены
       победа → записать фактический ammo/charge snapshot
  → стандартный gatherBrothers + world_state.onCombatFinished
  → восстановить потраченные ammo/charges, отменить только auto-refill
  → FinalIntermission + CheckpointCreated = true
  → saveCampaign(уникальный checkpoint) после полного возврата на карту
  → scripted CombatID = FD_ThroneRoom
       TanDeath → TanDead, deferred forced retreat, FailureWithRetry
       победа и Tan жив → FinalSuccess
       обычное отступление → FailureWithRetry/Failed по экрану контракта
  → FailureWithRetry:
       Retry → loadCampaign(checkpoint) → FinalIntermission
       Leave  → завершить/отложить по правилам контракта, без награды
  → FinalSuccess:
       проверить глобальный PrototypeGranted
       выдать РМ-01 один раз, установить PrototypeGranted до показа награды
       finishActiveContract
```

`onCombatVictory/onRetreatedFromCombat` обязаны сравнивать оба CombatID, чтобы посторонний бой не продвинул цепочку. `FirstBattleWon`, `CheckpointCreated`, `SecondBattleStarted`, `TanDead`, `FinalCompleted` и `PrototypeGranted` — постоянные данные. `PrototypeGranted` дополнительно дублируется в `World.Flags`: он должен переживать удаление контракта и исключать повторную выдачу при повторном callback.

### 4.3. Почему выбран campaign-checkpoint

Подтверждены публичные операции:

- `World.State.saveCampaign(name, label)` вызывает `World.save`;
- `World.State.loadCampaign(name)` вызывает `World.load` и восстанавливает кампанию;
- `World.canLoad(name)` проверяет наличие файла;
- штатное quickload использует эти же вызовы (`data_014/scripts/states/world_state.nut:saveCampaign/loadCampaign:1157-1188`; `world_state.nut:3573-3585`).

Имя checkpoint: `fd_throne_<CampaignID>_<ContractID>`; `CampaignID` доступен через `World.Assets.getCampaignID()` (`asset_manager.nut:79-82`). Один файл перезаписывается для новой попытки этой же цепочки и не смешивает кампании. Retry выполняется через небольшой helper в hook `world_state`, повторяющий штатную последовательность меню: задать `CampaignToLoadFileName` и показать LoadingScreen (`world_state.nut:campaign_menu_module_onLoadPressed:1903-1912`). Перед загрузкой проверяется `World.canLoad`; при отсутствии файла показывается ошибка без завершения контракта и без награды.

Checkpoint создаётся только после `world_state.onCombatFinished` и коррекции ресурсов. Флаг `CheckpointCreated = true` устанавливается **до** сохранения, поэтому после load `FinalIntermission.start/update` не перезаписывает checkpoint бесконечно. Retry восстанавливает точный состав, погибших на момент checkpoint, HP, броню, травмы, ammo, charges, перегрев, расходники, сундук, состояние контракта и мировые флаги. Ручной набор полей не даёт такой полноты: `actor.onSerialize` требует output stream и не является табличным clone (`actor.nut:4001-4023`).

Это техническое решение требует обязательного игрового теста сохранения/загрузки из contract screen; сам файловый API подтверждён. Видимый LoadingScreen при повторе является частью UX финала.

### 4.4. Отмена бесплатного восстановления между боями

`world_state.onCombatFinished` для каждого брата вызывает `onCombatFinished`, затем `consumeItems()` и `refillAmmo()` (`world_state.nut:1604-1625`). Ванильные `crossbow/handgonne.onCombatFinished` принудительно выставляют `IsLoaded = true` (`crossbow.nut:83-87`; `handgonne.nut:101-105`). `refillAmmo` переносит общий Ammo pool в предметы и уменьшает pool (`asset_manager.nut:refillAmmo:1294-1331`).

Поэтому в `onCombatVictory(FD_CitadelApproach)` до gather/result:

1. Для каждого живого брата записать entity ID, живую ссылку на item и его текущий `getInstanceID()`, slot/bag position для диагностики, `getAmmo()` для ammo/weapon и `isLoaded()` там, где методы существуют; собственные мушкеты фазы 06 предоставляют аналогичные методы для каждого ствола. Ссылка/instanceID используются только внутри этого перехода: при включённом Restore Equipment `world_state` может переставить предметы по слотам (`asset_manager.nut:saveEquipment/restoreEquipment:1456-1564`).
2. Записать `World.Assets.getAmmo()` и состояние собственных зарядов/перегрева из предметов-модулей; перегрев сериализуется по решению 00A.
3. После полного возврата на карту найти каждый предмет по живой ссылке/instanceID среди `bro.getItems().getAllItems()` и восстановить записанные item ammo и `setLoaded`; старый slot сам по себе не является ключом. Для собственных стволов вызвать их синхронизацию навыков.
4. Вернуть Ammo pool через `addAmmo(recorded - current)`, а не `setAmmo`, потому что `setAmmo` сам повторно вызывает `refillAmmo` (`asset_manager.nut:setAmmo/addAmmo:275-294`).
5. Очистить временный resource snapshot только после проверки; HP, Condition, injuries, удалённые `IsGarbage` расходники и roster не восстанавливать.

Второй бой получает фактический roster через `IsUsingSetPlayers = false` либо явный список живых участников первого. Для запрета подмены состава между этапами сохраняется список участников, а intermission не открывает свободный character/stash UI.

### 4.5. Верховный Тан и повтор

Тан появляется **только во втором бою**, поэтому его не нужно переносить из первого. Он создаётся как allied tactical entity с уникальным actor flag `fd_supreme_than`; callback размещения сохраняет его entity ID в `TempFlags`. Ванильный `actor.kill` вызывает `World.Contracts.onActorKilled` до удаления player-controlled guest из guest roster (`data_014/scripts/entity/tactical/actor.nut:3530-3560`), поэтому собственный `onActorKilled` надёжно распознаёт ID/flag.

Смерть Тана ставит `TanDead` один раз и планирует deferred завершение после текущего death callback. Отложенный callback проверяет активный CombatID, ставит `PlayerRetreated`, вызывает `checkCombatFinished(true)` и `Tactical.State.onBattleEnded`; прямой вызов этой пары подтверждён `tactical_state.flee` (`tactical_state.nut:flee:1004-1031`). Нельзя принудительно завершать как `EnemyRetreated`: это вызовет победный callback. При retry checkpoint создаёт Тана заново живым; потери первого боя остаются, а неудачная вторая попытка отменяется целиком.

Для обобщённого союзного NPC, который действительно участвует в обоих боях, ваниль предоставляет guest roster: `tactical_entity_manager.spawn` добавляет его к players, а смерть guest удаляет его из roster (`tactical_entity_manager.nut:spawn:1162-1165`; `actor.nut:3553-3556`). В финале From the Deep этот путь не нужен и не должен смешиваться с checkpoint-Таном.

## 5. «Водоотливная станция»: ремонт, раунды и отступление

### 5.1. Модель боя

- Насос — собственный actor-object с `IsNonCombatant = true`, `IsActingEachTurn = true`, `MoraleState = Ignore`, `XP = 0`; эта модель подтверждена `data_014/scripts/entity/tactical/objective/mortar.nut:create/onInit:3-58`.
- На насосе находится скрытый `effects.fd_pump_controller`, хранящий progress, required progress, last wave round и `IsFinished`. В `onCombatStarted` значения сбрасываются; `onTurnStart` вызывается контейнером для каждого живого актёра (`skill_container.nut:onTurnStart:592-614`).
- Текущий раунд доступен через `this.Time.getRound()`; его использует рабочий контроллер волн Орды (`mod_horde_invasion/scripts/skills/effects/horde_call_reinforcements_effect.nut:onTurnEnd:26-58`). Также подтверждён `Tactical.TurnSequenceBar.getCurrentRound()` (`turn_sequence_bar.nut:107-110`).
- Активный навык Инженера на соседнем насосе добавляет progress и тратит ОД/стоимость по фазе 30. Другие братья не могут выполнять ремонт. Повторное применение после `IsFinished` не даёт прогресса.
- Волны троглодитов появляются через `Tactical.spawnEntity` на заранее отобранных свободных тайлах с cap, по образцу Орды; все координаты и fallback проверяются по tactical checklist (`horde_call_reinforcements_effect.nut:60-117`).
- Победа требует `progress >= required`, `Time.getRound() >= RequiredRounds`, живой насос и хотя бы одного живого брата. Убийство всех текущих врагов до завершения ремонта не должно преждевременно завершать контракт: контроллер продолжает следующие волны.

### 5.2. Принудительное завершение и retreat

При выполнении условий контроллер один раз ставит `IsFinished`, затем в отложенном callback:

```text
Tactical.Entities.setLastCombatResult(Const.Tactical.CombatResult.EnemyRetreated)
Tactical.Entities.checkCombatFinished(true)
Tactical.State.onBattleEnded()
```

`setLastCombatResult/checkCombatFinished` подтверждены `tactical_entity_manager.nut:112-140`; победный результат `EnemyRetreated` распознаётся `tactical_state.onBattleEnded:2117-2145`; аналогичное forced finish используется штатным retreat screen (`tactical_state.nut:2853-2859`). Deferred вызов нужен, чтобы не завершать бой посреди skill/turn callback.

`onCombatVictory("FD_PumpingStation")` принимается только при `IsFinished`; `onRetreatedFromCombat` до завершения ставит `IsFailed`. Контракт показывает провал и не выдаёт плату/камни. Если насос уничтожен, его `onActorKilled` запускает тот же провал. После `IsFinished` повторные callbacks не меняют результат. Для scripted CombatInfo обязательны `TerrainTemplate`, `IsWithoutAmbience = true`, явные deployment types и `p.Entities = []` при ручном спавне — `docs/locations/tactical_location_checklist.md:5-28`.

## 6. Гильдия: модель данных и ремонтные операции

### 6.1. Единый результат предпросмотра

Предлагаемый `FD_getRepairQuote(_actor, _operation, _injuryID = null)` возвращает одинаковую структуру для UI и выполнения:

```text
{
  ActorID, Operation, InjuryID,
  ActorName, ImagePath, ImageOffsetX, ImageOffsetY,
  Hitpoints, HitpointsMax, Fatigue, FatigueMax,
  Injuries = [{ ID, Name, Icon, Price, IsPermanent }],
  MissingHP, Price, Money,
  CanApply, Reason, Revision
}
```

`Reason` — стабильная строка-код плюс локализованный текст: `NotAutomaton`, `NoSelection`, `FullHealth`, `NoTemporaryDamage`, `NoPermanentDamage`, `InjuryNotFound`, `NotEnoughMoney`. `Revision` пересчитывается из ActorID, HP, перечня injury ID и Money; execution повторно строит quote и отклоняет устаревший запрос.

В roster попадают только братья с общим признаком `racial.fd_mechanism` и предысторией автоматона. Обычный человек не получает услугу; предмет-паук отдельной кнопки не имеет по `TZ.md` §4.3. Временные повреждения выбираются через `skills.query(SkillType.TemporaryInjury)`, как в храме (`town_temple_dialog_module.nut:queryRosterInformation:23-65`), затем фильтруются по собственному `fd_mechanical_injury`. Постоянные — через `SkillType.PermanentInjury` и тот же классовый фильтр.

Механические временные травмы должны иметь `IsTreatable = false` для ванильного храма: храм показывает только `isTreatable()` и лишь ставит `setTreated(true)`, а не удаляет injury (`town_temple_dialog_module.nut:31-45,75-117`). Гильдия вместо этого полностью удаляет собственную механическую травму.

### 6.2. Цены

Все тарифные константы остаются под существующим `\\TODO [BALANCE]` из `TZ.md` §4.3/§22.2. Формула строится так, чтобы её можно было настроить без изменения UI:

```text
HPPrice       = roundTo10(MissingHP * FD_GuildPricePerHP * settlementPriceMult)
TemporaryPrice = roundTo10(FD_InjuryBasePrice[injuryID]
                 * injurySeverity * actorLevelMult * settlementPriceMult)
PermanentPrice = roundTo10(FD_PermanentBasePrice[injuryID]
                 * actorLevelMult * settlementPriceMult)
```

- При `MissingHP = 0` цена 0 и `CanApply = false`.
- «Лечить временные повреждения» либо образует суммарный quote по всем перечисленным injuries, либо выполняет выбранную injury; UI обязан заранее показать состав и сумму.
- Постоянная услуга всегда адресует одну выбранную injury, чтобы игрок видел отдельную очень высокую цену.
- Множитель постоянной услуги задаёт минимум десятикратную разницу относительно сопоставимой временной по ТЗ; точное значение не фиксируется реконом.
- `actorLevelMult` и `settlementPriceMult` являются предлагаемыми параметрами баланса. Ванильный `injury.getPrice` использует уровень, остаток срока, город и экономическую сложность (`injury.nut:getPrice:60-69`), но напрямую не подходит, поскольку гильдия удаляет механическую неисправность мгновенно.

### 6.3. Атомарное выполнение

Предлагаемый `FD_applyRepairQuote(_actorID, _operation, _injuryID, _revision)`:

1. Находит брата по ID и заново рассчитывает quote; проверяет класс автоматона, operation, цель injury, `Revision` и `Money >= Price`.
2. При любой ошибке возвращает `Success = false`, актуальные roster/Assets и Reason; HP, injuries и деньги не меняются.
3. Для HP вызывает только repair-helper 00A/08B, который разрешает повышение HP и пересчитывает `DamageFatigue`; обычный `setHitpoints` остаётся repair-only.
4. Для травм заранее собирает конкретные skill instances/ID. Использует `skills.remove`/`removeByID` вне update, а не общий `removeByType`, чтобы не задеть другие injury. `removeByID` вызывает `onRemoved`, удаляет skill и обновляет контейнер (`skill_container.nut:76-145`). Одиночный `removeSelf` лишь помечает garbage (`skill.nut:769-772`).
5. После валидации списывает ровно `quote.Price` через `World.Assets.addMoney(-Price)` и применяет уже проверенную операцию. Все потенциальные отказы выполнены до списания; неожиданный отказ не маскируется успешным результатом.
6. Вызывает `skills.update`, `updateInjuryVisuals`, пересчёт fatigue и возвращает `Success = true`, новые `FDRepair`, `Assets`, список вылеченных ID и фактически списанную цену.

Повторный callback: HP уже полный либо injury отсутствует → новый quote неприменим, деньги не списываются. JS дополнительно блокирует кнопки на время ожидания, но backend не полагается на этот lock. `updateInjuryVisuals` и сериализуемые skills/items обеспечивают сохранение результата без повторного бесплатного применения.

## 7. Инженер, инструменты и перки на глобальной карте

### 7.1. Инструменты

Инструменты — существующий `World.Assets.ArmorParts`: `getArmorParts`, `addArmorParts` и `setArmorParts` подтверждены `asset_manager.nut:154-156,281-299`; значение входит в save (`asset_manager.nut:onSerialize/onDeserialize:2057-2084,2137-2145`). Отдельный второй ресурс `FD_Tools` не нужен.

Ванильный ежечасный update уже чинит экипированные предметы и отмеченные предметы сундука, расходуя `ArmorParts` (`asset_manager.nut:update:916-998`). HP механизмов обрабатывается отдельно после оригинального hourly update: обычная броня сохраняет приоритет ванили, а остаток инструментов доступен Инженеру.

### 7.2. Ежечасный HP repair

Wrapper `asset_manager.update` до оригинала запоминает:

```text
isNewHour = World.getTime().Hours != m.LastHourUpdated && m.IsConsumingAssets
```

После оригинала, только если `isNewHour`, вызывается `FD_updateMechanismMaintenance(campMultiplier)`. Само условие часа соответствует оригиналу (`asset_manager.nut:916-931`). Это исключает многократное списание за один час и не требует отдельного ежедневного таймера.

Алгоритм:

1. Найти живого Инженера From the Deep по background ID. При его наличии обслуживаются все живые механизмы отряда; без него — только автоматон с `perk.fd_self_repair`.
2. Наличие перка не удваивает скорость при одновременном Инженере: для каждого механизма один проход за час.
3. Если `ArmorParts <= 0`, остановиться без изменения HP. Если HP полный, инструменты не расходовать.
4. `repair = min(FD_HPPerHour * campMultiplier, MaxHP - HP, ArmorParts / FD_ToolsPerHP)`; значения скорости/расхода остаются `\\TODO [BALANCE]`.
5. Списать фактически использованные `repair * FD_ToolsPerHP` через `addArmorParts(-cost)` и повысить HP через единый repair-helper. После каждого механизма пересчитывается DamageFatigue.
6. Обычный брат не входит в список. Механопаук-брат обслуживается тем же признаком; предмет-спутник AC обрабатывается интеграцией фазы 55, а не выдуманным world HP у предмета.

### 7.3. «Реконструкция узлов»

Общий класс механической injury не вызывает ванильный `injury.onNewDay`, потому что тот расходует Medicine и случайно удаляет injury (`data_014/scripts/skills/injury/injury.nut:onNewDay:259-302`). Его собственный `onNewDay`:

- для автоматона с `perk.fd_reconstruction` ведёт сериализуемый repair clock этой injury;
- для остальных механизмов проверяет наличие Инженера с адаптированным перком;
- постоянные повреждения никогда не удаляет;
- обычные травмы самого Инженера не затрагивает;
- при отсутствии условия не продвигает clock либо сохраняет накопленное значение — выбирается балансом, но не сбрасывается молча при save/load.

Дневной вызов уже проходит через `asset_manager.update → bro.getSkills().onNewDay` (`asset_manager.nut:814-853`). Дополнительный глобальный daily hook не нужен; поля clock сериализуются в классе механической injury.

## 8. Совмещённый интерфейс гильдии

### 8.1. Открытие стандартного магазина

Собственный `fd_engineer_guild_building` повторяет `weaponsmith_building`:

- `m.ID = "building.fd_engineer_guild"`;
- `m.Stash = new("scripts/items/stash_container")`, ID `shop`, resizable;
- `getStash/getPriceMult/getDefaultShopList`;
- `onClicked`: `getShopDialogModule().setShop(this)`, `showShopDialog()`, `pushUIMenuStack()`.

Источник: `data_014/scripts/entity/world/settlements/buildings/weaponsmith_building.nut:create/onClicked:16-30,130-135`. `building.pushUIMenuStack` возвращает главный городской dialog после закрытия (`building.nut:95-104`).

Ассортимент добавляется через `getDefaultShopList/onUpdateShopList`: инженерные предметы, `supplies/armor_parts_item`, item-пауки и редкие модули. Модуль остаётся обычным товаром; требование перка проверяется при его применении по 00A, а не скрытой бесплатной установкой при покупке.

### 8.2. Squirrel-хуки

| Метод `town_shop_dialog_module` | Расширение |
|---|---|
| `queryShopInformation` | Вызвать оригинал; для engineer guild добавить `FDRepair = FD_queryRepairData()` с roster, всеми quotes и текущими Assets. Исходные Title/Shop/Stash/IsRepairOffered не меняются (`town_shop_dialog_module.nut:104-119`) |
| `onSwapItem` | После оригинала при успешном table-результате обновить `FDRepair`; деньги и товары остаются штатными (`onSwapItem:211-419`) |
| `onRepairItem` | После оригинала добавить актуальный `FDRepair`; обычный ремонт предметов не смешивать с HP механизма (`onRepairItem:121-154`) |
| `setShop/clear` | Сбросить selection/pending/последний результат, чтобы другой магазин не увидел старую панель (`setShop/clear:6-14,27-30`) |
| Новый `onFDRepair(_data)` | Извлечь ActorID/Operation/InjuryID/Revision, вызвать `FD_applyRepairQuote`; всегда вернуть table с Success/Reason/FDRepair/Assets |
| `onLeaveButtonPressed` | Оставить оригинал: `Parent.onModuleClosed()` (`onLeaveButtonPressed:40-43`) |

Все операции проверяют `this.m.Shop != null && this.m.Shop.getID() == "building.fd_engineer_guild"`. Прямой вызов JS callback в другом магазине возвращает отказ.

### 8.3. JS-хуки

JS регистрируется через подтверждённый Modern Hooks `::Hooks.registerJS`, пример — `mod_item_comparison/scripts/!mods_preload/mod_item_comparison.nut:482-484`.

| Prototype | Изменение |
|---|---|
| `WorldTownScreenShopDialogModule.createDIV` | После оригинала добавить собственные скрытые service container, список автоматонов, три кнопки и кнопку открытия/закрытия панели. Исходные stash/shop lists не пересоздаются (`world_town_screen_shop_dialog_module.js:createDIV:116-264`) |
| `destroyDIV` | Снять handlers/tooltips и удалить только собственные nodes, затем вызвать оригинал (`destroyDIV:266-298`) |
| `loadFromData` | Сначала оригинал, затем при наличии `FDRepair` перестроить roster/quotes; при отсутствии скрыть панель (`loadFromData:657-703`) |
| `updateAssets` | После оригинала обновить Money и доступность/причины всех кнопок (`updateAssets:110-114`) |
| Новый notify | `SQ.call(mSQHandle, "onFDRepair", [ActorID, Operation, InjuryID, Revision], callback)`, по образцу `notifyBackendRepairItem` (`world_town_screen_shop_dialog_module.js:1374-1377`) |

Панель можно открывать поверх существующего `mDialogContainer`; ванильный shop уже использует `createPopupDialog` для подтверждений (`world_town_screen_shop_dialog_module.js:300-319`). Список и кнопки услуг повторяют UX temple/training: выбор брата, иконки injury, цена на кнопке, disabled при нехватке денег (`world_town_screen_temple_dialog_module.js:289-379`; `world_town_screen_training_dialog_module.js:355-429`).

Перед отправкой показывается подтверждение с MissingHP/списком injuries и полной ценой. На время запроса все service buttons блокируются; callback снимает lock и при любом результате обновляет данные. Cancel только закрывает подтверждение и не вызывает backend. После покупки/продажи стандартный `Assets` и новый `FDRepair` приходят в одном результате, поэтому предпросмотр не остаётся устаревшим.

## 9. Карта сериализации

| Данные | Где хранятся и как восстанавливаются |
|---|---|
| Активный/open контракт | ClassNameHash и `contract.onSerialize`; state/screen записываются по ID и вызываются при load (`contract_manager.nut:420-497`; `contract.nut:1635-1714,1716-1784`) |
| Flags веток | Постоянные `contract.m.Flags`; `TempFlags` в базовом serializer отсутствует, поэтому этап/засада/награда не хранятся там (`contract.nut:1692-1695,1768-1772`) |
| Target/Destination/Home | Home/Origin штатно; собственные Target/Destination — `writeU32(ID)` и `WeakTableRef(World.getEntityByID(id))`, как `hunting_lindwurms_contract.nut:668-692` |
| Мировые parties/locations | Их собственный world serializer; контракт хранит ID и `UnitsSpawned`, не копию party |
| Цепочка доверия | `World.Flags`: `fd_contracts_done`, `fd_story_stage`, `fd_story_completed`, `fd_prototype_granted`; scalar keys, не table/array |
| Quest items | `ClassNameHash`, Condition, Amount/Value и `item.Flags`; поиск по `fd_contract_id/fd_quest_role`, не по сохранённому instanceID |
| Кампания между боями | Roster HP/Items/Skills + contract FinalIntermission; отдельный checkpoint для retry сохраняет всю кампанию |
| Тан | Не сериализуется как брат между боями; создаётся во втором бою. TanDead — временный результат неудачной попытки; retry восстанавливает checkpoint |
| Ассортимент гильдии | `Stash.onSerialize/onDeserialize` в собственном building, по образцу `weaponsmith_building.nut:450-460`; settlement сохраняет ClassNameHash и building data (`settlement.nut:2025-2026,2092-2106`) |
| Деньги/инструменты/Ammo | `asset_manager.onSerialize/onDeserialize:2057-2084,2137-2145` |
| HP/травмы/состояние модулей | Roster serializer: `actor.nut:4001-4023`, `skill_container.nut:1030-1076`, `item_container.nut:1111-1168`; перегрев — в module upgrade по 00A |
| UI selection/pending | Не сериализуется. При load экран запрашивает свежий `FDRepair`; открытая цена не является разрешением на списание |

Новые массивы contract-specific данных сериализуются явным count + элементы в `onSerialize/onDeserialize` после/до родителя по единому выбранному порядку. Порядок существующих полей ванильных адаптаций не менять; новые поля добавлять в конец собственного serializer.

## 10. Минимальная карта файлов и хуков

| Область | Собственные файлы | Глобальные/чужие hooks |
|---|---|---|
| Контракты 41–50 | Собственные contract/action/location/item classes | Нет общего hook на все contracts |
| Этапы 51–52B | `fd_council_contract`, combat controllers, checkpoint helper | Небольшой wrapper `world_state` только для запуска checkpoint load; остальная логика в контракте |
| Водоотливная станция | Contract, pump actor, repair active, controller effect | Нет hook глобального combat result |
| Здание | `fd_engineer_guild_building` | Нет |
| Ремонтный backend | `fd_guild_service.nut` + repair-helper 08B | Нет глобального hook `player.setHitpoints` ради гильдии |
| Shop Squirrel | Service helper | Wrapper только `town_shop_dialog_module` с gate по building ID |
| Shop JS | `ui/mods/mod_from_the_deep/world_town_screen_shop_dialog_module.js` | Prototype wrappers только ShopDialogModule |
| Мировой HP repair | `fd_maintenance.nut` | Один wrapper `asset_manager.update` с gate по новому часу и наличию механизмов |
| Механические травмы | Собственный `onNewDay` и repair clock | Нет daily hook |

Обычные магазины, храм, training hall и обычные братья проходят ранний return без изменений. Собственные сущности и эффекты меняются в своих файлах, а не глобальными классовыми хуками.

## 11. Риски совместимости и ограничения

1. **Save/load state.start.** Базовый deserializer вызывает `setState/setScreen`, что запускает их `start` (`contract.nut:1772-1784`). Создание целей, выдача денег/предметов и checkpoint должны быть защищены постоянными flags.
2. **WeakTableRef после уничтожения.** Перед обращением проверять `null/isNull/isAlive`; ID уничтоженной цели является признаком завершения только в подходящем state. Не подменять Target первым найденным party.
3. **Checkpoint — полный откат.** Он отменяет все последствия неудачной второй попытки, включая XP/лут/смерти; это и требуется для повтора из одного состояния. Повторный запуск не должен перезаписывать checkpoint уже изменённой попыткой.
4. **Checkpoint loading UX.** Нужен тест обычной и Ironman кампании, отсутствие зацикливания LoadingScreen и проверка `World.canLoad`. Уникальное имя предотвращает загрузку checkpoint другой кампании.
5. **Ammo correction.** `setAmmo` у Assets вызывает refill; использовать `addAmmo(delta)`. Сначала pool, затем item ammo/loaded, затем проверка отсутствия второго refill до второго боя.
6. **Auto reload сторонних предметов.** Любой модовый предмет с собственным `onCombatFinished` может восстановить заряд. Фазы 06/15–21 обязаны предоставить snapshot/restore hooks; неизвестные чужие предметы тестируются отдельно, а не исправляются глобальным запретом `item.onCombatFinished`.
7. **Расходники.** Их `removeSelf` удаляет предмет сразу; не собирать dropped consumable обратно в loot между этапами. Первый `IsLootingProhibited` уменьшает этот риск.
8. **Принудительный combat finish.** Вызывать deferred и one-shot. Прямой вызов из `actor.kill/onUse` может оставить текущий skill в busy-состоянии; это проверяется на Тане и насосе.
9. **Храм.** Без `IsTreatable = false` механическая injury получит ванильное «заживает» и Medicine-логику вместо ремонта гильдии.
10. **UI stale quote.** Цена из старого JS state не является авторитетной. Backend повторно считает цену и Revision; temple-подобный callback без проверки денег для новых услуг недопустим.
11. **Двойной клик.** JS lock улучшает UX, но идемпотентность обеспечивает повторный quote на backend. Нельзя сохранять «уже оплачено» только в JS.
12. **Другие Shop UI моды.** Wrapper вызывает оригинал и добавляет отдельный ключ `FDRepair`; не заменяет целиком `queryShopInformation/onSwapItem/loadFromData`. Совместимость проверяется с Reforged Lite и mod_item_comparison.
13. **Ежечасный update.** Gate по старому `LastHourUpdated` должен быть вычислен до оригинала. После оригинала он уже равен текущему часу, и наивный after-hook либо никогда не сработает, либо будет чинить каждый update.
14. **Приоритет инструментов.** Выбранный after-original сначала чинит обычное снаряжение. Это фиксируемое правило приоритета; при нехватке инструментов HP repair останавливается, а не уходит в отрицательный ArmorParts.

## 12. Тестовая матрица

### 12.1. Обычный контракт от выдачи до save/load

1. Открыть Offer, отказаться, снова открыть: цель и аванс не созданы дважды.
2. Принять: аванс один, Target/Destination существует, selection и callback назначены.
3. Save/load в Running: класс, state, screen, Flags, Target ID и troops восстановлены; вторая цель не создана.
4. Победить цель, вернуться: Completion и gemstones выданы один раз, relation/reputation изменены один раз.
5. Отступить: срабатывает заданная ветка failure/retry; нет Success и награды.
6. Отменить активный контракт: callbacks/selection/troops очищены, ситуация не остаётся вечной.
7. Повторить для каждого из восьми кризисных классов с учётом его побочных состояний; для siege/decisive сохраняться в каждом специальном state.

### 12.2. Пещера, ферма, обоз и засада

1. Пещера создаётся на допустимом свободном тайле, сохраняется после load и не дублируется при повторном `Offer.end`.
2. Все три состава пещеры: только троглодиты; мантикоры/трупы; две фракции сражаются друг с другом и игрок может вмешаться.
3. Свиноферма сохраняет мировой sprite/settlement; после боя исчезают только контрактные troops и временная faction.
4. Обоз: груз выпадает из именно Target party; если возчник жив/погиб, Success показывает соответствующую ветку; save/load не меняет результат.
5. Груз продан/потерян: Return объясняет невозможность завершения, не выдаёт дубликат.
6. Регулятор: засада один раз, отступление не ставит `AmbushDone`; после победы/load Destination указывает на главный аванпост.
7. Взятка: до выбора «присвоить» любой другой бой не превращает `fd_bribe_money_item` в 5000; save/load сохраняет Amount = Value = 5000; передача/возврат/присвоение удаляют ровно нужные marked items.

### 12.3. Финал I → II

1. Первый бой: мятежники без табардов, Тан и гвардия отсутствуют; победа переводит в FinalIntermission.
2. Проверить состав/погибших, HP, Condition брони/шлемов, temporary/permanent injuries, ammo, handgonne/crossbow loaded, собственные стволы, перегрев, яды/бинты/гранаты и Stash.
3. После возврата на карту эти значения равны концу первого боя; auto reload/refill отменены, AP/fatigue следующего бога инициализируются своими правилами, но HP-зависимый DamageFatigue не обнулён.
4. Save/load в FinalIntermission: checkpoint не пересоздаётся, второй первый бой не запускается, resource snapshot не применяется повторно.
5. Второй бой: Тан/Железноломы союзники в табардах, мятежники без них; состав отряда равен checkpoint.
6. Победа с живым Таном: prototype один раз, без модуля; повторный Success callback не добавляет второго.
7. Смерть Тана: бой завершается провалом, победный CombatID callback не засчитывается, награда отсутствует.
8. Retry: checkpoint загружается, погибшие/расход в неудачной второй попытке отменены, потери первого боя сохранены, Тан снова жив; первый бой не повторяется.
9. Повторить retry после save/load FailureWithRetry и после перезапуска игры; checkpoint отсутствует → понятный отказ без награды.
10. Обычное отступление в первом бою: FinalIntermission/second/prototype недоступны. Во втором — только предусмотренная retry/failure ветка.
11. Проверить обычную и Ironman кампании, два разных CampaignID и отсутствие загрузки чужого checkpoint.

### 12.4. Водоотливная станция

1. Вход → развёртывание → минимум 3 раунда → волны; карта и объекты соответствуют tactical checklist.
2. Без Инженера ремонт недоступен; чужой брат не может повысить progress.
3. Инженер повышает progress за ОД; после required повторный навык не добавляет progress и не вызывает второй finish.
4. До required rounds даже уничтожение текущей волны не даёт Success; следующие волны приходят с cap.
5. При required progress + required rounds бой завершается один раз как победа даже при живых врагах.
6. Отступление до завершения: провал без Completion/gemstones; повторный callback не превращает его в успех.
7. Смерть Инженера/насоса и save/load до боя/после провала не оставляют контракт в Running без возможной развязки.

### 12.5. Гильдия: цена и фактический ремонт

1. Обычный магазин/храм/training открываются без FD-панели и работают как раньше.
2. В гильдии купить/продать обычный товар, инструменты, паука и модуль; стандартные цены, Stash и Money верны.
3. HP quote: MissingHP и цена до подтверждения; после оплаты HP и DamageFatigue пересчитаны, списано ровно quoted Price.
4. Временные injuries: показаны все подходящие механические ID и сумма; после оплаты они удалены, визуал/характеристики обновлены.
5. Постоянная injury: отдельная высокая цена; после оплаты удалена только выбранная, другие injuries сохранены.
6. Обычный брат с ванильной травмой не получает ни одной из трёх услуг; его HP/injuries не меняются.
7. Недостаток крон: кнопка disabled и Reason; прямой callback тоже отклонён, деньги/HP/injuries не меняются.
8. Полное HP/отсутствие временных/постоянных: цена 0, конкретная причина, повторный callback ничего не списывает.
9. Двойной клик и повторный старый Revision: одно применение и одно списание; второй результат содержит актуальный отказ/состояние.
10. Cancel и Leave: нет списания; повторное открытие получает свежие quotes; покупка до ремонта обновляет доступность.
11. Save/load после каждой услуги: результат сохранён, нет бесплатного повторного применения, shop Stash и деньги совпадают.
12. Повторить с Reforged Lite/mod_item_comparison и без них: стандартные Shop callbacks и FD-панель не конфликтуют.

### 12.6. Мировое обслуживание

1. Инженер + раненый механизм + инструменты: за один час HP растёт один раз, ArmorParts уменьшаются на фактический расход, DamageFatigue пересчитывается.
2. Несколько вызовов update в том же часу не дают дополнительного HP и не тратят инструменты.
3. Без инструментов: HP не меняется; после покупки инструментов следующий новый час продолжает ремонт.
4. Без Инженера обычный механизм не чинится; автоматон с Self Repair чинится; наличие обоих не удваивает ремонт.
5. Обычный брат сохраняет ванильное HP recovery, а обычная броня/сундук — ванильный приоритет ремонта.
6. Reconstruction сокращает только разрешённые mechanical temporary injuries; permanent и человеческие injuries не удаляются; save/load сохраняет clock.
7. Полное HP не расходует инструменты; отрицательный ArmorParts невозможен.

## 13. Готовность фаз и новые `\\TODO`

- **37A:** подтверждены shop building/Stash, Money/ArmorParts, выбор и удаление injuries, repair-only HP helper, единый quote и идемпотентное выполнение.
- **37B:** подтверждены Squirrel `ShopDialogModule`, JS prototype/SQ.call, стандартные close/update callbacks и модель совмещённой панели.
- **41–42:** подтверждены state machines восьми кризисных контрактов и необходимость сохранять их специальные состояния.
- **44–47, 49–51:** подтверждены цели party/location/attached settlement, physical quest items, callbacks и сериализация; checkpoint здесь не требуется.
- **48:** подтверждены controller раундов/волн, активный ремонт и forced victory/retreat.
- **52A–52B:** подтверждены последовательные бои, переход через contract state, коррекция auto reload/refill и полный campaign-checkpoint для повтора после смерти Тана.

Новых `\\TODO [ASSET]`, `\\TODO [BALANCE]` и `\\TODO [RECON]` фаза 00D не добавила. Существующие тарифы, скорость ремонта, расход инструментов, сроки Reconstruction, параметры волн и возможная частичная починка брони между боями остаются в реестре `TZ.md` §22.2 и закрываются своими фазами/фазой 61.
