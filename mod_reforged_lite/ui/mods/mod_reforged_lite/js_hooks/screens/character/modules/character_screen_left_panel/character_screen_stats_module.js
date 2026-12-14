// Adds an entityId entry into the tooltip query calls for attributes
ReforgedLite.Hooks.CharacterScreenStatsModule_createDIV = CharacterScreenStatsModule.prototype.createDIV;
CharacterScreenStatsModule.prototype.createDIV = function (_parentDiv)
{
    this.mRFLTooltipEntityID = null;
    return ReforgedLite.Hooks.CharacterScreenStatsModule_createDIV.apply(this, arguments);
};

ReforgedLite.Hooks.CharacterScreenStatsModule_setProgressbarValues = CharacterScreenStatsModule.prototype.setProgressbarValues;
CharacterScreenStatsModule.prototype.setProgressbarValues = function (_data)
{
    ReforgedLite.Hooks.CharacterScreenStatsModule_setProgressbarValues.call(this, _data);

    var selectedBrother = this.mDataSource.getSelectedBrother();
    if (selectedBrother === null) return;
    ReforgedLite.Potential.updateStats(this, selectedBrother[CharacterScreenIdentifier.Entity.Stats]);

    // We replace the static vanilla tooltipsEvents. The difference is that we also push the 'entityId: entityID' inside so that the tooltips on squirrel side can reference the respective entity
    var entityID = selectedBrother[CharacterScreenIdentifier.Entity.Id];
    if (this.mRFLTooltipEntityID !== entityID)
    {
        this.removeEventHandler();
        $.each(this.mLeftStatsRows, function (_key, _value)
        {
            _value.Row.bindTooltip({ entityId: entityID, contentType: 'ui-element', elementId: _value.TooltipId });
        });

        $.each(this.mMiddleStatsRows, function (_key, _value)
        {
            _value.Row.bindTooltip({ entityId: entityID, contentType: 'ui-element', elementId: _value.TooltipId });
        });
        this.mRFLTooltipEntityID = entityID;
    }
}
