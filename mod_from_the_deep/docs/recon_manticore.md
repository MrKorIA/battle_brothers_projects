# 00B. Двухтайловая мантикора

**Статус:** исследование завершено; блокирующих вопросов и новых `\\TODO [RECON]` нет.
**Назначение:** техническая основа фаз 23A–23B и последующего использования мантикоры в спавнах и контрактах.
**Границы фазы:** игровой код, сборка и игровые тесты не выполнялись. Ниже — подтверждённое поведение `data_014`, выбранная схема реализации и обязательная тестовая матрица.

Сокращения путей:

- `data_014` — `Z:\GameMods\Battle Brothers\mods\!project\data_014`;
- `bbros` — `Z:\GameMods\Battle Brothers\mods\bbros`;
- ссылки вида `файл:метод:строки` ведут к фактически прочитанному исходнику;
- имена `FD_*` и `fd_*` ниже — предлагаемые новые функции и ID проекта, а не существующие ванильные API.

## 1. Итоговое решение

1. Голова и хвост — два отдельных наследника `scripts/entity/tactical/actor`, связанные `WeakTableRef`, по модели линдвурма. HP, свойства, броня, предметы, morale и XP принадлежат голове; тайл, активные навыки, ОД, AI и зона контроля у частей отдельные.
2. `getXPValue()` хвоста возвращает `0`. Голова — единственная world troop и единственный источник XP, kill-credit и morale-события о смерти существа. Это исключает повторное начисление за два вызова `kill`.
3. Спавн выполняется только через pair-aware helper: сначала выбираются два соседних допустимых тайла, затем голова ставится обычным `Tactical.spawnEntity`, а её `onInit` создаёт хвост с `ParentID`. Хвост никогда не входит в world spawn-list отдельным troop.
4. После движения хвост перемещает **голова**, а не собственный AI. Следование — бесплатная часть перемещения головы через подтверждённый `Navigator.teleport`; оно не даёт хвосту дополнительного хода или атаки. В AI хвоста нет `ai_move_tail`, `ai_engage_melee`, `ai_roam`, `ai_charge` и других behaviors перемещения.
5. Приоритет тайла хвоста: прежний тайл головы, точно задний, два задне-боковых, два боковых. Передние направления запрещены. Если допустимого тайла нет, обычный шаг или прыжок головы запрещается до его совершения; разрыв пары не используется как fallback.
6. Обычная атака хвоста и пробив используют один явный список тайлов. Цель находится на прямой на расстоянии 1–2; пробив добавляет ровно два следующих тайла за ней. UI, AI и исполнение используют один расчёт, а промах или смерть первой цели не обрывает продолжение.
7. Голова использует дугу ванильного `swing` на три тайла. Прыжок использует проверки `charge` на дальности до 5, но имеет собственный callback посадки: одна усиленная `attackEntity`, без `stunned_effect` и без AoE.
8. Обе части могут иметь собственную зону контроля и одну одноцелевую атаку возможности. Два AOO по цели, соседней с обеими частями, являются атаками двух разных актёров; повторный AOO той же части или AoE вместо AOO запрещаются настройкой навыков.

## 2. Подтверждённая модель линдвурма

### 2.1. Создание и связь

| Аспект | Подтверждённое поведение | Источник |
|---|---|---|
| Связь | Голова хранит `m.Tail`; хвост — `m.Body`; обе ссылки создаются через `WeakTableRef` | `data_014/scripts/entity/tactical/enemies/lindwurm.nut:onInit:317-351` |
| ParentID | При спавне хвоста четвёртым аргументом передаётся ID головы; `lindwurm_tail.onInit` читает `m.ParentID`, находит голову и разделяет её item container | `data_014/scripts/entity/tactical/enemies/lindwurm.nut:onInit:345-350`; `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:onInit:485-493` |
| Общие свойства | Хвост перенаправляет голове `getBaseProperties`, `getCurrentProperties`, `setCurrentProperties`, `getItems`, HP, fatigue, morale, armor и initiative | `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:getBaseProperties/getHitpoints/getFatigue/getArmor:6-119` |
| Раздельные свойства | У хвоста собственные skills, AI agent, тайл и ОД; его `getIdealRange()` отличается от головы | `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:create/onInit/getIdealRange:126-175,485-549` |
| Первоначальный тайл | Ваниль выбирает `NE`, затем `SE`, затем первый свободный из шести соседних | `data_014/scripts/entity/tactical/enemies/lindwurm.nut:onInit:317-347` |
| Фракция и morale | `setFaction`, `checkMorale`, `updateOverlay` головы синхронизируют хвост | `data_014/scripts/entity/tactical/enemies/lindwurm.nut:updateOverlay/setFaction/checkMorale:216-244` |

Ванильный `onInit` оставляет голову без хвоста, если свободного соседнего тайла нет: ветка `spawnTile != null` просто не выполняется (`data_014/scripts/entity/tactical/enemies/lindwurm.nut:onInit:317-352`). Для мантикоры это недопустимо; поэтому обязателен предварительный выбор пары и проверка результата после размещения.

### 2.2. Урон, смерть и награда

