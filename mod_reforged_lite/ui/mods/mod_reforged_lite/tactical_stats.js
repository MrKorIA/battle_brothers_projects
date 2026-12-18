(function () {
	'use strict';

	var tooltipPrefix = 'reforged-lite.tactical-stats.';
	var config = {
		AbsoluteLoss: 10,
		PercentagePointLoss: 20,
		MaxVisibleAlerts: 3
	};
	var definitions = [
		{ Key: 'MeleeSkill', Label: 'Ближний бой', Icon: 'ui/icons/melee_skill.png', Group: 'primary', Kind: 'number', Alert: true },
		{ Key: 'RangedSkill', Label: 'Дальний бой', Icon: 'ui/icons/ranged_skill.png', Group: 'primary', Kind: 'number', Alert: true },
		{ Key: 'MeleeDefense', Label: 'Защита в ближнем бою', Icon: 'ui/icons/melee_defense.png', Group: 'primary', Kind: 'number', Alert: true },
		{ Key: 'RangedDefense', Label: 'Защита в дальнем бою', Icon: 'ui/icons/ranged_defense.png', Group: 'primary', Kind: 'number', Alert: true },
		{ Key: 'Damage', Label: 'Урон', Icon: 'ui/icons/regular_damage.png', Group: 'primary', Kind: 'damage', Alert: true, Source: 'Attack', Min: 'DamageMin', Max: 'DamageMax' },
		{ Key: 'ArmorDamage', Label: 'Урон по броне', Icon: 'ui/icons/armor_damage.png', Group: 'other', Kind: 'damage', Alert: true, Source: 'Attack', Min: 'ArmorDamageMin', Max: 'ArmorDamageMax' },
		{ Key: 'HitpointReduction', Label: 'Вычит урона по ОЗ', Icon: 'ui/icons/direct_damage.png', Group: 'other', Kind: 'percent', Alert: true, Source: 'Reductions', Field: 'Hitpoints' },
		{ Key: 'ArmorReduction', Label: 'Вычит урона по броне', Icon: 'ui/icons/armor_damage.png', Group: 'other', Kind: 'percent', Alert: true, Source: 'Reductions', Field: 'Armor' }
	];

	function isNumber(_value) {
		return typeof _value === 'number' && isFinite(_value);
	}

	function readValue(_data, _definition, _baseline) {
		var source = _baseline ? _data.Baseline : _data;
		if (source === null || typeof source !== 'object') return null;
		if (_definition.Source) source = source[_definition.Source];
		if (source === null || typeof source !== 'object') return null;
		if (_definition.Kind === 'damage') {
			var min = source[_definition.Min];
			var max = source[_definition.Max];
			return isNumber(min) && isNumber(max) ? { min: min, max: max } : null;
		}
		var value = _definition.Field ? source[_definition.Field] : source[_definition.Key];
		return isNumber(value) ? value : null;
	}

	function makeChange(_definition, _data, _order) {
		var current = readValue(_data, _definition, false);
		var baseline = readValue(_data, _definition, true);
		var result = {
			Definition: _definition,
			Order: _order,
			Current: current,
			Baseline: baseline,
			Delta: null,
			Changed: false,
			Alert: false,
			Severity: 0
		};
		if (current === null || baseline === null) return result;

		var loss = 0;
		var lossPct = 0;
		if (_definition.Kind === 'damage') {
			var currentAverage = (current.min + current.max) / 2;
			var baselineAverage = (baseline.min + baseline.max) / 2;
			result.Delta = {
				min: current.min - baseline.min,
				max: current.max - baseline.max,
				average: currentAverage - baselineAverage
			};
			result.Changed = result.Delta.min !== 0 || result.Delta.max !== 0;
			loss = baselineAverage - currentAverage;
			lossPct = baselineAverage > 0 ? loss / baselineAverage : 0;
			result.Alert = _definition.Alert && loss >= config.AbsoluteLoss;
			result.Severity = baselineAverage > 0 ? lossPct : loss;
		} else {
			result.Delta = current - baseline;
			result.Changed = result.Delta !== 0;
			loss = baseline - current;
			lossPct = baseline > 0 ? loss / baseline : 0;
			result.Alert = _definition.Alert && loss >= (_definition.Kind === 'percent' ? config.PercentagePointLoss : config.AbsoluteLoss);
			result.Severity = baseline > 0 ? lossPct : loss;
		}
		return result;
	}

	function collectChanges(_data) {
		var result = [];
		if (_data === null || typeof _data !== 'object') return result;
		for (var i = 0; i < definitions.length; ++i) result.push(makeChange(definitions[i], _data, i));
		return result;
	}

	function selectAlerts(_changes) {
		var result = [];
		for (var i = 0; i < _changes.length; ++i) {
			if (_changes[i].Alert) result.push(_changes[i]);
		}
		result.sort(function (_a, _b) {
			return _a.Severity === _b.Severity ? _a.Order - _b.Order : _b.Severity - _a.Severity;
		});
		return result;
	}

	function packAlerts(_alerts) {
		var result = _alerts.slice(0, config.MaxVisibleAlerts);
		if (_alerts.length > config.MaxVisibleAlerts) {
			result[config.MaxVisibleAlerts - 1] = { Overflow: _alerts.length - config.MaxVisibleAlerts + 1 };
		}
		return result;
	}

	function formatNumber(_value) {
		if (!isNumber(_value)) return '—';
		return String(Math.round(_value)).replace('-', '−');
	}

	function formatSigned(_value, _suffix) {
		if (!isNumber(_value) || _value === 0) return '—';
		return (_value > 0 ? '+' : '−') + formatNumber(Math.abs(_value)) + (_suffix || '');
	}

	function formatValue(_change, _value) {
		if (_value === null) return '—';
		if (_change.Definition.Kind === 'damage') return formatNumber(_value.min) + ' - ' + formatNumber(_value.max);
		return formatNumber(_value) + (_change.Definition.Kind === 'percent' ? '%' : '');
	}

	function formatDelta(_change) {
		if (!_change.Changed || _change.Delta === null) return '—';
		if (_change.Definition.Kind === 'damage') return formatSigned(_change.Delta.average);
		return formatSigned(_change.Delta, _change.Definition.Kind === 'percent' ? '%' : '');
	}

	function formatStripDelta(_change) {
		if (_change.Definition.Kind === 'damage') return formatSigned(_change.Delta.average);
		return formatSigned(_change.Delta, _change.Definition.Kind === 'percent' ? '%' : '');
	}

	function deltaClass(_change) {
		if (!_change.Changed || _change.Delta === null) return '';
		var value = _change.Definition.Kind === 'damage' ? _change.Delta.average : _change.Delta;
		return value < 0 ? 'is-negative' : 'is-positive';
	}

	if (typeof ReforgedLite !== 'undefined') {
		ReforgedLite.TacticalPanel = {
			Config: config,
			collectChanges: collectChanges,
			selectAlerts: selectAlerts,
			packAlerts: packAlerts,
			formatValue: formatValue,
			formatDelta: formatDelta,
			formatStripDelta: formatStripDelta
		};
	}

	if (typeof TacticalScreenTurnSequenceBarModule === 'undefined') return;

	var proto = TacticalScreenTurnSequenceBarModule.prototype;

	function report(_where, _error) {
		if (typeof console !== 'undefined' && console.error) console.error('Reforged Lite tactical UI: ' + _where + ': ' + _error);
	}

	function setText(_node, _text) {
		if (_node.text() !== _text) _node.text(_text);
	}

	function setImage(_node, _path) {
		var source = Path.GFX + _path;
		if (_node.attr('src') !== source) _node.attr('src', source);
	}

	function show(_node, _visible) {
		if (_node) _node.toggleClass('display-none', !_visible);
	}

	function createStatRow(_parent, _definition) {
		var row = $('<div class="rfl-combat-stat-row"/>').addClass('rfl-kind-' + _definition.Kind);
		var icon = $('<img class="rfl-row-icon"/>').attr('src', Path.GFX + _definition.Icon);
		row.append(icon);
		var label = $('<div class="rfl-row-label text-font-small"/>').text(_definition.Label);
		row.append(label);
		var baseline = $('<div class="rfl-row-cell rfl-row-baseline text-font-small"/>');
		var current = $('<div class="rfl-row-cell rfl-row-current text-font-small font-bold"/>');
		var delta = $('<div class="rfl-row-cell rfl-row-delta text-font-small font-bold"/>');
		row.append(baseline).append(current).append(delta);
		_parent.append(row);
		return { Definition: _definition, Row: row, Icon: icon, Label: label, Baseline: baseline, Current: current, Delta: delta };
	}

	function buildDrawer(_module, _parent) {
		var drawer = $('<div class="rfl-combat-stats-drawer display-none"/>');
		var header = $('<div class="rfl-drawer-header"/>');
		header.append($('<div class="rfl-drawer-title title-font-normal font-bold font-color-brother-name"/>').text('Боевые параметры'));
		var close = $('<div class="rfl-drawer-close text-font-small font-color-brother-name">скрыть</div>');
		header.append(close);
		drawer.append(header);
		close.click(function (_event) {
			_event.stopPropagation();
			setExpanded(_module, false, true);
		});

		var headings = $('<div class="rfl-stats-headings text-font-very-small"/>');
		headings.append($('<div class="rfl-heading-spacer"/>'));
		headings.append($('<div class="rfl-row-cell"/>').text('база'));
		headings.append($('<div class="rfl-row-cell"/>').text('сейчас'));
		headings.append($('<div class="rfl-row-cell"/>').text('изм.'));
		drawer.append(headings);

		var primary = $('<div class="rfl-primary-stats"/>');
		var other = $('<div class="rfl-other-stats"/>');
		var otherTitle = $('<div class="rfl-other-title text-font-small font-color-brother-name"/>').text('Прочие модификаторы');
		other.append(otherTitle);
		var rows = { primary: [], other: [], all: [] };
		for (var i = 0; i < definitions.length; ++i) {
			var definition = definitions[i];
			var row = createStatRow(definition.Group === 'primary' ? primary : other, definition);
			rows[definition.Group].push(row);
			rows.all.push(row);
		}
		drawer.append(primary);
		drawer.append(other);
		var footer = $('<div class="rfl-drawer-footer text-font-very-small"/>');
		drawer.append(footer);
		_parent.append(drawer);
		drawer.on('mousedown click', function (_event) { _event.stopPropagation(); });
		return { Root: drawer, Rows: rows, Close: close, Footer: footer };
	}

	function buildStrip(_module) {
		var strip = $('<div class="rfl-debuff-strip display-none"/>');
		var chips = $('<div class="rfl-debuff-chips"/>');
		strip.append(chips);
		var cells = [];
		for (var i = 0; i < config.MaxVisibleAlerts; ++i) {
			var chip = $('<div class="rfl-debuff-chip"/>');
			var icon = $('<img class="rfl-debuff-icon"/>');
			var value = $('<span class="rfl-debuff-value text-font-normal font-bold"/>');
			var delta = $('<span class="rfl-debuff-delta text-font-normal font-bold"/>');
			chip.append(icon).append(value).append(delta);
			chips.append(chip);
			cells.push({ Root: chip, Icon: icon, Value: value, Delta: delta });
		}
		var open = $('<div class="rfl-strip-open text-font-small font-color-brother-name"/>').text('Все параметры');
		open.append($('<img/>').attr('src', Path.GFX + Asset.BUTTON_OPEN_EVENTLOG));
		strip.append(open);
		_module.mStatusEffectsContainer.before(strip);
		strip.click(function (_event) {
			_event.stopPropagation();
			setExpanded(_module, true, true);
		});
		strip.on('mousedown', function (_event) { _event.stopPropagation(); });
		return { Root: strip, Cells: cells, Open: open };
	}

	function renderLayers(_module) {
		if (!_module.mRFLDrawer) return;
		var visible = _module.mRFLPanelVisible === true && _module.mRFLHasStats === true && _module.mRFLEnemy !== true;
		show(_module.mRFLDrawer.Root, visible && _module.mRFLExpanded === true);
		show(_module.mRFLStrip.Root, visible && _module.mRFLAlertStats.length > 0);
	}

	function positionDrawer(_module) {
		if (!_module.mRFLDrawer || _module.mRFLExpanded !== true || !_module.mRFLHasStats) return;
		_module.mContainer.removeClass('rfl-drawer-above');
		var offset = _module.mStatsContainer.offset();
		if (!offset) return;
		var bagWidth = _module.mRFLBagItemsContainer && !_module.mRFLBagItemsContainer.hasClass('display-none') ? _module.mRFLBagItemsContainer.outerWidth(true) + 4 : 0;
		var needed = _module.mRFLDrawer.Root.outerWidth(true) + bagWidth + 8;
		_module.mContainer.toggleClass('rfl-drawer-above', offset.left < needed);
	}

	function setExpanded(_module, _expanded, _notify) {
		_module.mRFLExpanded = _expanded === true;
		_module.mContainer.toggleClass('rfl-drawer-open', _module.mRFLExpanded);
		if (_module.mCombatStatsButton) {
			_module.mCombatStatsButton.toggleClass('is-active', _module.mRFLExpanded);
			setImage(_module.mRFLToggleChevron, _module.mRFLExpanded ? Asset.BUTTON_CLOSE_EVENTLOG : Asset.BUTTON_OPEN_EVENTLOG);
		}
		renderLayers(_module);
		if (_module.mRFLExpanded) positionDrawer(_module);
		if (_notify && _module.mSQHandle !== null) SQ.call(_module.mSQHandle, 'RFL_onCombatStatsToggled', _module.mRFLExpanded);
	}

	function renderRow(_row, _change) {
		setText(_row.Baseline, formatValue(_change, _change.Baseline));
		setText(_row.Current, formatValue(_change, _change.Current));
		setText(_row.Delta, formatDelta(_change));
		_row.Delta.removeClass('is-negative is-positive').addClass(deltaClass(_change));
	}

	function renderDrawer(_module, _data) {
		var changes = _module.mRFLChangedStats;
		for (var i = 0; i < _module.mRFLDrawer.Rows.all.length; ++i) renderRow(_module.mRFLDrawer.Rows.all[i], changes[i]);
		var footer = 'Наведение: подробности и источники, если доступны';
		if (_data.Baseline === null || typeof _data.Baseline !== 'object') footer = 'Чистая база недоступна: дельты скрыты во избежание ложных дебаффов';
		else if (_data.Baseline.Source === 'snapshot') footer = 'База: последний чистый снимок для этой экипировки и атаки';
		setText(_module.mRFLDrawer.Footer, footer);
	}

	function renderStrip(_module) {
		var alerts = _module.mRFLAlertStats;
		var packed = packAlerts(alerts);
		for (var i = 0; i < _module.mRFLStrip.Cells.length; ++i) {
			var cell = _module.mRFLStrip.Cells[i];
			var change = i < packed.length ? packed[i] : null;
			var overflow = change !== null && typeof change.Overflow === 'number';
			show(cell.Root, change !== null);
			cell.Root.toggleClass('is-overflow', overflow);
			if (change !== null && !overflow) cell.Root.removeClass('rfl-kind-damage').addClass(change.Definition.Kind === 'damage' ? 'rfl-kind-damage' : '');
			if (change === null) continue;
			if (overflow) {
				show(cell.Icon, false);
				setText(cell.Value, '+' + change.Overflow);
				setText(cell.Delta, '');
				continue;
			}
			show(cell.Icon, true);
			setImage(cell.Icon, change.Definition.Icon);
			setText(cell.Value, formatValue(change, change.Current));
			setText(cell.Delta, formatStripDelta(change));
		}
		setText(_module.mRFLBadge, alerts.length > 0 ? String(alerts.length) : '');
		show(_module.mRFLBadge, alerts.length > 0);
	}

	function renderStats(_module, _entityId, _data, _isEnemy) {
		if (_module.mRFLStatsEntityID !== _entityId) _module.mRFLChangedStats = [];
		_module.mRFLStatsEntityID = _entityId;
		_module.mRFLEnemy = _isEnemy === true;
		_module.mRFLHasStats = _data !== null && typeof _data === 'object' && _isEnemy !== true;
		_module.mRFLChangedStats = _module.mRFLHasStats ? collectChanges(_data) : [];
		_module.mRFLAlertStats = selectAlerts(_module.mRFLChangedStats);
		if (_module.mRFLHasStats) renderDrawer(_module, _data);
		renderStrip(_module);
		renderLayers(_module);
		if (_module.mRFLExpanded) positionDrawer(_module);
	}

	function unbindBagItems(_module) {
		if (!_module.mRFLBagItemsContainer) return;
		_module.mRFLBagItemsContainer.find('.rfl-bag-item').each(function () {
			$(this).trigger('hide-tooltip').unbindTooltip();
		});
	}

	function keyLabel(_idx) {
		try {
			return MSU.Key.capitalizeKeyString(MSU.getSettingValue(ReforgedLite.ID, 'Tactical_SwapBagItem' + _idx));
		} catch (error) {
			return 'F' + (_idx + 1);
		}
	}

	function bagSignature(_items) {
		var keys = [];
		for (var i = 0; i < 4; ++i) keys.push(keyLabel(i));
		return JSON.stringify(_items) + JSON.stringify(keys);
	}

	function addBagItem(_module, _entityId, _item) {
		var layout = $('<div class="rfl-bag-item"/>');
		_module.mRFLBagItemsContainer.append(layout);
		if (_item === null) {
			layout.addClass('opacity-none');
			return;
		}

		layout.bindTooltip({ contentType: 'ui-item', entityId: _entityId, itemId: _item.instanceId, itemOwner: 'ReforgedLiteBag' });
		layout.append($('<div class="selected-outline"/>'));
		var container = $('<div class="bag-item"/>');
		layout.append(container);
		container.data('rfl-bag-item', { entityId: _entityId, idx: _item.idx });
		var imageLayer = $('<div class="image-layer"/>');
		container.append(imageLayer);
		$('<img/>').attr('src', Path.GFX + _item.imagePath).appendTo(imageLayer);

		if (_item.isUsable && _item.isAffordable) {
			container.click(function () {
				var data = $(this).data('rfl-bag-item');
				SQ.call(_module.mSQHandle, 'RFL_onSwapToItem', data, null);
			});
			layout.mouseenter(function () { $(this).addClass('is-selected'); });
			layout.mouseleave(function () { $(this).removeClass('is-selected'); });
		} else {
			layout.attr('disabled', 'disabled');
		}

		if (_item.idx >= 0 && _item.idx < 4) {
			var textLayer = $('<div class="text-layer"/>');
			container.append(textLayer);
			$('<div class="numeration-label text-font-very-small font-bold font-color-numeration-label"/>').html(keyLabel(_item.idx)).appendTo(textLayer);
		}
	}

	function showBagItems(_module, _show) {
		var container = _module.mRFLBagItemsContainer;
		if (!container) return;
		_show = _show && container.children().length > 0;
		if (!_show) {
			unbindBagItems(_module);
			container.empty();
			_module.mRFLBagSignature = null;
		}

		container.velocity('finish', true).css({ opacity: _show ? 1 : 0 });
		container.toggleClass('display-none', !_show).toggleClass('display-block', _show);
		if (_module.mRFLExpanded) positionDrawer(_module);
	}

	function renderBagItems(_module, _entityId, _items, _isEnemy) {
		if (_isEnemy || _items === null || !jQuery.isArray(_items) || _items.length === 0) {
			showBagItems(_module, false);
			return;
		}

		var signature = bagSignature(_items);
		if (_module.mRFLBagSignature === signature) return;
		_module.mRFLBagSignature = signature;
		unbindBagItems(_module);
		_module.mRFLBagItemsContainer.empty();
		for (var i = 0; i < _items.length; ++i) addBagItem(_module, _entityId, _items[i]);
		showBagItems(_module, true);
	}

	var createDIV = proto.createDIV;
	proto.createDIV = function (_parentDiv) {
		var result = createDIV.apply(this, arguments);
		try {
			this.mContainer.addClass('rfl-adaptive-stats');
			this.mRFLExpanded = false;
			this.mRFLPanelVisible = false;
			this.mRFLHasStats = false;
			this.mRFLEnemy = false;
			this.mRFLChangedStats = [];
			this.mRFLAlertStats = [];
			this.mRFLStatsEntityID = null;
			this.mRFLBagSignature = null;
			this.mRFLSelectionGeneration = (this.mRFLSelectionGeneration || 0) + 1;

			var header = this.mStatsContainer.children('.header');
			var toggleLayout = $('<div class="l-combat-stats-button"/>');
			toggleLayout.insertBefore(header.children('.l-inventory-button'));
			var self = this;
			this.mCombatStatsButton = toggleLayout.createImageButton(Path.GFX + Asset.ICON_MELEE_SKILL, function () {
				setExpanded(self, !self.mRFLExpanded, true);
			}, '', 6);
			this.mRFLToggleChevron = $('<img class="rfl-toggle-chevron"/>').attr('src', Path.GFX + Asset.BUTTON_OPEN_EVENTLOG);
			this.mCombatStatsButton.append(this.mRFLToggleChevron);
			this.mRFLBadge = $('<span class="rfl-combat-stats-badge text-font-very-small font-bold display-none"/>');
			this.mCombatStatsButton.append(this.mRFLBadge);

			this.mRFLStrip = buildStrip(this);
			this.mRFLDrawer = buildDrawer(this, this.mStatsContainer.parent());
			this.mRFLBagItemsContainer = $('<div class="rfl-bag-items-container display-none"/>');
			this.mStatsContainer.before(this.mRFLBagItemsContainer);
		} catch (error) {
			report('createDIV', error);
		}
		return result;
	};

	var bindTooltips = proto.bindTooltips;
	proto.bindTooltips = function () {
		var result = bindTooltips.apply(this, arguments);
		if (this.mRFLDrawer) {
			var tooltip = { contentType: 'ui-element', elementId: tooltipPrefix + 'Toggle' };
			this.mCombatStatsButton.bindTooltip(tooltip);
			this.mRFLStrip.Root.bindTooltip(tooltip);
			this.mRFLDrawer.Close.bindTooltip(tooltip);
			$.each(this.mRFLDrawer.Rows.all, function (_key, _value) {
				_value.Row.bindTooltip({ contentType: 'ui-element', elementId: tooltipPrefix + _value.Definition.Key });
			});
		}
		return result;
	};

	var unbindTooltips = proto.unbindTooltips;
	proto.unbindTooltips = function () {
		if (this.mRFLDrawer) {
			this.mCombatStatsButton.unbindTooltip();
			this.mRFLStrip.Root.unbindTooltip();
			this.mRFLDrawer.Close.unbindTooltip();
			$.each(this.mRFLDrawer.Rows.all, function (_key, _value) { _value.Row.unbindTooltip(); });
		}
		return unbindTooltips.apply(this, arguments);
	};

	var notifyBackendEntityEntersFirstSlot = proto.notifyBackendEntityEntersFirstSlot;
	proto.notifyBackendEntityEntersFirstSlot = function (_entityId, _callback) {
		if (typeof _callback !== 'function') return notifyBackendEntityEntersFirstSlot.apply(this, arguments);
		var generation = this.mRFLSelectionGeneration;
		var self = this;
		return notifyBackendEntityEntersFirstSlot.call(this, _entityId, function (_entityData) {
			if (generation !== self.mRFLSelectionGeneration) return;
			_callback(_entityData);
		});
	};

	var destroyDIV = proto.destroyDIV;
	proto.destroyDIV = function () {
		this.mRFLSelectionGeneration = (this.mRFLSelectionGeneration || 0) + 1;
		try {
			unbindBagItems(this);
			if (this.mRFLBagItemsContainer) this.mRFLBagItemsContainer.remove();
			if (this.mRFLDrawer) this.mRFLDrawer.Root.remove();
			if (this.mRFLStrip) this.mRFLStrip.Root.remove();
		} catch (error) {
			report('destroyDIV', error);
		}
		this.mRFLBagItemsContainer = null;
		this.mRFLDrawer = null;
		this.mRFLStrip = null;
		this.mCombatStatsButton = null;
		return destroyDIV.apply(this, arguments);
	};

	var updateStatsPanel = proto.updateStatsPanel;
	proto.updateStatsPanel = function (_data) {
		var result = updateStatsPanel.apply(this, arguments);
		try {
			if (_data !== null && typeof _data === 'object' && 'rflStats' in _data) {
				renderStats(this, _data.id, _data.rflStats, _data.isEnemy === true);
			}
			if (_data !== null && typeof _data === 'object' && 'rflBagItems' in _data) {
				renderBagItems(this, _data.id, _data.rflBagItems, _data.isEnemy === true);
			}
		} catch (error) {
			report('updateStatsPanel', error);
		}
		return result;
	};

	proto.updateDynamicStats = function (_data) {
		try {
			if (_data !== null && typeof _data === 'object' && _data.id === this.mRFLStatsEntityID && 'rflStats' in _data) {
				renderStats(this, _data.id, _data.rflStats, false);
			}
		} catch (error) {
			report('updateDynamicStats', error);
		}
	};

	proto.setCombatStatsExpanded = function (_expanded) {
		try {
			setExpanded(this, _expanded === true, false);
		} catch (error) {
			report('setCombatStatsExpanded', error);
		}
	};

	var showStatsPanel = proto.showStatsPanel;
	proto.showStatsPanel = function (_show, _instant) {
		this.mRFLPanelVisible = _show === true;
		var result = showStatsPanel.apply(this, arguments);
		try {
			showBagItems(this, _show);
			renderLayers(this);
		} catch (error) {
			report('showStatsPanel', error);
		}
		return result;
	};

	var removeEntity = proto.removeEntity;
	proto.removeEntity = function (_entityId) {
		this.mRFLSelectionGeneration = (this.mRFLSelectionGeneration || 0) + 1;
		try {
			var entity = this.mRFLDrawer ? this.findEntityDIV(_entityId) : null;
			if (entity && entity.index === 0) {
				this.mRFLHasStats = false;
				renderLayers(this);
			}
		} catch (error) {
			report('removeEntity', error);
		}
		return removeEntity.apply(this, arguments);
	};

	var clear = proto.clear;
	proto.clear = function () {
		this.mRFLSelectionGeneration = (this.mRFLSelectionGeneration || 0) + 1;
		this.mRFLStatsEntityID = null;
		this.mRFLChangedStats = [];
		this.mRFLAlertStats = [];
		this.mRFLHasStats = false;
		this.mRFLPanelVisible = false;
		this.mRFLBagSignature = null;
		if (this.mContainer) setExpanded(this, false, false);
		return clear.apply(this, arguments);
	};

	if (typeof TacticalScreenTopbarEventLogModule !== 'undefined') {
		var eventLogProto = TacticalScreenTopbarEventLogModule.prototype;
		var createEventLogDIV = eventLogProto.createDIV;
		eventLogProto.createDIV = function () {
			var result = createEventLogDIV.apply(this, arguments);
			if (this.mEventsListContainer && this.mEventsListScrollContainer) {
				var scrollContainer = this.mEventsListScrollContainer;
				this.mEventsListContainer.findListScrollContainer = function () {
					return scrollContainer;
				};
			}
			return result;
		};
	}
}());
