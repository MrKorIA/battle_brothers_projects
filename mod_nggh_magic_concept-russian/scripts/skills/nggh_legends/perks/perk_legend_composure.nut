this.perk_legend_composure <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendComposure);
	}

	function onUpdate( _properties )
	{
		_properties.IsImmuneToStun = true;
	}

});
