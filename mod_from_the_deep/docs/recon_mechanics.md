# 00A. Корпус автоматона и особая усталость

**Статус:** исследование завершено; есть один явный вопрос дизайна `\\TODO [RECON-1]` для фазы 15.
**Назначение:** техническая основа фаз 08A–08B, 15–21 и 35.
**Границы фазы:** игровой код, сборка и игровые тесты не выполнялись. Ниже — подтверждённое поведение `data_014`, выбранная схема реализации и обязательная тестовая матрица для реализации.

Сокращения путей:

- `data_014` — `Z:\GameMods\Battle Brothers\mods\!project\data_014`;
- `bbros` — `Z:\GameMods\Battle Brothers\mods\bbros`;
- ссылки вида `файл:метод:строки` ведут к фактически прочитанному исходнику;
- имена `fd_*` ниже — предлагаемые новые ID проекта, а не существующие ванильные API.

## 1. Итоговое решение

1. Корпус реализуется как наследник `scripts/items/armor/armor`; три модуля — как наследники `scripts/items/armor_upgrades/armor_upgrade`. Отдельный paperdoll и второй предметный слот не нужны.
2. Допустимость модуля проверяется с двух сторон: собственный корпус принимает только три своих upgrade, а каждый модуль принимает только собственный корпус и требует соответствующий перк. Проверка только в UI недостаточна, потому что генерация и другие скрипты могут вызвать `armor.setUpgrade` напрямую.
3. Мгновенные операции `onAdded/onRemoved` и экипировка всего корпуса `onEquip/onUnequip` ведут к одному идемпотентному методу синхронизации навыков. Повторное добавление не создаёт дублей при `IsStacking = false`: `skill_container.add` объединяет одинаковые ID (`data_014/scripts/skills/skill_container.nut:add:37-72`).
4. Для смены целого корпуса модуль после ванильного `updateAppearance` перезаписывает `_app.Armor` и `_app.CorpseArmor`; базовые `Sprite*` корпуса остаются `bust_auto_01*`, поэтому снятие модуля естественно возвращает базовый вид.
5. `m.Fatigue` используется как `DamageFatigue`, без второго независимого счётчика. Проверка стоимости остаётся ванильной, а списание подавляется в собственных классах механизмов. Глобальный хук `skill.use` не нужен.
6. Нужен один глобальный фильтр добавления ванильных травм механизму. Остальная боевая логика находится в собственных классах механизмов; мировое восстановление HP закрывается их repair-only `setHitpoints`, без хука всего `asset_manager.update`.
7. Для перегрева и других изменяемых данных модуля состояние следует хранить в предмете-модуле. Восстанавливаемые предметом навыки получают `IsSerialized = false`, иначе порядок загрузки «предметы → навыки» может потерять состояние десериализованного дубликата.

## 2. Подтверждённый путь equip/unequip модуля

### 2.1. Установка из инвентаря

| Шаг | Подтверждённое поведение | Источник |
|---|---|---|
| ПКМ/перенос из сундука | Вне тактического боя `general_onEquipStashItem` вызывает `sourceItem.onUse(actor)`; при `true` удаляет предмет из сундука | `data_014/scripts/ui/screens/character/character_screen.nut:general_onEquipStashItem:1004-1037` |
| Перенос на предмет в сумке | `general_onDropStashItemIntoBag` вызывает `sourceItem.onUse(actor, targetItem)`; при `false` возвращает ошибку экипировки | `data_014/scripts/ui/screens/character/character_screen.nut:general_onDropStashItemIntoBag:1155-1175` |
| Выбор брони | `armor_upgrade.onUse` берёт надетый Body-lot либо переданный предмет, отклоняет уже использованный upgrade и пустую цель | `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:onUse:155-172` |
| Присоединение | `armor.setUpgrade` вызывает `onRemoved` старого upgrade, сохраняет новый в `m.Upgrade`, вызывает `setArmor` и `onAdded`, затем обновляет внешность | `data_014/scripts/items/armor/armor.nut:setUpgrade:71-92` |
| Характеристики | `onAdded/onRemoved` сохраняет/восстанавливает прежние `ConditionMax` и `StaminaModifier`; одновременно существует только один `m.Upgrade` | `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:onAdded/onRemoved:137-153` |

Слот upgrade имеет `ItemSlot.None`, поэтому это расходуемый предмет для применения к броне, а не самостоятельно экипируемый предмет: `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:create:48-56`. Применение через указанные UI-ветки разрешено только вне боя; ванильный Body-slot также не входит в `ItemSlotChangeableInBattle`: `data_014/scripts/config/character.nut:ItemSlot/ItemSlotChangeableInBattle:441-469`.

### 2.2. Экипировка всего корпуса

