ReforgedLite.Hooks.WorldTownScreenTravelDialogModule_addListEntry = WorldTownScreenTravelDialogModule.prototype.addListEntry;
WorldTownScreenTravelDialogModule.prototype.addListEntry = function (_data)
{
	var result = ReforgedLite.Hooks.WorldTownScreenTravelDialogModule_addListEntry.call(this, _data);
	if (!MSU.getSettingValue(ReforgedLite.ID, "Events_NestedTooltips")) return result;
	var entry = this.mListScrollContainer.find('.list-entry').last();
	var image = entry.find('.column.is-left img:first');
	image.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.MSUID, elementId: 'WorldEntity+' + _data.ID });

	if (_data['FactionImagePath'] !== null && 'RF_OwnerID' in _data && _data.RF_OwnerID !== null)
	{
		image = entry.find('.column.is-right img:first');
		image.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.ID, elementId: 'Faction+' + _data.RF_OwnerID });
	}

	return result;
};

ReforgedLite.Hooks.WorldTownScreenTravelDialogModule_updateDetailsPanel = WorldTownScreenTravelDialogModule.prototype.updateDetailsPanel;
WorldTownScreenTravelDialogModule.prototype.updateDetailsPanel = function (_element)
{
	ReforgedLite.Hooks.WorldTownScreenTravelDialogModule_updateDetailsPanel.call(this, _element);
	if (!MSU.getSettingValue(ReforgedLite.ID, "Events_NestedTooltips")) return;

	if (_element !== null && _element.length > 0)
	{
		var data = _element.data('entry');
		this.mDetailsPanel.DestinationImage.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.MSUID, elementId: 'WorldEntity+' + data.ID });
	}
};
