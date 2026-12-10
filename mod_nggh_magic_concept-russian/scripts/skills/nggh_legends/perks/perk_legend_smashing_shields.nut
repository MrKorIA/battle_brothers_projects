this.perk_legend_smashing_shields <- this.inherit("scripts/skills/skill", {
	m = {
		Modifier = 1.50
	},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendSmashingShields);
	}

	function getModifier()
	{
		return this.m.Modifier;
	}

});