- `item_container.equip` устанавливает контейнер и слот, вызывает `item.onEquip`, затем обновляет навыки: `data_014/scripts/items/item_container.nut:equip:441-506`.
- `armor.onEquip` вызывает базовый `item.onEquip`, добавляет generic item skill, обновляет внешность и вызывает `Upgrade.onEquip`: `data_014/scripts/items/armor/armor.nut:onEquip:258-273`.
- `item_container.unequip` сначала вызывает `item.onUnequip`, затем убирает контейнер и слот: `data_014/scripts/items/item_container.nut:unequip:514-553`.
- `armor.onUnequip` вызывает `Upgrade.onUnequip` и очищает живой и трупный armor/upgrade-внешний вид: `data_014/scripts/items/armor/armor.nut:onUnequip:275-302`.

**Различие callback'ов:** `onAdded/onRemoved` — присоединение/замена upgrade на конкретной броне; `onEquip/onUnequip` — экипировка/снятие всей брони вместе с сохранённым upgrade. Снятие корпуса не должно удалять модуль или его сохранённое состояние.

### 2.3. Замена и снятие

Ванильная подсказка прямо сообщает, что заменяемый upgrade уничтожается: `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:getArmorTooltip:104-113`. Проверенные `setUpgrade`, `onUse`, `onAdded/onRemoved` и обе UI-ветки не содержат пользовательской операции «снять upgrade обратно в сундук». Программный `setUpgrade(null)` возможен, но не является готовым игровым UX.

`\\TODO [RECON-1]` До фазы 15 уточнить у пользователя, означает ли «снятие модуля» только замену/программное отключение с возвратом `bust_auto_01`, либо требуется отдельное снятие в сундук с возвратом предмета. Проверены: `armor.nut:setUpgrade/onUnequip`, `armor_upgrade.nut:onUse/getArmorTooltip`, `character_screen.nut:general_onEquipStashItem/general_onDropStashItemIntoBag`. Во втором случае нужен отдельный UI и правила сохранения/возврата предмета; ванильный `armor_upgrade` этого не даёт. Базовая реализация модулей и особой усталости от ответа не зависит.

## 3. Ограничение допустимых модулей и перков

### 3.1. Две обязательные проверки

**В собственном корпусе:** переопределить `setUpgrade(_upgrade)` и допускать только `null` или один из трёх собственных классов/ID. Чужой `armor_upgrade` не должен попасть в `m.Upgrade`, даже если вызов произошёл напрямую из генерации. Ванильный `setUpgrade` ничего не возвращает, поэтому UI-ветку нельзя строить на предполагаемом `false` от корпуса: модуль сам обязан вернуть `false` из `onUse`.

**В общем предмете-модуле:** его `onUse(_actor, _item)` должен проверить:

1. цель — собственный корпус автоматона;
2. `_actor` — носитель общего признака автоматона/механизма;
3. у `_actor.getSkills()` есть требуемый `perk.fd_*` через подтверждённый `hasSkill` (`data_014/scripts/skills/skill_container.nut:hasSkill:388-410`);
4. модуль ещё не использован и цель существует — ванильные проверки `armor_upgrade.onUse`;
5. только после всех проверок вызвать родительский `onUse` и вернуть его результат.

Предлагаемое соответствие (ID закрепляются при реализации, существующие реестры не переупорядочиваются):

| Модуль | Спрайт | Требуемый перк 5-го яруса |
|---|---|---|
| Штурмовой | `bust_auto_02` | `perk.fd_assault_module` |
| Осадный | `bust_auto_03` | `perk.fd_siege_module` |
| Батарея | `bust_auto_04` | `perk.fd_battery_module` |

### 3.2. Генерация и краевые случаи

- Минибосс получает соответствующий модульный перк/навыки до прямого `setUpgrade`; предмет не служит обходом требования перка.
- Для сценария 35 случайный модуль выдаётся отдельным предметом без установки и без бесплатного перка. До получения перка `onUse` возвращает `false`, предмет остаётся в сундуке.
- При загрузке уже сериализованного модуля не требуется вызывать `onAdded` повторно: характеристики читаются из сейва. Перк не следует проверять удалением предмета после load, чтобы не разрушать существующий сейв при изменении состава интеграций.
- При отказе ни старый модуль, ни `ConditionMax`, `Condition`, `StaminaModifier`, ни предмет в сундуке не должны измениться.
- Ванильный `armor.onUpdateProperties` добавляет прочность и `StaminaModifier` корпуса, затем вызывает `Upgrade.onUpdateProperties`: `data_014/scripts/items/armor/armor.nut:onUpdateProperties:345-367`. После установки/замены в UI вызывается `skills.update`, а `item_container.equip/unequip` делает это самостоятельно.

## 4. Навыки и внешность модуля без дублей

### 4.1. Единая синхронизация навыков

У каждого модуля должен быть один внутренний метод синхронизации, вызываемый из:

- `onAdded` — модуль только что установлен на уже надетый корпус;
- `onRemoved` — модуль заменён или снят;
- `onEquip` — корпус с сериализованным модулем надет, включая загрузку;
- `onUnequip` — весь корпус снят, модуль при этом остаётся на нём.