- Попадание по голове проходит обычный `actor.onDamageReceived`. У хвоста есть собственный полный обработчик, который принудительно ставит `BodyPart.Body`, использует свойства головы, изменяет `Body.m.Hitpoints`, показывает кровь/Shake на хвосте и при 0 HP вызывает `tail.kill`: `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:onDamageReceived:182-419`.
- Просто вызвать `body.onDamageReceived` из хвоста нельзя: тогда эффекты попадания и смерть будут относиться к тайлу головы. Собственный обработчик хвоста сохраняется, но кислотная кровь, чешуя, лут и ванильные ID линдвурма из него не переносятся.
- `head.kill` сначала помечает голову `IsDying`, затем убивает живой хвост; `tail.kill` вызывает базовый kill и затем убивает голову, если та ещё не умирает. Флаги `IsAlive/IsDying` разрывают рекурсию: `data_014/scripts/entity/tactical/enemies/lindwurm.nut:kill:203-214`; `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:kill:474-483`.
- Обе части создают собственный corpse на своём тайле; предметы и основной лут создаются головой: `data_014/scripts/entity/tactical/enemies/lindwurm.nut:onDeath/generateCorpse:80-143,188-201`; `data_014/scripts/entity/tactical/enemies/lindwurm_tail.nut:onDeath/generateCorpse:422-467`.
- Общий `actor.kill` вызывает `killer.onActorKilled` для каждой части: `data_014/scripts/entity/tactical/actor.nut:kill:3395-3448`. Ванильный хвост возвращает XP головы (`lindwurm_tail.nut:getXPValue:86-89`), а игрок начисляет XP за каждый такой вызов (`data_014/scripts/entity/tactical/player.nut:onActorKilled:1185-1213`). Kill counter также увеличивается при `XPValue > 0`: `data_014/scripts/skills/special/stats_collector.nut:onTargetKilled:21-36`.

**Решение для мантикоры:** `fd_manticore_tail.getXPValue()` всегда возвращает `0`. Два corpse остаются, но XP, счётчик убийства и morale от `onOtherActorDeath` срабатывают только для головы. Заодно хвост не увеличивает число боевых существ в `tactical_entity_manager`, который использует `getXPValue() != 0` для подсчёта: `data_014/scripts/entity/tactical/tactical_entity_manager.nut:227-243,269-271`.

### 2.3. Кто двигает ванильный хвост

1. `lindwurm.onMovementFinish` сам не меняет тайл хвоста, а вызывает `TurnSequenceBar.moveEntityToFront(tail.ID)`: `data_014/scripts/entity/tactical/enemies/lindwurm.nut:onMovementFinish:355-363`.
2. У хвоста есть `lindwurm_tail_agent` с `ai_move_tail`: `data_014/scripts/ai/tactical/agents/lindwurm_tail_agent.nut:onAddBehaviors:21-30`.
3. `ai_move_tail` оценивает текущий тайл и соседние с головой клетки по ценности атаки; текущая клетка получает бонус и при уже идущем ближнем бое behavior может не двигать хвост: `data_014/scripts/ai/tactical/behaviors/ai_move_tail.nut:onEvaluate:67-130`.
4. Выбранный тайл передаётся в `move_tail_skill`, который проверяет только `IsEmpty` и дистанцию до головы `<= 1`, затем асинхронно вызывает `Navigator.teleport`: `data_014/scripts/skills/actives/move_tail_skill.nut:onVerifyTarget/onUse/onTeleportStart:41-94`.
5. `moveEntityToFront` ничего не делает, если хвост уже завершил ход: `data_014/scripts/ui/screens/tactical/modules/turn_sequence_bar/turn_sequence_bar.nut:moveEntityToFront:543-580`.

Следовательно, ванильная схема сама по себе не гарантирует ни заднее положение, ни следование после ожидания/завершённого хода хвоста. Для мантикоры она заменяется на head-driven follow.

## 3. Диаграмма состояний пары

```text
SpawnPairRequested
  | два соседних допустимых тайла найдены
  v
LinkedStable <-----------------------------+
  | голова начинает движение               |
  | сохраняются HeadOrigin и TailOrigin    |
  v                                        |
HeadMoving                                 |
  | onMovementStep: нет тайла хвоста?      |
  |-- да: шаг отклонён, пара остаётся -----+
  |-- нет: голова завершает движение       |
  v                                        |
TailFollowing                              |
  | прежний/задний/боковой тайл выбран     |
  | teleport хвоста завершён               |
  +----------------------------------------+
  | нет ни одного тайла при проверке прыжка
  +--> действие головы не начинается -----> LinkedStable

LinkedStable -- урон до 0 HP по любой части --> PairDying
PairDying --> corpse головы + corpse хвоста --> BothRemoved
HeadRetreat --> хвост удалён без самостоятельного бегства --> HeadRetreated
TailFollowing --> смерть головы от эффекта/AOO --> PairDying
```

`TailFollowing` — техническое состояние с `m.TailFollowPending` и монотонным номером перемещения. Повторный callback с тем же номером игнорируется. После смерти любой части новые follow/attack callbacks не запускаются, а уже пришедшие проверяют `isAlive`, `isDying`, `isNull` и ID перемещения.

## 4. Размещение на карте

### 4.1. Pair-aware spawn helper

`::FromTheDeep.Manticore.spawnPair(headTile, preferredTailDirection, faction)` выполняет:

