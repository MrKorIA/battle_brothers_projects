this.perk_legend_poison_immunity <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendPoisonImmunity);
	}

	function onUpdate( _properties )
	{
		_properties.IsImmuneToPoison = true;
	}

});