Ванильный `serpent_skin_upgrade` подтверждает необходимость обеих пар callback'ов: `data_014/scripts/items/armor_upgrades/serpent_skin_upgrade.nut:onEquip/onUnequip/onAdded/onRemoved:59-101`. Модный `boar_hide_upgrade` использует тот же путь для навыка: `bb_vanilla_plus/scripts/items/armor_upgrades/boar_hide_upgrade.nut:onEquip/onUnequip/onAdded/onRemoved:59-101`.

Правила реализации:

- каждый активный/пассивный навык модуля имеет уникальный ID и `IsStacking = false`;
- перед `add` проверяется `getSkillByID`/`hasSkill`; удаляются только навыки этого модуля по ID;
- навыки отсутствующего модуля не скрываются флагом, а удаляются, чтобы ИИ и `queryActives` их не видели;
- `removeByID` корректно использует отложенное `removeSelf`, если контейнер уже обновляется: `data_014/scripts/skills/skill_container.nut:removeByID/remove:76-145`;
- повторное `onAdded → onEquip → save/load → onEquip` оставляет ровно один экземпляр каждого навыка.

### 4.2. Смена целого спрайта

Ванильная броня сначала выбирает `Sprite`/`SpriteDamaged` по `ShowDamagedArmorThreshold`, задаёт `CorpseArmor`, затем вызывает `Upgrade.updateAppearance(app)`: `data_014/scripts/items/armor/armor.nut:updateAppearance:223-256`. Ванильный upgrade меняет только `ArmorUpgradeFront/Back` и их corpse-версии: `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:updateAppearance:120-135`.

Для модулей автоматона:

1. оставить у корпуса базовые `Sprite = bust_auto_01`, `SpriteDamaged = bust_auto_01_damaged`, `SpriteCorpse = bust_auto_01_dead`;
2. вызвать родительский `armor_upgrade.updateAppearance` с пустыми overlay-спрайтами, чтобы очистить upgrade-слои;
3. после родительского вызова записать в `_app.Armor` нужный `bust_auto_02/03/04` либо его `_damaged` по тому же порогу состояния;
4. в `_app.CorpseArmor` записать соответствующий `bust_auto_02/03/04_dead`;
5. при `setUpgrade(null)` ванильный `armor.updateAppearance` снова использует базовые поля и возвращает `bust_auto_01`.

Все 12 подтверждённых sprite ID есть в `bbros/bin/from_the_deep_entity/metadata.xml:550-565`: четыре обычных, четыре `_damaged`, четыре `_dead`. Не нужно создавать дополнительные front/back-варианты корпуса.

`armor.setArmor` вызывает `updateAppearance`, а `armor.onDamageReceived` делает это после изменения прочности, поэтому переход в `_damaged` не требует отдельного хука урона: `data_014/scripts/items/armor/armor.nut:setArmor/onDamageReceived:25-29,312-343`.

### 4.3. Обязательный отдельный путь смерти автоматона

Для автомата-игрока недостаточно поменять `CorpseArmor`:

- `player.onDeath` отдельно создаёт roster stub с `body_dead`, возможной головой/волосами/бородой, затем вызывает `human.onDeath`: `data_014/scripts/entity/tactical/player.nut:onDeath:899-1099`;
- `human.onDeath` создаёт тайловый `body_dead`, `CorpseArmor`, дополнительные части тела и corpse-запись: `data_014/scripts/entity/tactical/human.nut:onDeath:99-199,351-382`;
- `human.generateCorpse` по умолчанию задаёт `zombie_player` и органические custom-данные: `data_014/scripts/entity/tactical/human.nut:generateCorpse:385-435`.

Фаза 15 должна дать автоматону собственный `onDeath` и `generateCorpse`: один цельный `bust_auto_0X_dead`, отсутствие человеческих частей, `IsResurrectable = false`, `IsConsumable = false`, масло/обломки вместо крови и сохранение только нужных player-roster/obituary операций. Модель неорганического corpse-подтверждения есть у `sand_golem`: `data_014/scripts/entity/tactical/enemies/sand_golem.nut:generateCorpse:236-243`. Просто вызвать `player.onDeath` с новым `CorpseArmor` нельзя — получатся лишние спрайты и органическая corpse-запись.

## 5. Save/load: предмет, модуль, навыки и состояние

### 5.1. Подтверждённая последовательность

**Сохранение:**

1. `actor.onSerialize` сериализует `BaseProperties`, `Items`, `Skills`, имя и процент HP: `data_014/scripts/entity/tactical/actor.nut:onSerialize:4001-4011`.
2. `item_container.onSerialize` пишет текущий слот и `ClassNameHash` каждого предмета: `data_014/scripts/items/item_container.nut:onSerialize:1111-1141`.
3. `armor.onSerialize` пишет `Upgrade.ClassNameHash`, данные upgrade, затем `ConditionMax` и `StaminaModifier`: `data_014/scripts/items/armor/armor.nut:onSerialize:409-424`.
4. `armor_upgrade.onSerialize` через `item.onSerialize` сохраняет вариант, состояние, цену, flags и прежние характеристики брони: `data_014/scripts/items/armor_upgrades/armor_upgrade.nut:onSerialize:178-194`, `data_014/scripts/items/item.nut:onSerialize:704-732`.