1. Проверяет `headTile.IsEmpty`, отсутствие актёра и допустимую высоту.
2. Строит кандидатов хвоста в порядке: preferred rear, rear±1, rear±2, остальные направления. Для скриптованной ровной карты дополнительно действуют ограничения площадки из гайда; для обычной тактической карты достаточно проходимого тайла и разницы высот не более 1.
3. Если пары нет, helper возвращает `null` и вызывающий spawner выбирает другой headTile. Однотайловая мантикора не создаётся.
4. Если пара есть, вызывает подтверждённый `Tactical.spawnEntity(headScript, x, y)`. `fd_manticore.onInit` повторно проверяет кандидата и создаёт `fd_manticore_tail` на `spawnTile.Coords.X/Y`, передавая `getID()` четвёртым аргументом — фактическая сигнатура ванили.
5. После спавна сохраняет обе `WeakTableRef`, копирует цвет и saturation головы в хвост и задаёт фракцию голове; её `setFaction` синхронизирует хвост.

`Tactical.spawnEntity` и `spawnTile.Coords` подтверждены `lindwurm.nut:onInit:345-350`. Для ручного размещения нельзя путать `Coords` с `SquareCoords` и координатами `addEntityToMap`: преобразование `y_hex = y_square - x/2` зафиксировано в `../../docs/locations/tactical_location_guide.md:73-139`. В `BeforeDeploymentCallback` актёры создаются через `Tactical.spawnEntity`, а `this.new` не используется (`../../docs/locations/tactical_location_guide.md:75-89`).

### 4.2. Защита от прямого спавна в обход helper

Собственный `fd_manticore.onInit` сканирует все шесть соседей даже после preferred direction. Если хвост всё же не создан, выставляется `m.PairingFailed`; после завершения размещения голова удаляется через подтверждённый `killSilently` с предупреждением в лог (`data_014/scripts/entity/tactical/actor.nut:killSilently:3390-3393`). Живой однотайловой мантикоры с активными навыками не остаётся.

Все собственные спавны фаз 23–25 и 45 обязаны использовать helper. Хвост не регистрируется отдельно в `Const.World.Spawn.Troops`; в world party существует одна troop головы.

## 5. Выбранный алгоритм движения

### 5.1. Единый набор кандидатов хвоста

`FD_getTailCandidates(headOrigin, headDestination, allowCurrentTiles)` возвращает упорядоченный список. Если `headOrigin.ID == headDestination.ID`, перемещения не было: возвращается только текущий допустимый тайл хвоста, а направление не вычисляется. При разных тайлах порядок такой:

1. `headOrigin`, если он соседний с `headDestination`;
2. направление `rear = (headOrigin.getDirectionTo(headDestination) + 3) % 6`;
3. `rear - 1`, `rear + 1`;
4. `rear - 2`, `rear + 2`.

Направления движения `dir`, `dir - 1`, `dir + 1` не включаются: это перед и передние фланги головы. Модульная арифметика направлений и `getDirectionTo/getNextTile` применяются ванильными навыками; коррекция направления на 3 есть в `skill.spawnAttackEffect`: `data_014/scripts/skills/skill.nut:spawnAttackEffect:1014-1039`.

Кандидат принимается, если:

- тайл существует и соседний с головой;
- `IsEmpty` и нет другого актёра;
- `abs(candidate.Level - headDestination.Level) <= 1`;
- при предварительной проверке разрешается текущий тайл головы — он освободится после шага — и текущий тайл хвоста, если хвост может там остаться;
- это не `headDestination` и не недопустимый `IsSpecialTerrain` на подготовленной скриптованной площадке.

Проверки тайлов `IsEmpty`, `IsOccupiedByActor`, `IsSpecialTerrain`, `Level` и отсутствие `hasObject()` зафиксированы в `../../docs/locations/tactical_location_guide.md:105-139`.

### 5.2. Обычное движение головы

- `fd_manticore.onMovementStart` сохраняет текущий тайл головы и хвоста до вызова родителя. Родитель снимает старую зону контроля и occupation: `data_014/scripts/entity/tactical/actor.nut:onMovementStart:2574-2601`.
- `fd_manticore.onMovementStep(_tile, _levelDifference)` сначала вызывает `FD_getTailCandidates` для предполагаемого нового положения. Если список пуст, возвращает `false` **до** родительского списания ОД/усталости. Иначе возвращает результат `actor.onMovementStep`.
- Ванильный `actor.onMovementStep` уже использует `false` при запрещённом или недоступном шаге и списывает ресурсы только при успехе: `data_014/scripts/entity/tactical/actor.nut:onMovementStep:2532-2572`.
- Проверка каждого шага покрывает полный, частичный и усечённый navigator path. Фильтрации только конечной цели ИИ недостаточно: `ai_engage_melee` вычисляет фактический `movementCosts.End` и может укорачивать путь (`data_014/scripts/ai/tactical/behaviors/ai_engage_melee.nut:837-895`), а затем вызывает `navigator.travel` (`:1400-1475`).
- `fd_manticore.onMovementFinish` вызывает родителя, который восстанавливает зону контроля/occupation и применяет эффекты тайла (`actor.nut:onMovementFinish:2603-2702`), затем запускает follow, если голова ещё жива.

