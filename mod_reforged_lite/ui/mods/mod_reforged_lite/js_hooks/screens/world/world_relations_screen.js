ReforgedLite.Hooks.WorldRelationsScreen_addListEntry = WorldRelationsScreen.prototype.addListEntry;
WorldRelationsScreen.prototype.addListEntry = function (_data)
{
	ReforgedLite.Hooks.WorldRelationsScreen_addListEntry.call(this, _data);
	if (!MSU.getSettingValue(ReforgedLite.ID, "Events_NestedTooltips")) return;
	var entry = this.mListScrollContainer.find('.list-entry').last();
	var image = entry.find('.column.is-left img:first');
	image.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.ID, elementId: 'Faction+' + _data.ID });
};