**Загрузка:**

1. `armor.onDeserialize` создаёт upgrade по `scriptFilenameByHash`, делает `setArmor`, читает его данные и сохранённые характеристики; `onAdded` не вызывается: `data_014/scripts/items/armor/armor.nut:onDeserialize:426-463`.
2. `item_container.onDeserialize` вызывает `equip` для надетого предмета; это приводит к `armor.onEquip → Upgrade.onEquip`: `data_014/scripts/items/item_container.nut:onDeserialize:1143-1168`.
3. Только после предметов `actor.onDeserialize` вызывает `Skills.onDeserialize`: `data_014/scripts/entity/tactical/actor.nut:onDeserialize:4013-4023`.
4. `skill_container.onDeserialize` создаёт сериализованные навыки и добавляет их в контейнер: `data_014/scripts/skills/skill_container.nut:onDeserialize:1054-1076`.

### 5.2. Следствие для навыков модуля и перегрева

`skill.IsSerialized` по умолчанию `true`: `data_014/scripts/skills/skill.nut:m:64`. Если `Upgrade.onEquip` уже создал навык, последующий `skill_container.add` десериализованного навыка с тем же ID выполнит только `onRefresh` старого и не перенесёт поля нового экземпляра. Поэтому:

- восстанавливаемые предметом навыки должны иметь `IsSerialized = false`;
- изменяемое состояние модуля (перегрев батареи и аналоги) хранится в `m.*` самого upgrade и сериализуется его `onSerialize/onDeserialize` после вызова родителя;
- `Upgrade.onEquip` создаёт нужные навыки и передаёт им текущее состояние из предмета; предмет можно связать через подтверждённый `skill.setItem` (`data_014/scripts/skills/skill.nut:setItem:351-369`);
- безсостоятельные навыки заново создаются по установленному модулю, их дополнительная сериализация не нужна.

Это одновременно исключает дубли и сохраняет перегрев 0/25/50/75/100 при загрузке боя.

### 5.3. Усталость в сейве

`actor.onSerialize` сохраняет `getHitpointsPct`, но не `m.Fatigue`: `data_014/scripts/entity/tactical/actor.nut:onSerialize/onDeserialize:4001-4023`. Второе сериализуемое поле для `DamageFatigue` не нужно и не должно появляться. После загрузки `setHitpointsPct` и последующий `skills.update` пересчитывают усталость из HP и текущего максимума выносливости.

## 6. Единая формула усталости

Для собственного метода `FD_syncDamageFatigue()` обоих типов механизмов:

```text
MaxHP = max(1, getHitpointsMax())
MaxStamina = getFatigueMax()
HP = clamp(getHitpoints(), 0, MaxHP)
DamageFatigue = clamp(round(MaxStamina * (1.0 − HP / (MaxHP * 1.0))), 0, MaxStamina)
AvailableStamina = MaxStamina − DamageFatigue
```

`getHitpointsMax` и `getFatigueMax` уже применяют текущие свойства и округление вниз: `data_014/scripts/entity/tactical/actor.nut:getHitpointsMax/getFatigueMax:146-149,204-207`. Дополнительный `floor` не нужен; по ТЗ применяется `round`. Делитель переводится в float через `MaxHP * 1.0`.

| Состояние при `MaxHP = 100`, `MaxStamina = 200` | `DamageFatigue` | `AvailableStamina` |
|---|---:|---:|
| 100 HP | 0 | 200 |
| 50 HP | 100 | 100 |
| 20 HP | 160 | 40 |
| 0 HP, смерть | 200 | 0 |
| Ремонт 50 → 100 HP | 100 → 0 | 100 → 200 |

Значение записывается в существующие `m.Fatigue` и `m.PreviewFatigue`, но **текущий предпросмотр стоимости не должен затираться при каждом чтении**: `TurnSequenceBar` временно показывает `current + cost`, а после выполнения/отмены возвращает фактическую величину (`data_014/scripts/ui/screens/tactical/modules/turn_sequence_bar/turn_sequence_bar.nut:setActiveEntityCostsPreview/resetActiveEntityCostsPreview:650-731`).

Пересчёт обязателен после:

- любого разрешённого `setHitpoints` и `setHitpointsPct`;
- завершения `actor.onDamageReceived`, где HP меняется прямым присваиванием (`data_014/scripts/entity/tactical/actor.nut:onDamageReceived:1561-1571`);
- `onTurnStart`, `onMissed`, `onMovementStep/onMovementUndo`, `onCombatFinished`;
- `skills.update`, который сохраняет процент HP и ограничивает усталость текущим максимумом (`data_014/scripts/skills/skill_container.nut:update:412-458`);
- изменения максимума HP/выносливости от перков, травм и экипировки.

## 7. Источники усталости и точные переопределения