Это намеренно консервативное правило двухтайлового существа: голову нельзя протащить через клетку, где всё её тело не помещается, даже если однотайловый navigator path существует.

### 5.3. Follow хвоста

`FD_finishHeadMovement(origin, movementSerial)`:

1. Получает первый допустимый кандидат. Первый свободный `headOrigin` всегда выигрывает; при длинном движении выигрывает точный rear, затем rear±1 и rear±2.
2. Если хвост уже на выбранном тайле, только очищает pending-флаг и обновляет dirty/ориентацию.
3. Иначе вызывает `Tactical.getNavigator().teleport(tail, target, FD_onTailFollowDone, tag, false, 3.0)` — сигнатура и скорость подтверждены `move_tail_skill.nut:onTeleportStart:91-103`.
4. До callback хранит `TailFollowPending`; повторный запуск запрещён. Для AI головы объявляется evaluation delay 2000 по образцу `ai_move_tail.nut:onExecute:149-160`.
5. Callback проверяет serial, живость пары, фактический тайл и соседство, очищает pending и синхронизирует damaged/orientation. Хвост не получает ОД, новый ход или дополнительную атаку.

Инициатива хвоста остаётся `head.getInitiative() - 1`, как у ванили (`lindwurm_tail.nut:getInitiative:81-84`), но `moveEntityToFront` не используется. Поэтому follow происходит и если хвост уже ходил; повторной активации хвоста не происходит.

### 5.4. Полная блокировка и внешнее перемещение

- **Обычный шаг:** отклоняется `onMovementStep`; прежняя пара сохраняется.
- **Прыжок:** `onVerifyTarget` возвращает `false`, если у посадки нет хвостового тайла; teleport головы не начинается.
- **Repelled после прыжка:** каждый alternate/return tile проходит ту же проверку; исходная пара сохраняется как последний допустимый вариант.
- **Knockback/grab:** обе части получают `IsImmuneToKnockBackAndGrab = true`, чтобы стороннее перемещение не обходило проверку пары. Ваниль задаёт это обеим частям линдвурма: `lindwurm.nut:onInit:258-268`, `lindwurm_tail.nut:onInit:493-502`.
- **Root:** обе части получают технический `IsImmuneToRoot = true` по той же модели. Оглушение и ошеломление не являются обязательными для целостности пары и остаются предметом баланса, а не скрытым следствием движения.

Если сторонний мод перемещает голову в обход этих проверок, её `onMovementFinish` всё равно вызывает follow; callback'и ванильного involuntary movement используют тот же `Navigator.teleport`: `data_014/scripts/states/tactical_state.nut:handleInvoluntaryMovement:1063-1110`. Такая совместимость проверяется отдельно, но не требует глобального хука основного мода.

## 6. Навыки фазы 23B

### 6.1. Общий расчёт прямой

`FD_getTailAttackLine(origin, target, continuationLength)` не использует приближение по экранным координатам:

1. Вызывает `skill.onVerifyTarget` для первичной цели: живой attackable actor, запрет союзной первичной цели и `MaxLevelDifference` уже проверяются там (`data_014/scripts/skills/skill.nut:onVerifyTarget:942-976`).
2. Берёт `dir = origin.getDirectionTo(target)` и последовательно идёт `getNextTile(dir)`, пока не достигнет `target.ID`. Если цель не найдена за максимум два шага, это не прямая — действие запрещено.
3. Каждый промежуточный тайл до первичной цели обязан существовать, быть `IsEmpty` и иметь допустимую высоту. Атака не перескакивает через промежуточного актёра, стену или непроверенный тайл.
4. В `affected` первым добавляется target. Затем ровно `continuationLength` раз делается шаг тем же `dir`. Отсутствие тайла, твёрдый объект без актёра или недопустимая высота обрывают продолжение до него.
5. Атакуются только живые `isAttackable()` существа из `affected`. Союзники за первичной целью могут быть задеты, как в ванильном `split`; собственные части с флагом `fd_manticore` исключаются. AI штрафует союзников заранее.
6. `onVerifyTarget`, `onTargetSelected/getAffectedTiles`, AI score и `onUse` получают один и тот же список, а не независимые направления.

Базовый `skill.isUsableOn/use` отдельно проверяет MinRange/MaxRange и вызывает `onVerifyTarget`: `data_014/scripts/skills/skill.nut:isUsableOn/use:581-725`. Ванильная проверка melee на дальности 2 контролирует лишь высоту midpoint и не доказывает прямую (`skill.nut:onVerifyTarget:959-974`), поэтому собственный helper обязателен.

### 6.2. Обычная атака хвоста — `actives.fd_manticore_tail`

- `IsTargetingActor = true`, `IsAttack = true`, `IsAOE = false`, `MinRange = 1`, `MaxRange = 2`.
- Использует `FD_getTailAttackLine(..., 0)` и один `attackEntity` по первичной цели.
- `IsIgnoredAsAOO = false`: это единственный AOO хвоста. На соседнем тайле линия всегда допустима, на дальность 2 AOO не вызывается, поскольку зона контроля распространяется на соседей.
- `getIdealRange()` хвоста — 2. ОД/усталость и урон — существующий `\\TODO [BALANCE]` ТЗ §10.2.

