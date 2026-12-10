this.perk_legend_hair_splitter <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendHairSplitter);
	}


	function onUpdate( _properties )
	{
		// this.character_background.onUpdate(_properties); //(i dont think this should be here at all? leaving it in case it should be something else?)
		_properties.HitChance[this.Const.BodyPart.Head] += 30;
	}

});