| Источник | Подтверждённое поведение | Решение только для механизма |
|---|---|---|
| Активный навык | `skill.use` проверяет `isAffordable`, списывает AP и вызывает `user.setFatigue(current + getFatigueCost())` | Собственный `setFatigue(_f)` игнорирует `_f` и вызывает единый пересчёт. `getFatigueCost` остаётся реальной ценой для проверки. `data_014/scripts/skills/skill.nut:use:649-725` |
| Проверка навыка | `isAffordable`, `isUsableOn` используют `fatigue + cost <= max` | Не менять. Игрок и ИИ проходят одинаковую проверку. `data_014/scripts/skills/skill.nut:isAffordable/isUsableOn:541-622` |
| Движение | `onMovementStep` проверяет AP и `m.Fatigue + cost <= max`, затем прямо меняет оба поля | Вызвать родителя, сохранить возвращаемый bool, затем пересчитать fatigue. AP сохраняется. `data_014/scripts/entity/tactical/actor.nut:onMovementStep:2532-2572` |
| Отмена движения | `onMovementUndo` возвращает AP и вычитает fatigue напрямую | Вызвать родителя и затем пересчитать fatigue; AP возвращается ванильно. `data_014/scripts/entity/tactical/actor.nut:onMovementUndo:2511-2530` |
| Промах по механизму | Ближний промах добавляет `FatigueLossOnBeingMissed = 2` | Вызвать родителя, затем пересчитать. `data_014/scripts/entity/tactical/actor.nut:onMissed:1448-1476`, `data_014/scripts/config/character.nut:74-76` |
| Входящий удар | `DamageFatigue` добавляется прямым присваиванием независимо от фактической потери HP | После родительского расчёта заменить значение формулой от фактического HP. `data_014/scripts/entity/tactical/actor.nut:onDamageReceived:1531-1543` |
| Начало хода | Прямо восстанавливает HP и меняет fatigue; `FatigueRecoveryRate` по умолчанию 15 | `HitpointsRecoveryRate = 0` у расового признака; после родителя пересчитать fatigue. Не полагаться только на `FatigueRecoveryRate = 0`, поскольку ваниль дополнительно ограничивает значение через `max − 15`. `data_014/scripts/entity/tactical/actor.nut:onTurnStart:1255-1275`, `data_014/scripts/config/character.nut:766-779` |
| Завершение боя игрока | `player.onCombatFinished` прямо ставит `m.Fatigue = 0` | После родителя пересчитать по сохранённому HP. `data_014/scripts/entity/tactical/player.nut:onCombatFinished:779-810` |
| Утомление от отбрасывания и восстановление эффектами | `applyFatigueDamage`, `recover`, `battle_flow` используют `setFatigue` | Перехватывается собственным `setFatigue`, отдельные хуки каждого навыка не нужны. `data_014/scripts/skills/skill.nut:applyFatigueDamage:1052-1057`, `data_014/scripts/skills/actives/recover_skill.nut:onUse:53-63`, `data_014/scripts/skills/perks/perk_battle_flow.nut:onTargetKilled:18-27` |
| Ежечасное восстановление HP на карте | `asset_manager.update` вызывает `bro.setHitpoints` для каждого раненого брата | Repair-only `setHitpoints` механизма блокирует увеличение HP по умолчанию; инженер/самопочинка/гильдия используют явный разрешающий repair-helper. `data_014/scripts/states/world/asset_manager.nut:update:916-931` |
| Лечение травм и медикаменты | `injury.onNewDay` расходует Medicine и со временем вызывает `removeSelf` | Общий базовый класс механических травм не вызывает ванильный `onNewDay`; ремонтные перки работают отдельно. `data_014/scripts/skills/injury/injury.nut:onNewDay:259-302` |
| Еда и жалованье | `player.getDailyFood/getDailyCost` читаются мировым менеджером | В автоматоне возвращать 0. `data_014/scripts/entity/tactical/player.nut:getDailyCost/getDailyFood:133-141`, `data_014/scripts/states/world/asset_manager.nut:update:850-893` |

**Запрещённое решение:** нельзя ставить `FatigueEffectMult = 0`. Это обнулит `skill.getFatigueCost` через свойства (`data_014/scripts/skills/skill.nut:getFatigueCost:372-402`) и нарушит требование проверки 20/30. Множители стоимости остаются рабочими; подавляется только фактическое изменение запаса.

## 8. Общие свойства механизмов для фазы 08A

