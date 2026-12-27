// Adds an entityId entry into the tooltip query calls for attributes
ReforgedLite.Hooks.CharacterScreenStatsModule_createDIV = CharacterScreenStatsModule.prototype.createDIV;
CharacterScreenStatsModule.prototype.createDIV = function (_parentDiv)
{
    this.mRFLTooltipEntityID = null;

    delete this.mLeftStatsRows.ActionPoints;
    delete this.mLeftStatsRows.Morale;

    this.mLeftStatsRows.HitpointReduction = {
        IconPath: Path.GFX + 'ui/icons/direct_damage.png',
        StyleName: ProgressbarStyleIdentifier.Hitpoints,
        TooltipId: 'reforged-lite.character-stats.HitpointReduction',
        Row: null,
        Progressbar: null,
        Talent: null
    };
    this.mLeftStatsRows.ArmorReduction = {
        IconPath: Path.GFX + 'ui/icons/armor_damage.png',
        StyleName: ProgressbarStyleIdentifier.ArmorBody,
        TooltipId: 'reforged-lite.character-stats.ArmorReduction',
        Row: null,
        Progressbar: null,
        Talent: null
    };

    return ReforgedLite.Hooks.CharacterScreenStatsModule_createDIV.apply(this, arguments);
};

ReforgedLite.Hooks.CharacterScreenStatsModule_setProgressbarValues = CharacterScreenStatsModule.prototype.setProgressbarValues;
CharacterScreenStatsModule.prototype.setProgressbarValues = function (_data)
{
    var left = this.mLeftStatsRows;
    this.setProgressbarValue(left.ArmorHead.Progressbar, _data, ProgressbarValueIdentifier.ArmorHead, ProgressbarValueIdentifier.ArmorHeadMax, ProgressbarValueIdentifier.ArmorHeadLabel);
    this.setProgressbarValue(left.ArmorBody.Progressbar, _data, ProgressbarValueIdentifier.ArmorBody, ProgressbarValueIdentifier.ArmorBodyMax, ProgressbarValueIdentifier.ArmorBodyLabel);
    this.setProgressbarValue(left.Hitpoints.Progressbar, _data, ProgressbarValueIdentifier.Hitpoints, ProgressbarValueIdentifier.HitpointsMax, ProgressbarValueIdentifier.HitpointsLabel);
    this.setProgressbarValue(left.Fatigue.Progressbar, _data, ProgressbarValueIdentifier.Fatigue, ProgressbarValueIdentifier.FatigueMax, ProgressbarValueIdentifier.FatigueLabel);
    this.setProgressbarValue(left.Bravery.Progressbar, _data, ProgressbarValueIdentifier.Bravery, ProgressbarValueIdentifier.BraveryMax, ProgressbarValueIdentifier.BraveryLabel);
    this.setProgressbarValue(left.Initiative.Progressbar, _data, ProgressbarValueIdentifier.Initiative, ProgressbarValueIdentifier.InitiativeMax, ProgressbarValueIdentifier.InitiativeLabel);
    this.setProgressbarValue(left.HitpointReduction.Progressbar, _data, 'rflHitpointReduction', 'rflHitpointReductionMax', 'rflHitpointReductionLabel');
    this.setProgressbarValue(left.ArmorReduction.Progressbar, _data, 'rflArmorReduction', 'rflArmorReductionMax', 'rflArmorReductionLabel');

    this.setTalentValue(left.Hitpoints, _data.hitpointsTalent);
    this.setTalentValue(left.Fatigue, _data.fatigueTalent);
    this.setTalentValue(left.Bravery, _data.braveryTalent);
    this.setTalentValue(left.Initiative, _data.initiativeTalent);

    var middle = this.mMiddleStatsRows;
    this.setProgressbarValue(middle.MeleeSkill.Progressbar, _data, ProgressbarValueIdentifier.MeleeSkill, ProgressbarValueIdentifier.MeleeSkillMax, ProgressbarValueIdentifier.MeleeSkillLabel);
    this.setProgressbarValue(middle.RangeSkill.Progressbar, _data, ProgressbarValueIdentifier.RangeSkill, ProgressbarValueIdentifier.RangeSkillMax, ProgressbarValueIdentifier.RangeSkillLabel);
    this.setProgressbarValue(middle.MeleeDefense.Progressbar, _data, ProgressbarValueIdentifier.MeleeDefense, ProgressbarValueIdentifier.MeleeDefenseMax, ProgressbarValueIdentifier.MeleeDefenseLabel);
    this.setProgressbarValue(middle.RangeDefense.Progressbar, _data, ProgressbarValueIdentifier.RangeDefense, ProgressbarValueIdentifier.RangeDefenseMax, ProgressbarValueIdentifier.RangeDefenseLabel);
    this.setProgressbarValue(middle.RegularDamage.Progressbar, _data, ProgressbarValueIdentifier.RegularDamage, ProgressbarValueIdentifier.RegularDamageMax, ProgressbarValueIdentifier.RegularDamageLabel);
    this.setProgressbarValue(middle.CrushingDamage.Progressbar, _data, ProgressbarValueIdentifier.CrushingDamage, ProgressbarValueIdentifier.CrushingDamageMax, ProgressbarValueIdentifier.CrushingDamageLabel);
    this.setProgressbarValue(middle.ChanceToHitHead.Progressbar, _data, ProgressbarValueIdentifier.ChanceToHitHead, ProgressbarValueIdentifier.ChanceToHitHeadMax, ProgressbarValueIdentifier.ChanceToHitHeadLabel);
    this.setProgressbarValue(middle.SightDistance.Progressbar, _data, ProgressbarValueIdentifier.SightDistance, ProgressbarValueIdentifier.SightDistanceMax, ProgressbarValueIdentifier.SightDistanceLabel);

    this.setTalentValue(middle.MeleeSkill, _data.meleeSkillTalent);
    this.setTalentValue(middle.RangeSkill, _data.rangeSkillTalent);
    this.setTalentValue(middle.MeleeDefense, _data.meleeDefenseTalent);
    this.setTalentValue(middle.RangeDefense, _data.rangeDefenseTalent);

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
