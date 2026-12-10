this.perk_legend_specialist_shield_push <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendSpecialistShieldPush);
	}

	function onUpdate( _properties )
	{
		_properties.IsSpecializedInShieldPush = true;
	}

});