- Общий `racial.fd_mechanism` добавляется обоим типам; проверка идёт по `getSkills().hasSkill("racial.fd_mechanism")`, а не по фракции. Ваниль подтверждает расовые навыки и ID: `data_014/scripts/skills/racial/skeleton_racial.nut:create:3-14`.
- `m.MoraleState = Ignore` устанавливается до `actor.onInit`, чтобы не добавлять стандартный morale-check; `actor.checkMorale` сам возвращает `false` для Ignore: `data_014/scripts/entity/tactical/actor.nut:onInit/checkMorale:2189-2205,2905-2915`. Собственный `setMoraleState` не должен позволить внешнему коду сменить Ignore на Fleeing/Steady.
- `IsImmuneToPoison = true` отсекает яд и споры/miasma: `data_014/scripts/config/tactical_entity_common.nut:onApplyMiasma:94-128`; `IsImmuneToBleeding = true` используется ванильными атаками: `data_014/scripts/skills/actives/cleave.nut:95-109`.
- `IsAffectedByInjuries = false` само по себе не подходит, потому что блокирует и будущие механические травмы. Нужна связка из перевода входящих списков в механические и фильтра ванильных `SkillType.Injury` при добавлении, разрешающего только `fd_mechanical_injury`. Ванильный боевой путь вызывает `injury.isValid`, а `player.addInjury` тоже его проверяет: `data_014/scripts/entity/tactical/actor.nut:1692-1741`, `data_014/scripts/entity/tactical/player.nut:addInjury:2181-2237`. Глобальный `skill_container.add` закрывает и редкие прямые `skills.add`.
- До родительского `onDamageReceived` `_hitInfo.Injuries` переводится из ванильного набора в соответствующий механический; иначе фильтр добавления пропустит ни одной травмы. Собственный `player.addInjury` выполняет тот же перевод до вызова родителя, чтобы отклонённая травма не снимала HP и не возвращала ложный успех (`data_014/scripts/entity/tactical/player.nut:addInjury:2225-2237`). Собственный `isReallyKilled` использует механический аналог `Const.Injury.Permanent`: ваниль выбирает постоянную травму и добавляет её напрямую, минуя `player.addInjury` (`data_014/scripts/entity/tactical/player.nut:isReallyKilled:834-867`). Сами механические списки появляются в фазе 09; в 08A закладывается только эта точка перевода.
- `IsImmuneToFire` остаётся `false`: он отменил бы и прямой урон огнём (`data_014/scripts/config/tactical_entity_common.nut:onApplyFire:131-156`). Ванильные burn-травмы отсекаются фильтром травм, а прямой урон разрешён ТЗ.
- `IsImmuneToStun`, `IsImmuneToDaze`, `IsImmuneToRoot`, `IsImmuneToKnockBackAndGrab` не устанавливаются: эти статусы разрешены.
- Для отсутствия звёзд талантов у `automaton_background` используется `IsUntalented = true`; `player.fillTalentValues` уже содержит такую проверку: `data_014/scripts/entity/tactical/player.nut:fillTalentValues:2032-2039`, `data_014/scripts/skills/backgrounds/character_background.nut:isUntalented:36-39`.
- Наследование `player.create` добавляет flag `human` (`data_014/scripts/entity/tactical/player.nut:create:712-724`). Для автоматона его нужно удалить через подтверждённый `tag_collection.remove`, чтобы человеческие проверки не подхватывали механизм: `data_014/scripts/tools/tag_collection.nut:remove:40-43`. Признак механизма остаётся независимым основным фильтром.

## 9. UI, предпросмотр и ИИ

| Потребитель | Подтверждённый источник | Единое поведение |
|---|---|---|
| Тултип навыка | `skill.getCostString` показывает `getFatigueCost` и окрашивает его по `isAffordableBasedOnFatiguePreview` | Стоимость не обнуляется; доступность совпадает с `isAffordable`. `data_014/scripts/skills/skill.nut:getCostString:519-522,566-579` |
| Предпросмотр навыка | `tactical_state.setActionStateBySkill` передаёт AP/fatigue/SkillID в TurnSequenceBar | Временный `current + cost` является предпросмотром проверки; после действия фактический `DamageFatigue` не растёт. `data_014/scripts/states/tactical_state.nut:setActionStateBySkill:1384-1423` |
| Предпросмотр пути | `computeEntityPath` использует `getFatigueCosts`, level-cost и `fatigueMax − fatigue` | Сохранить реальные стоимости terrain/Pathfinder. Полный путь с ценой выше доступного отклоняется. `data_014/scripts/states/tactical_state.nut:computeEntityPath:1443-1498` |
| Выполнение пути | `executeEntityTravel/updateCurrentEntity` повторно получает cost и вызывает navigator.travel с доступным запасом | Собственный `onMovementStep` сохраняет ту же проверку и подавляет только списание. `data_014/scripts/states/tactical_state.nut:1519-1551,1745-1764` |
| Доступность ИИ | `behavior.selectSkill` требует `skill.isUsable && skill.isAffordable`; атаки дополнительно используют `isUsableOn` | ИИ получает тот же `DamageFatigue` и не считает запрещённое действие доступным. `data_014/scripts/ai/tactical/behavior.nut:selectSkill:857-903`, `data_014/scripts/skills/skill.nut:isUsableOn:581-622` |
| Оценка полезности ИИ | `getFatigueScoreMult` учитывает стоимость, текущую усталость и восстановление | Это вес выбора, а не второй расчёт доступности; при восстановлении 0 повторное действие не наказывается накопленной усталостью. `data_014/scripts/ai/tactical/behavior.nut:getFatigueScoreMult:905-919` |
| Тактический и roster UI | `actor.getTooltip`, `player.getTooltip`, `UIDataHelper.addStatsToUIData`, TurnSequenceBar читают `getFatigue/getFatigueMax` | Пересчитанное `m.Fatigue` автоматически попадает в UI без JS. `data_014/scripts/entity/tactical/actor.nut:getTooltip:1107-1111`, `data_014/scripts/entity/tactical/player.nut:getTooltip:422-426`, `data_014/scripts/ui/global/data_helper.nut:addStatsToUIData:338-349` |

