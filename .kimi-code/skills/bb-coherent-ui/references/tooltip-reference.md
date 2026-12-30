# Справочник тултипов Battle Brothers (проверено по `data_014`)

Все значения ниже взяты из `Z:\GameMods\Battle Brothers\mods\!project\data_014` — не выдумывать и
не переписывать по аналогии. Полные термины RU — в `docs/texts/glossary_ru.md`.

## 1. `contentType` → CSS-классы тултипа и точный вызов в SQ

Источник CSS-классов: `ui/screens/tooltip/modules/tooltip_module.js`, `TooltipModule.prototype.buildFromData`,
`switch(_contentType)` (строки 1106–1148). Перед выбором классов ваниль сбрасывает старые size-классы
на `mContainer` (строка 843).

Источник запроса: `TooltipModule.prototype.notifyBackendQueryTooltipData` (`tooltip_module.js:2173-2270`),
`switch(_data.contentType)` внутри него (строки 2185–2268). Именно этот метод вызывается из
`TooltipModule.showTooltip` (строка 420).

Предварительные выходы `notifyBackendQueryTooltipData`:
- `this.mSQHandle === null` → молчаливый `return` (экран тултипа не подключён — тултип не строится);
- `_data === null` → `console.error(...)` и `return`;
- если `_data` — `undefined`, проверка `=== null` пропускает его, и `'contentType' in _data` падает с `TypeError`.
  В `showTooltip` коллбек тултипа также проверяет `tooltipData === undefined || tooltipData === null` и пишет
  `ERROR: Failed to query Tooltip data. Reason: Data is not valid.` — так проявляется `null` из SQ-обработчика
  (например, неизвестный `itemOwner`).

| `contentType` | Классы на `mContainer` из `buildFromData` | Точный вызов в `notifyBackendQueryTooltipData` | Условие входа в ветку |
|---|---|---|---|
| `'tile'` | `is-full-width is-tile-content` | `SQ.call(h, 'onQueryTileTooltipData', null, _callback)` | безусловно |
| `'tile-entity'` | `is-entity-content` (без `is-full-width`!) | `SQ.call(h, 'onQueryEntityTooltipData', [_data.entityId, true], _callback)` | `'entityId' in _data` |
| `'entity'` | `is-entity-content` | `SQ.call(h, 'onQueryEntityTooltipData', [_data.entityId, false], _callback)` | `'entityId' in _data` |
| `'roster-entity'` | `is-full-width is-entity-content` | `SQ.call(h, 'onQueryRosterEntityTooltipData', _data.entityId, _callback)` (скаляр!) | `'entityId' in _data` |
| `'skill'` | `is-full-width is-skill-content` | `SQ.call(h, 'onQuerySkillTooltipData', [_data.entityId, _data.skillId], _callback)` (в массиве сначала `entityId`, потом `skillId`!) | `'entityId' in _data && 'skillId' in _data` |
| `'status-effect'` | `is-full-width is-status-effect-content` | `SQ.call(h, 'onQueryStatusEffectTooltipData', [_data.entityId, _data.statusEffectId], _callback)` | `'entityId' in _data && 'statusEffectId' in _data` (без `entityId` запрос не идёт!) |
| `'settlement-status-effect'` | `is-full-width is-status-effect-content` | `SQ.call(h, 'onQuerySettlementStatusEffectTooltipData', [_data.statusEffectId], _callback)` | `'statusEffectId' in _data` |
| `'ui-element'` | `is-full-width is-ui-element-content` | `SQ.call(h, 'onQueryUIElementTooltipData', [('entityId' in _data ? _data.entityId : null), _data.elementId, ('elementOwner' in _data ? _data.elementOwner : null)], _callback)` | `'elementId' in _data`. На SQ `tooltip.nut:247-251` раздаёт их слушателю как `Listener(_data[0], _data[1], _data[2])` → `general_queryUIElementTooltipData(_entityId, _elementId, _elementOwner)` |
| `'ui-item'` | `is-full-width is-ui-item-content` | `SQ.call(h, 'onQueryUIItemTooltipData', [_data.entityId === undefined ? null : _data.entityId, _data.itemId, _data.itemOwner], _callback)` | `'itemId' in _data && 'itemOwner' in _data` (проверяется `undefined`, а не `null`) |
| `'ui-perk'` | **нет case в `switch(_contentType)` строк 1106–1148** — size-класс этим свитчем не добавляется | `SQ.call(h, 'onQueryUIPerkTooltipData', [_data.entityId, _data.perkId], _callback)` → `general_queryUIPerkTooltipData` | `'entityId' in _data && 'perkId' in _data` (без `entityId` тултип перка не запросится!) |
| `'company-perk'` | `is-full-width is-ui-element-content` | **НЕТ ветки в `notifyBackendQueryTooltipData`** — вызов `bindTooltip({contentType: 'company-perk', ...})` не идёт в SQ и `_callback` не вызывается. Класс используется при прямом вызове `buildFromData(..., 'company-perk')` из JS-модулей | — |
| `'follower'` | `is-full-width is-ui-element-content` | `SQ.call(h, 'onQueryFollowerTooltipData', _data.followerId, _callback)` (скаляр!) | `'followerId' in _data` |
| `'verbatim'` | `is-full-width is-ui-element-content` | **Без вызова SQ**: вызывается локально `_callback(_data.tooltip)` — быстрый способ показать готовый массив строк без своего `elementId` в SQ | нет отдельного `if` (должно быть поле `_data.tooltip`) |

Важно по `ui-perk`: он идёт мимо `skill.getTooltip()` класса навыка — на экране персонажа тултип перка берётся
из perk-def (`perk.Tooltip`) через `general_queryUIPerfTooltipData`.

## 2. Типы строк (`data.type`) массива тултипа

