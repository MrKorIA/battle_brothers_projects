this.sbp_manamt_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sbp_manamt_skill";
		this.m.Name = "84. Mana Mastery (passive)";
		this.m.Icon = "ui/xxp26.png";
		this.m.Description = "For every point of current Bravery above 60, gain +0.8% Damage. (Max: +40%)";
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
			if (q > 50)
			{
				q = 50;
			}
			q = this.Math.round(q * 0.8);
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
				text = "Current Bonus : " + q + "%"
			}
		];
		return ret;
	}

	function onUpdate( _properties )
	{
		local q = this.getContainer().getActor().getCurrentProperties().getBravery() - 60;
		if (q >= 2)
		{
			if (q > 50)
			{
				q = 50;
			}
			_properties.DamageTotalMult += q * 0.008;
		}
	}

});