Отдельные JS-хуки для формулы не нужны. Reforged Lite также читает эти геттеры, поэтому конфликт с его панелью характеристик не требуется глобально обходить.

## 10. Минимальная карта изменений для реализации

| Область | Собственные изменения | Глобальные хуки |
|---|---|---|
| Признак и формула | `racial.fd_mechanism`, общий helper пересчёта; тонкие wrapper'ы в классах паука и автоматона | Нет |
| Активные навыки | `setFatigue`, `setHitpoints/setHitpointsPct`, `onDamageReceived`, `onMissed`, `onTurnStart`, `onMovementStep/onMovementUndo`, `onCombatFinished` у игрока | Нет; `skill.use`, `actor`, AI и `tactical_state` не хукаются |
| Ванильные травмы | Общий `fd_mechanical_injury`, перевод `_hitInfo.Injuries`, `addInjury` и `isReallyKilled` на собственные списки фазы 09 | Один хук `skill_container.add`: запретить механизму любой `SkillType.Injury`, который не является `fd_mechanical_injury` |
| Мировое обслуживание | Repair-only `setHitpoints`; явный `FD_repairHitpoints` для инженера/самопочинки/гильдии; `getDailyFood/getDailyCost = 0`; свой `onNewDay` механических травм | Нет; `asset_manager.update` покрыт собственным setter'ом |
| Корпус | Собственный armor с whitelist `setUpgrade`, базовыми `bust_auto_01*` и нужными свойствами | Нет |
| Модули | Общий `fd_automaton_module`: `onUse`, четыре callback'а синхронизации, `updateAppearance`, собственная сериализация состояния | Нет |
| Труп | Собственные `onDeath/generateCorpse`, цельный `bust_auto_0X_dead`, масло/обломки | Нет |
| Перегрев | Поле в upgrade + `IsSerialized = false` у восстанавливаемых навыков | Нет |

Единственный обязательный глобальный хук затрагивает добавление травм всем актёрам, но мгновенно пропускает обычных братьев и обычные навыки. Глобальных хуков fatigue/equip нет, что снижает риск пересечения с `bb_vanilla_plus` и Reforged Lite.

### Ограничения совместимости

- Прямые внешние записи `actor.m.Fatigue` и `actor.m.Hitpoints` в обход подтверждённых методов невозможно централизованно перехватить без глобального изменения ванили. Ванильные места учтены таблицей выше; сторонние интеграции должны вызывать `FD_syncDamageFatigue`/repair-helper, а не создавать свой счётчик.
- Repair-only `setHitpoints` блокирует любое обычное лечение механизма. Разрешение должно быть узкой однооперационной секцией в repair-helper с восстановлением флага, а не постоянным публичным обходом.
- `getFatigueScoreMult` влияет только на вес ИИ; если при игровом тесте конкретное поведение систематически отказывается от полезного модуля, настраивается собственный AI behavior, а не меняется формула доступности.
- Для сохранения состояния upgrade обязательны новые поля сериализации. Сохранять его в случайном active skill нельзя из-за порядка загрузки, описанного в §5.

## 11. Тестовая матрица для фаз 08A–08B, 15–21 и 35

### 11.1. Корпус, перки и внешность

1. **Базовый корпус:** без модуля живой/повреждённый/мёртвый вид — `bust_auto_01`, `bust_auto_01_damaged`, `bust_auto_01_dead`; нет человеческих головы, волос, бороды, кишок и zombie_player.
2. **Каждый модуль с перком:** установить через ПКМ и drag на надетый корпус; получить `bust_auto_02/03/04`, соответствующие damaged/dead и только навыки этого модуля.
3. **Без перка:** для каждого модуля `onUse == false`; предмет остаётся, прежний модуль, прочность, stamina и навыки не меняются. Проверить неправильный перк другой ветки.
4. **Чужие предметы:** модуль нельзя применить к обычной броне; ванильный и модовый upgrades нельзя применить к корпусу ни через UI, ни прямым `setUpgrade`.
5. **Замена A → B:** старые навыки удалены один раз, новые добавлены один раз; `m.Upgrade` один; целый спрайт и corpse сменились. Учесть ванильное уничтожение старого upgrade.
6. **Программное снятие:** `setUpgrade(null)` удаляет модульные навыки и возвращает `bust_auto_01*`; повторный вызов не создаёт эффектов. Отдельно закрыть `RECON-1` перед реализацией пользовательского снятия в сундук, если оно требуется.
7. **Снятие всего корпуса:** upgrade сохраняется в предмете, навыки неактивны; повторная экипировка восстанавливает ровно один экземпляр без дублей.
8. **Порог damaged:** опустить прочность через `ShowDamagedArmorThreshold` в обе стороны и починить; сменяется только нужный вариант спрайта.
9. **Смерть:** для базы и каждого модуля на тайле и в casualty roster ровно один цельный corpse, нет органических слоёв, resurrection/consumable отключены.
10. **Save/load:** повторить для базы и каждого модуля на живом, повреждённом и снятом в сумку корпусе; upgrade, прочность, stamina, навыки и внешность совпадают, дублей нет.
11. **Перегрев:** сохранить/загрузить 0/25/50/75/100, стрельбу и снятие 20 в начале хода; после load один навык и прежнее значение; при 100 стрельба запрещена.
12. **Сценарий 35:** случайный модуль без перка нельзя установить; после получения перка установка работает; цены сценария проверяются отдельно в его фазе.