### 6.3. Пробивающий выпад — `actives.fd_manticore_pierce`

- Те же цель и дальность 1–2, `IsAOE = true`, `IsIgnoredAsAOO = true`.
- `continuationLength = 2`: при цели на 1 поражаются тайлы 1–3 от хвоста, при цели на 2 — тайлы 2–4.
- `onUse` проходит `affected` по порядку и вызывает отдельный `attackEntity` для каждого подходящего актёра. Результат каждого сохраняется в отдельной переменной, затем объединяется через `success || ret`, чтобы `||` не обрывал вызовы.
- Промах, отсутствие актёра и смерть предыдущей цели не останавливают линию. Останавливаются только смерть/умирающее состояние атакующего или ранее найденный геометрический барьер.
- Подсветка и AI охватывают оба продолжения. Ванильный `tail_slam_split` добавляет только один тайл (`data_014/scripts/skills/actives/tail_slam_split_skill.nut:onUse:94-134`), поэтому напрямую не подходит.

### 6.4. Cleave головы — `actives.fd_manticore_cleave`

Выбирается точная дуга ванильного `swing`: выбранный `dir`, затем `dir - 1` и `dir - 2` по модулю 6. Это три последовательных тайла перед головой, а не любые три соседа. Исполнение и подсветка подтверждены `data_014/scripts/skills/actives/swing.nut:onUse/onTargetSelected:80-153`.

- `MinRange = MaxRange = 1`, `IsAOE = true`, `IsIgnoredAsAOO = true`.
- Каждый из трёх актёров атакуется независимо; после смерти головы цикл прекращается.
- Части с `fd_manticore` не поражаются; другие союзники допускаются к friendly fire и учитываются AI.
- Для одноцелевого AOO головы существует отдельный `actives.fd_manticore_bite_zoc`, без дуги и усиления. Cleave никогда не выбирается контейнером как AOO.

### 6.5. Прыжок — `actives.fd_manticore_pounce`

Основа — `charge`, а не `unstoppable_charge`: у первого есть посадка, проверка пути/ZOC и repel; у второго — AoE со stagger/stun/knockback (`data_014/scripts/skills/actives/charge.nut:64-322`; `unstoppable_charge_skill.nut:onTeleportDone/applyEffectToTarget:159-322`).

Собственный навык:

1. `MinRange = 1`, `MaxRange = 5`, `MaxLevelDifference = 1`, `IsTargetingActor = false`, `IsAttack = true`, `IsIgnoredAsAOO = true`, `IsSerialized = false`; `IsSpent` сбрасывается в `onTurnStart`.
2. `isUsable` повторяет запрет старта во вражеской зоне контроля из `charge.nut:isUsable:64-67`.
3. `onVerifyTarget` требует пустую посадку, допустимый путь и высоту, минимум одного живого вражеского соседа посадки и минимум один `FD_getTailCandidates` для неё. Путь проверяется по тайлам; перед `getTile` добавляется `Tactical.isValidTile`, который ванильный `charge` применяет при спавне пыли (`charge.nut:onUse:137-149`).
4. `onUse` сохраняет OldTile и serial, затем вызывает `Navigator.teleport` с собственным callback (`charge.nut:onUse:118-155`).
5. Callback сохраняет ванильные проверки AOO/repel, но фильтрует repel-destinations по месту для хвоста. Успешная посадка без repel выбирает одного случайного живого вражеского соседа и вызывает **один** `attackEntity` этим же навыком.
6. Усиление находится в `onAnySkillUsed` только для `_skill == this`: `attackEntity` строит свойства именно для текущего навыка (`data_014/scripts/skills/skill.nut:attackEntity:1317-1325`). Отдельный скрытый удар и повторный расход ОД не нужны.
7. Весь блок `stunned_effect` удаляется. Нет оглушения, AoE, второго удара или бесплатного cleave. При repel усиленная атака не выполняется, `IsSpent` остаётся `true`.
8. После окончательной посадки/repel явно вызывается `FD_finishHeadMovement(OldTile, serial)`. Дополнительный `actor.onMovementFinish`, если движок его вызовет, отсекается тем же serial.

## 7. Зона контроля, повреждения и ориентация

### 7.1. Зона контроля и AOO

- `actor.hasZoneOfControl` требует живого не stunned не fleeing актёра и наличие `getAttackOfOpportunity`: `data_014/scripts/entity/tactical/actor.nut:hasZoneOfControl:1902-1905`.
- Контейнер выбирает один активный targeted attack с `MinRange <= 1`, исключая ranged, disabled и `IsIgnoredAsAOO`: `data_014/scripts/skills/skill_container.nut:getAttackOfOpportunity:503-528`.
- AOO вызывается через `skill.useForFree`, но target verification продолжает работать: `actor.nut:onAttackOfOpportunity:2739-2780`; `skill.nut:use/useForFree:649-731`.
- При обычном движении старая зона снимается в `onMovementStart`, новая ставится в `onMovementFinish`; повторное добавление защищено `IsExertingZoneOfControl`: `actor.nut:setZoneOfControl:1912-1929`. При follow используется тот же ванильный navigator, а callback обязан оставить хвост с ровно одной активной зоной на новом тайле.
- У головы AOO — только `fd_manticore_bite_zoc`; у хвоста — только `fd_manticore_tail`. Cleave, pierce и pounce имеют `IsIgnoredAsAOO = true`.

