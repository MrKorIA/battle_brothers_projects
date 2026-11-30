this.sbq8_domi_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.sbq8_domi_effect";
		this.m.Name = "Battle Domination Aura";
		this.m.Description = "+3 All Stats. (lasts this round)";
		this.m.Icon = "skills/status_effect_73.png";
		this.m.IconMini = "status_effect_73_mini";
		this.m.Overlay = "status_effect_73";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsSerialized = false;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function onUpdate( _properties )
	{
		local r = 3;
		_properties.MeleeSkill += r;
		_properties.RangedSkill += r;
		_properties.MeleeDefense += r;
		_properties.RangedDefense += r;
		_properties.Stamina += r;
		_properties.Hitpoints += r;
		_properties.Initiative += r;
		_properties.Bravery += r;
	}

	function onRoundEnd()
	{
		this.removeSelf();
	}

});

