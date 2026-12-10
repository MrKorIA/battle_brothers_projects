this.perk_legend_forceful_swing<- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendForcefulSwing);
	}


	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill.isRanged())
		{
			 return;
		}
		if (_skill.isAOE() && _skill.isAttack())
		{
			_properties.DamageTotalMult *= 1.1;
		}
	}

});