### 11.2. Обязательный числовой цикл усталости

1. Создать механизм `100/100 HP`, `200 MaxStamina`: fatigue 0, available 200.
2. Нанести ровно 50 HP урона: получить `50 HP / 100 fatigue / 100 available`.
3. Починить до 100 HP через разрешённый repair-helper: получить `100 HP / 0 fatigue / 200 available`.
4. Повторить с дробным процентом HP, проверить `round` и clamp; урон только броне не меняет fatigue.
5. При 0 HP наступает обычная смерть, fatigue ограничивается 200, отрицательный available невозможен.

### 11.3. Навыки и движение на границе стоимости

1. Настроить `DamageFatigue = 180` при `MaxStamina = 200`: навык ценой 30 запрещён при available 20, UI и ИИ показывают одинаковый отказ.
2. Установить available ровно 30: навык разрешён; после использования остаётся fatigue 170/available 30, AP уменьшаются.
3. Повторить навык при достаточном AP: снова разрешён, fatigue и available не меняются; при недостатке AP запрещён независимо от stamina.
4. Проверить `useForFree` для riposte/AOO: нет неявного списания и нет обхода целевых проверок, кроме ванильного `_forFree`.
5. Движение с ценой пути 30 запрещено при available 20, разрешено при 30; полный путь с ценой 31 отклоняется предпросмотром.
6. Во время пути fatigue остаётся от HP, AP расходуются; `onMovementUndo` возвращает AP и не создаёт/не вычитает fatigue.
7. Проверить terrain, смену высоты, `MovementFatigueCostAdditional/Mult` и Pathfinder: проверка использует фактическую цену, списание отсутствует.
8. Предпросмотр показывает цену навыка/пути; после выполнения/отмены фактический `PreviewFatigue` снова равен `DamageFatigue`.

### 11.4. Отключённые стандартные изменения и обычный брат

1. Начало хода не восстанавливает HP и не меняет `DamageFatigue`; специальный ремонт HP меняет его по формуле.
2. Промах в ближнем бою не даёт +2; входящий удар не даёт отдельные +5; `applyFatigueDamage`, Recover, Battle Flow и эффекты через `setFatigue` не создают второй счётчик.
3. Завершение боя, смена MaxHP/MaxStamina и save/load не оставляют устаревшее fatigue.
4. Мировой час не лечит механизм; инженер расходует инструменты и чинит через helper, без инструментов останавливается; самопочинка и гильдия используют тот же пересчёт.
5. Еда, жалованье и Medicine механизма равны 0; механическая травма не исчезает по ванильному `injury.onNewDay`; постоянная устраняется только своей услугой.
6. Обычный брат в той же битве сохраняет стоимость и списание fatigue, +2 от промаха, +5 от удара, восстановление за ход, лечение HP/травм, еду и жалованье.
7. Яд, споры, кровотечение и ванильные травмы не добавляются механизму; оглушение, ошеломление, сети, корни и отбрасывание работают; прямой огонь наносит HP без burn-травмы.
8. В бою ванильный список травм даёт соответствующую механическую; `addInjury` события не наносит скрытого HP-урона при запрещённой травме; `isReallyKilled` выдаёт механическое постоянное повреждение, а не ванильное увечье.
9. Повторить тесты с Reforged Lite, затем без него: значения UI/ИИ одинаковы, в логе нет ошибок от хуков.

## 12. Готовность следующих фаз

- **08A:** подтверждены расовый признак, morale Ignore, immunity-поля, фильтр и точки перевода ванильных травм в механические, отсутствие ресурсов людей.
- **08B:** подтверждена единая формула, проверка навыка/движения, точки прямых записей fatigue и repair-only HP.
- **15:** подтверждена модель armor upgrade и полный путь предмета; перед пользовательским снятием модуля нужно закрыть `RECON-1`. Отдельный corpse-путь обязателен.
- **16–21:** карта модульных навыков готова; сериализацию перегрева и других состояний вести в upgrade, как описано в §5.
- **35:** модуль можно выдать отдельным предметом без перка; установка остаётся заблокированной до соответствующего перка.

Новых `\\TODO [ASSET]` и `\\TODO [BALANCE]` фаза 00A не добавила. Существующие в ТЗ задачи на иконки модулей, масло/обломки и баланс остаются в своих фазах.
