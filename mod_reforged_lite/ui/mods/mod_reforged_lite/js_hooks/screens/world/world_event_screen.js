ReforgedLite.Hooks.WorldEventScreen_updateHeader = WorldEventScreen.prototype.updateHeader;
WorldEventScreen.prototype.updateHeader = function (_data)
{
	ReforgedLite.Hooks.WorldEventScreen_updateHeader.call(this, _data);
	if (!MSU.getSettingValue(ReforgedLite.ID, "Events_NestedTooltips")) return;

	if (_data.characterLeftTooltipID !== null && _data.characterLeftTooltipID !== undefined)
	{
		this.mCharacterOverlayLeft.bindTooltip({ contentType: 'msu-generic', modId: _data.characterLeftTooltipID.indexOf("WorldEntity+") != -1 ? ReforgedLite.MSUID : ReforgedLite.ID, elementId: _data.characterLeftTooltipID });
	}

	if (_data.characterRightTooltipID !== null && _data.characterRightTooltipID !== undefined)
	{
		this.mCharacterOverlayRight.bindTooltip({ contentType: 'msu-generic', modId: _data.characterRightTooltipID.indexOf("WorldEntity+") != -1 ? ReforgedLite.MSUID : ReforgedLite.ID, elementId: _data.characterRightTooltipID });
	}
};
