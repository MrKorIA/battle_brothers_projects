ReforgedLite.Potential = {
	getEntry: function(_stats, _key, _useBase)
	{
		var potentialKey = _useBase === true ? 'rflBasePotential' : 'rflPotential';
		if (_stats === null || _stats === undefined || !(potentialKey in _stats)) return null;
		var potential = _stats[potentialKey];
		var attributeKey = _key === 'RangeSkill' ? 'RangedSkill' : _key === 'RangeDefense' ? 'RangedDefense' : _key;
		if (!potential.HasRemaining || !(attributeKey in potential.Attributes)) return null;
		return potential.Attributes[attributeKey];
	},

	formatValue: function(_value)
	{
		return '' + Math.floor(_value);
	},

	setLabel: function(_progressbar, _entry, _roll)
	{
		var span = _progressbar.find('.label:first > .rfl-potential');
		if (_entry === null || !MSU.getSettingValue(ReforgedLite.ID, 'CharacterScreen_ShowPotentialOnBars'))
		{
			span.remove();
			return;
		}

		var expected = _entry.Expected;
		if (_roll !== null && _roll !== undefined)
			expected += (_roll - _entry.RollAverage) * _entry.RollMult;

		var text = this.formatValue(expected);
		if (span.length > 0 && span.text() === text) return;
		if (span.length === 0)
		{
			span = $('<span class="rfl-potential"/>');
			_progressbar.find('.label:first').append(span);
		}
		span.text(text);
	},

	updateStats: function(_module, _stats)
	{
		var rows = [_module.mLeftStatsRows, _module.mMiddleStatsRows];
		$.each(rows, function(_i, _definitions)
		{
			$.each(_definitions, function(_key, _value)
			{
				ReforgedLite.Potential.setLabel(_value.Progressbar, ReforgedLite.Potential.getEntry(_stats, _key), null);
			});
		});
	},

	addRollIcon: function(_button, _roll, _entry)
	{
		if (_entry === null || _roll === null || _roll === undefined || !MSU.getSettingValue(ReforgedLite.ID, 'CharacterScreen_ShowRollEvaluation')) return;
		if (_roll === _entry.RollAverage) return;

		var isHigh = _roll > _entry.RollAverage;
		var icon = $('<img class="rfl-roll-icon"/>');
		icon.css({'top': '-1.8rem', 'left': '3.5rem'});
		icon.attr('src', Path.GFX + (isHigh ? Asset.ICON_LEVEL : Asset.ICON_CONTRACT_SCROLL));
		icon.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.ID, elementId: isHigh ? 'Potential.HighRoll' : 'Potential.LowRoll' });
		icon.on('mouseover.rflRollIcon mouseout.rflRollIcon', function(_event)
		{
			_event.stopPropagation();
		});
		_button.append(icon);
	},

	updateLevelUpRows: function(_module, _definitions, _data, _stats)
	{
		$.each(_definitions, function(_key, _value)
		{
			var entry = ReforgedLite.Potential.getEntry(_stats, _key, true);
			ReforgedLite.Potential.setLabel(_value.Progressbar, entry, null);
			ReforgedLite.Potential.addRollIcon(_value.Button, _data[_value.StatValueIdentifier], entry);
		});
	},

	updateIncreasedLevelUpStat: function(_module, _statName)
	{
		var data = _module.mDataSource.getSelectedBrother();
		if (data === null) return;
		var character = data[CharacterScreenIdentifier.Entity.Character.Key];
		var levelUpData = character[CharacterScreenIdentifier.Entity.Character.LevelUp.Key];
		var stats = data[CharacterScreenIdentifier.Entity.Stats];
		var stat = _statName in _module.mLevelUpLeftStatsRows ? _module.mLevelUpLeftStatsRows[_statName] : _module.mLevelUpRightStatsRows[_statName];
		var entry = this.getEntry(stats, _statName, true);
		this.setLabel(stat.Progressbar, entry, levelUpData[stat.StatValueIdentifier]);
	}
};