Источник: `tooltip_module.js`, `buildFromData`, `switch(data.type)` (строки 929–1070):

| `type` | Куда вставляется / что делает ваниль |
|---|---|
| `'title'` | Заголовок в `headerContainer` (`addHeaderTitleDiv`); взводит `hasHeader` |
| `'description'` | Подзаголовок/описание под шапкой в `headerContainer` (`addHeaderDescriptionDiv`); взводит `hasHeader` |
| `'header'` | Выделенный текст контента (`addHeaderContentTextDiv` в `rightContentContainer`); взводит `hasContent` |
| `'headerText'` | Текст шапки (`addHeaderTextDiv`); взводит `hasHeaderText` |
| `'image'` | Атмосферная картинка в `leftContentContainer` (`addAtmosphericImageDiv`); взводит `hasContent` |
| `'text'` | Основная строка текста (`addContentTextDiv` в `rightContentContainer`); взводит `hasContent` |
| `'progressbar'` | Полоса прогресса в контенте; взводит `hasContent` |
| `'icons'` | Иконки футера (`addFooterIconDiv` в `footerContainer`); взводит `hasFooter` |
| `'hint'` | Строка-подсказка внизу (`addHintDiv`); взводит `hasHint`. При `shouldBeUpdated == true` ваниль удаляет старый `hintContainer`, создаёт новый `$('<div class="hint-container"></div>')` и дописывает через `this.mContainer.append(hintContainer)` |

Каждая строка также несёт `id` (целочисленный ID записи ванильного стиля) и при необходимости `icon`
(путь иконки, например `"ui/tooltips/warning.png"`). Эталонный порядок описания умения: id 1 title /
id 2 description / id 3 стоимость / id 4–5 урон / id 8 дальность / id 10+ особые записи.

Если ни одна запись не выставила `hasHeader`/`hasHeaderText`, `hasContent`, `hasFooter` или `hasHint`,
соответствующий контейнер получает класс `display-none` (`tooltip_module.js:1076-1100`) — не ждать пустой
шапки или пустого блока подсказки.

## 3. Ключи `TooltipIdentifier.CharacterStats` (`ui/screens/tooltip/tooltip_identifier.js:50-70`)

```
ActionPoints      -> 'character-stats.ActionPoints'        Hitpoints        -> 'character-stats.Hitpoints'
Morale            -> 'character-stats.Morale'              Fatigue          -> 'character-stats.Fatigue'
MaximumFatigue    -> 'character-stats.MaximumFatigue'      ArmorHead        -> 'character-stats.ArmorHead'
ArmorBody         -> 'character-stats.ArmorBody'           MeleeSkill       -> 'character-stats.MeleeSkill'
RangeSkill        -> 'character-stats.RangeSkill'          MeleeDefense     -> 'character-stats.MeleeDefense'
RangeDefense      -> 'character-stats.RangeDefense'        SightDistance    -> 'character-stats.SightDistance'
RegularDamage     -> 'character-stats.RegularDamage'       CrushingDamage   -> 'character-stats.CrushingDamage'
ChanceToHitHead   -> 'character-stats.ChanceToHitHead'     Initiative       -> 'character-stats.Initiative'
Bravery           -> 'character-stats.Bravery'             Talent           -> 'character-stats.Talent'
Undefined         -> 'character-stats.Undefined'
```
ВНИМАНИЕ: решимость = `Bravery`, дальний бой = `RangeSkill`/`RangeDefense` без «d». А в `data_helper.nut`
SQ кладёт в данные персонажа поля `rangeSkill`, `rangeSkillMax`, `rangeSkillTalent` (camelCase, тоже без «d»).

## 4. Значения `itemOwner` и что понимает `switch(_itemOwner)` в SQ

JS-константы:
- `TooltipIdentifier.ItemOwner` (`tooltip_identifier.js:355`): `{ Entity: 'entity', Ground: 'ground', Stash: 'stash' }`.
- `CharacterScreenIdentifier.ItemOwner` (`ui/screens/character/character_screen_identifiers.js:68`):
  `{ Stash: 'character-screen-inventory-list-module.stash', Ground: 'character-screen-inventory-list-module.ground', Paperdoll: 'character-screen-inventory-list-module.paperdoll', Backpack: 'character-screen-inventory-list-module.backpack' }`.

Ванильные `case` в `switch(_itemOwner)` (`scripts/ui/screens/tooltip/tooltip_events.nut`):
- `tactical_queryUIItemTooltipData` (строки 298–370): `"entity"`, `"ground"`,
  `"character-screen-inventory-list-module.ground"`, `"stash"`, `"character-screen-inventory-list-module.stash"`,
  `"tactical-combat-result-screen.stash"`, `"tactical-combat-result-screen.found-loot"`.
- `strategic_queryUIItemTooltipData` (`switch` около строки 820): `"entity"`, `"ground"`,
  `"character-screen-inventory-list-module.ground"`, `"stash"`, `"character-screen-inventory-list-module.stash"`,
  `"craft"`, `"blueprint"`, `"world-town-screen-shop-dialog-module.stash"`, `"world-town-screen-shop-dialog-module.shop"`.

Ловушка: `CharacterScreenIdentifier.ItemOwner.Paperdoll` и `.Backpack` НЕ входят в перечисленные выше
`case` ванильного `switch` — стандартный запрос с таким `itemOwner` вернёт `null` и тултип не откроется.
Кастомный `itemOwner` обрабатывать собственным хуком на SQ с ранним возвратом до `__original` (образец
`tactical_stats_tooltips.nut:12` в Reforged Lite), значение в `itemOwner` делать уникальным и ASCII.
`mod_item_comparison` поэтому проверял сразу оба набора констант и приводил запрос к рабочему виду.
