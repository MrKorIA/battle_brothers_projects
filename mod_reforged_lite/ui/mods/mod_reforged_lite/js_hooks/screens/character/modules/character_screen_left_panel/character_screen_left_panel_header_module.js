ReforgedLite.Hooks.CharacterScreenLeftPanelHeaderModule_createLevelUpDialogContentRow = CharacterScreenLeftPanelHeaderModule.prototype.createLevelUpDialogContentRow;
CharacterScreenLeftPanelHeaderModule.prototype.createLevelUpDialogContentRow = function (_definitions, _parentDiv, _data, _stats)
{
	ReforgedLite.Hooks.CharacterScreenLeftPanelHeaderModule_createLevelUpDialogContentRow.call(this, _definitions, _parentDiv, _data, _stats);
	ReforgedLite.Potential.updateLevelUpRows(this, _definitions, _data, _stats);
};

ReforgedLite.Hooks.CharacterScreenLeftPanelHeaderModule_increaseLevelUpStatValue = CharacterScreenLeftPanelHeaderModule.prototype.increaseLevelUpStatValue;
CharacterScreenLeftPanelHeaderModule.prototype.increaseLevelUpStatValue = function (_button)
{
	ReforgedLite.Hooks.CharacterScreenLeftPanelHeaderModule_increaseLevelUpStatValue.call(this, _button);
	ReforgedLite.Potential.updateIncreasedLevelUpStat(this, _button.data('stat'));
};