Допустимый случай: враг, соседний с обеими частями, может получить по одному AOO от каждой. Недопустимые случаи: два вызова одной части, зона со старого тайла, AOO после смерти, cleave/pierce/pounce как AOO.

### 7.2. Повреждённые и мёртвые варианты

В `bbros/bin/from_the_deep_object/metadata.xml:25-31` фактически есть:

- `bust_manticore_body_01`, `_damaged`, `_dead`;
- `bust_manticore_head_01_dead`;
- `bust_manticore_back_body_01`, `_damaged`, `_dead`.

Ваниль показывает injury layer при `HP <= 50%`: `data_014/scripts/entity/tactical/actor.nut:onUpdateInjuryLayer:2814-2859`. Поскольку HP общие, после попадания по любой части единый `FD_syncDamageVisuals` вызывает `onUpdateInjuryLayer` у обеих. Иначе удар по голове оставил бы хвост визуально целым.

При спавне хвост копирует `Color` и `Saturation` головы по ванильной модели (`lindwurm.nut:onInit:347-350`). Ваниль выбирает corpse flip независимо и случайно у головы и хвоста (`lindwurm.nut:onDeath:80-100`; `lindwurm_tail.nut:onDeath:422-435`). Мантикора использует один flip головы для обоих corpse и `m.IsCorpseFlipped`, чтобы мёртвое тело визуально не распадалось. Живые слои не получают самодельного поворота на 6 направлений: ванильные линдвурм и `move_tail` не вызывают `setHorizontalFlipping`, а атакующие эффекты отдельно учитывают `Camera.IsFlipped` (`skill.nut:spawnAttackEffect:1021-1031`).

Полный аудит PNG, orientation и звуков остаётся в фазе 00F/56C; для схемы двух частей новых `\\TODO [ASSET]` не добавлено.

## 8. Карта навыков и ИИ

| Сущность | Behaviors | Правила выбора |
|---|---|---|
| Голова | `ai_roam`, `ai_flee`, `ai_retreat`, `ai_engage_melee`, `ai_break_free`, `ai_attack_swing`, `ai_charge` | У экземпляра `ai_engage_melee` `PossibleSkills = [fd_manticore_pounce]`; у `ai_attack_swing` — только cleave, `MinTargets = 1`; у `ai_charge` — только pounce |
| Хвост | собственный `ai_fd_manticore_pierce`, ванильный `ai_attack_default` | У pierce behavior только `fd_manticore_pierce`, минимум две выгодные цели; у default только обычная атака хвоста. Behaviors перемещения отсутствуют |

- `ai_charge` сам возвращает нулевой score и только настраивает engagement ranges (`data_014/scripts/ai/tactical/behaviors/ai_charge.nut:onEvaluate:16-39`); pounce выполняет `ai_engage_melee` через `Skill.use`: `ai_engage_melee.nut:onExecute:1412-1422`.
- Ванильный `ai_attack_swing` уже оценивает дугу `dir`, `dir - 1`, `dir - 2` и friendly fire: `data_014/scripts/ai/tactical/behaviors/ai_attack_swing.nut:getBestTarget:102-173`.
- Ванильный `ai_attack_default` выбирает цели в MinRange/MaxRange навыка и применяет melee target evaluation: `data_014/scripts/ai/tactical/behaviors/ai_attack_default.nut:onEvaluate:70-129`.
- `ai_fd_manticore_pierce` наследует поведение `ai_attack_split` и использует `ID/Order/Score.Split`, поэтому новых записей в глобальных AI-реестрах не требуется. Его scorer вызывает `FD_getTailAttackLine` с длиной 2.
- Ванильный `ai_attack_split` нельзя использовать механически с `Length = 3`: в цикле он каждый раз берёт `targetTile.getNextTile(dir)` вместо `nextTile.getNextTile(dir)` и потому повторно оценивает первый тайл продолжения (`data_014/scripts/ai/tactical/behaviors/ai_attack_split.nut:getBestTarget:126-152`). Собственный scorer устраняет это через общий список.
- Собственные agents могут переиспользовать `Const.AI.Agent.ID.Lindwurm` для behavior multipliers, как это уже делает ванильный tail agent (`lindwurm_tail_agent.nut:create:3-19`). `EntityType` мантикоры при этом отдельный и добавляется только в конец реестра в фазе 01; тип `Lindwurm` не маскируется под мантикору.

## 9. Save/load и жизнь world troop

- Ванильные `lindwurm.nut` и `lindwurm_tail.nut` не имеют `onSerialize/onDeserialize`. Общий actor сохраняет BaseProperties, Items, Skills, имя, процент HP и XP, но не `Tail`, `Body`, тайлы или follow-state: `data_014/scripts/entity/tactical/actor.nut:onSerialize/onDeserialize:4001-4023`; `entity.nut:onSerialize/onDeserialize:122-130` добавляет только Flags.
- Мантикора — боевые актёры, создаваемые заново из одной world troop головы. Отдельный persistent объект хвоста и сериализация ссылок/тайлов не добавляются. `Tail`, `Body`, `HeadOrigin`, `TailOrigin`, pending и serial существуют только внутри боя.
- `m.WorldTroop` назначается только голове. Хвост не удаляет troop повторно; общий actor делает это через собственное `m.WorldTroop`: `data_014/scripts/entity/tactical/actor.nut:kill:3522-3528`.
- Повторный запуск боя создаёт пару заново через `onInit`; навыки имеют `IsSerialized = false`, а `IsSpent` прыжка сбрасывается `onTurnStart`.
- Сторонний combat-save потребует отдельной проверки восстановления weakrefs и отмены старых navigator callbacks. Это вне поддерживаемой ванильной модели текущего ТЗ и не добавляет обязательного состояния основному моду.

