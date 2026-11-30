this.sbq16p_bsage_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sbq16p_bsage_skill";
		this.m.Name = "123. Battle Sage (passive)";
		this.m.Icon = "ui/xxp36.png";
		this.m.Description = "For every point of current Resolve above 60, gain +0.5 Melee and Ranged Skill. (Max: 20)";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast + 100;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = true;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
		local q = this.getContainer().getActor().getCurrentProperties().getBravery() - 60;
		if (q >= 2)
		{
			q = this.Math.floor(q * 0.5);
			if (q > 20)
			{
				q = 20;
			}
		}
		else
		{
			q = 0;
		}
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Current Bonus : " + q
			}
		];
		return ret;
	}

	function onUpdate( _properties )
	{
		local q = this.getContainer().getActor().getCurrentProperties().getBravery() - 60;
		if (q >= 2)
		{
			q = this.Math.floor(q * 0.5);
			if (q > 20)
			{
				q = 20;
			}
			_properties.MeleeSkill += q;
			_properties.RangedSkill += q;
		}
	}

});