## 10. Минимальная карта реализации

| Новый элемент | Содержимое | Глобальные хуки |
|---|---|---|
| `mod_from_the_deep/manticore_pair.nut` | Namespace helper: spawnPair, кандидаты хвоста, линия атаки, синхронизация визуала | Нет; включается собственным `load.nut` |
| `scripts/entity/tactical/enemies/fd_manticore.nut` | Связь, спавн, shared HP, head AI, движение, смерть, loot, единый XP | Нет |
| `scripts/entity/tactical/enemies/fd_manticore_tail.nut` | Перенаправление свойств, входящий урон, смерть, `XPValue = 0`, attack-only AI | Нет |
| `scripts/skills/actives/fd_manticore_tail.nut` | Обычная атака 1–2 и AOO хвоста | Нет |
| `scripts/skills/actives/fd_manticore_pierce.nut` | Цель 1–2 + два тайла за ней | Нет |
| `scripts/skills/actives/fd_manticore_cleave.nut` | Дуга головы на три тайла | Нет |
| `scripts/skills/actives/fd_manticore_bite_zoc.nut` | Одноцелевой AOO головы | Нет |
| `scripts/skills/actives/fd_manticore_pounce.nut` | Прыжок до 5, AOO/repel, одна усиленная атака | Нет |
| `scripts/ai/tactical/agents/fd_manticore_agent.nut`, `fd_manticore_tail_agent.nut` | Только перечисленные behaviors | Нет |
| `scripts/ai/tactical/behaviors/ai_fd_manticore_pierce.nut` | Score точной линии из трёх поражаемых позиций | Нет |

Собственные классы наследуют `actor`, `skill`, `behavior`/`ai_attack_split`, а не ванильные классы линдвурма: иначе пришлось бы удалять его кислотную кровь, gorge/tail skills, лут и AI. Ванильные `lindwurm*`, `charge`, `swing`, `actor`, `skill_container` и navigator глобально не изменяются.

## 11. Риски совместимости и ограничения

1. **Нельзя копировать ванильный spawn без проверки.** При занятых шести соседях линдвурм остаётся один; pair helper и `PairingFailed` обязательны.
2. **Нельзя оставлять ванильный `ai_move_tail`.** Он оптимизирует атаку и текущий тайл, а не заднюю геометрию; кроме того, `moveEntityToFront` пропускает уже завершивший ход хвост.
3. **Нельзя проверять только конечную цель пути.** Фактический `movementCosts.End` может быть ближе; контроль находится в `onMovementStep`.
4. **Нельзя использовать только `getDirectionTo` без сверки ID цели.** На расстоянии 2 направление само по себе не доказывает прямую; требуется пошаговый проход до `target.ID`.
5. **Нельзя продолжать пробив через непроверенный тайл.** Отсутствие следующего тайла, твёрдый объект и высота обрывают линию до барьера; цикл AI и исполнения использует один результат.
6. **Нельзя вызывать второй удар из отдельного навыка после прыжка.** Это создало бы лишний расход/проверки и риск двойной атаки. Один `attackEntity` pounce получает собственные усиленные свойства.
7. **Нельзя возвращать XP головы хвостом.** Это повторно начисляет XP и kill-credit. Два corpse не требуют двух наград.
8. **Нельзя переносить `lindwurm_racial`, `body_immune_to_acid`, лут и флаг `lindwurm`.** У мантикоры собственный флаг `fd_manticore`, а кислотная кровь ТЗ не задана.
9. **Follow асинхронен.** В deployment `Navigator.teleport` запрещён гайдом (`../../docs/locations/tactical_location_guide.md:105-123`), поэтому начальная пара ставится синхронным `Tactical.spawnEntity`. В боевом ходе teleport разрешён ванильным `move_tail`, но serial/pending/delay и игровые тесты обязательны.
10. **Reforged Lite не даёт готового movement behavior для этой пары.** Его кастомный `ai_rf_bodyguard` лишь подтверждает паттерн собственного behavior и `navigator.travel` (`../../mod_reforged_lite/scripts/ai/tactical/behaviors/ai_rf_bodyguard.nut:onExecute:140-204`); переносить его не требуется.

## 12. Тестовая матрица для 23A–23B

### Карта 1 — свободное поле и базовая пара

1. Спавн на свободных тайлах: два актёра, два занятых тайла, общие HP/броня/свойства, хвост сзади, одна world troop.
2. Одиночный шаг: хвост занимает прежний тайл головы. Длинный путь: хвост на точном rear; повороты пути не оставляют его впереди.
3. Движение после хода хвоста: follow выполняется без второго хода и атаки хвоста.
4. Попадание по голове и по хвосту уменьшает один HP pool; injury layer обеих частей переключается на 50% и ниже.
5. Повторный запуск боя: новая пара без старых ссылок, pending и `IsSpent`.

### Карта 2 — стена, узкий проход и занятые задние тайлы

1. Идеальный rear занят актёром: выбирается rear−1 или rear+1; если заняты и они — rear±2, не передний тайл.
2. Все задние и боковые тайлы заняты/непроходимы: `onMovementStep == false`, ОД за отклонённый шаг не списаны, голова и хвост остаются в прежней допустимой паре, navigator не зависает.
3. Длинный путь упирается в однотайловый проход: мантикора останавливается до него, а не проходит головой без хвоста.
4. Начальный спавн без пары: helper возвращает `null` и пробует другое место; прямой спавн не оставляет живой головы без хвоста.
5. Разница высот 2 на кандидате хвоста: кандидат отклонён, телепорта на него нет.

### Карта 3 — обычная атака и пробив по прямой

1. Все шесть направлений: цель на 1 доступна; прямая цель на 2 доступна; непрямой тайл кольца 2 отклонён.
2. Между хвостом и целью на 2 actor/стена: атака запрещена. Высота вне предела запрещена отдельно.
3. Цель на 1 + две цели сзади: поражаются позиции 1, 2, 3; цель на 2 + две сзади — 2, 3, 4, никакие соседние линии.
4. Промах по первой цели: вторая и третья всё равно атакуются. Смерть первой: продолжение сохраняется. Пустой промежуточный тайл продолжения не обрывает следующий.
5. Стена/край/высота за целью: продолжение обрывается до препятствия, дальние тайлы не поражаются.
6. Союзник за целью получает friendly fire и отрицательный AI score; собственные голова/хвост не получают урон.
7. Подсветка, выбранная AI цель и фактические `attackEntity` совпадают тайл в тайл; AI не повторяет первый тайл продолжения дважды.

### Карта 4 — cleave и прыжок

1. Cleave для каждого `dir`: поражены ровно `dir`, `dir−1`, `dir−2`; другие три соседа и вторая часть мантикоры не затронуты.
2. Прыжок на 1 и 5 разрешён, на 6 запрещён; стена, недопустимая высота, отсутствие врага у посадки и отсутствие места для хвоста запрещают действие до teleport.
3. Успешная посадка: ровно один `attackEntity`, усиленный урон применён один раз, `stunned_effect` отсутствует и у цели, и у соседей; хвост появляется на выбранном rear.
4. Несколько врагов у посадки: только один получает атаку; cleave дополнительно не запускается.
5. AOO/repel: после отражения нет усиленной атаки и оглушения; пара возвращается в допустимую конфигурацию, `IsSpent` не позволяет второй прыжок в том же ходу.
6. Смерть головы при посадке/riposte: хвост умирает по общей схеме, отложенная атака и follow не выполняются.

### Карта 5 — смерть каждой части, лут и зона контроля

1. Смерть головы: один corpse головы и один corpse хвоста с общим flip, один лут, одно удаление world troop, один XP/kill-credit.
2. Смерть хвоста тем же уроном: идентичный результат, без рекурсии, осиротевших спрайтов, навыков и повторной награды.
3. После смерти: нет активных AOO, зон контроля, follow и AI callbacks; повторный запуск не сохраняет `IsSpent`.
4. Враг рядом только с головой: максимум один bite AOO; только с хвостом — один обычный tail AOO; рядом с обеими — по одному от каждой части.
5. Cleave/pierce/pounce никогда не выбираются `getAttackOfOpportunity`; после любого движения старая зона исчезает, новая существует в одном экземпляре.
6. Цвет/saturation обеих частей совпадают, `_damaged` включается у обеих после урона по любой, corpse визуально образует цельное существо.

### Дополнительная матрица совместимости

- Повторить карты 1–5 с Reforged Lite и без него: собственные ID behavior не изменяют глобальные реестры, ванильный линдвурм сохраняет прежнее движение и атаки.
- Отдельно проверить стороннее involuntary movement, если такой мод присутствует: отсутствие разрыва и повторного follow; основной мод глобальных хуков ради этого не добавляет.

## 13. Готовность фаз реализации

- **23A:** подтверждены связь, `ParentID`, размещение, входящий урон по хвосту, смерть, ZOC, navigator и порядок callbacks. Выбраны pair-aware spawn, `onMovementStep` и head-driven follow.
- **23B:** подтверждены `attackEntity`, `onAnySkillUsed`, target verification, highlighter, `Navigator.teleport`, AOO/repel и поведения Swing/Split/Default/Engage/Charge. Выбраны точные алгоритмы всех четырёх атак и ИИ.
- **25/45:** в спавн-лист входит только голова; фактическое размещение использует pair-aware helper. Хвост не расходует отдельный troop cost и не даёт отдельную награду.

Новых `\\TODO [ASSET]`, `\\TODO [BALANCE]` и `\\TODO [RECON]` фаза 00B не добавила. Существующий `\\TODO [BALANCE]` ТЗ §10.2 для урона, ОД/усталости, XP и параметров тела/хвоста остаётся в фазе 23B/61.
