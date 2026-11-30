this.sbq28p_vitality_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sbq28p_vitality_skill";
		this.m.Name = "135. Adaptive Vitality (passive)";
		this.m.Icon = "ui/xxp41.png";
		this.m.Description = "For every point of Ranged Defense, gain +0.5 Health and Max Fatigue. (Max: 25)";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast + 100;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = true;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
		local q = this.Math.floor(this.getContainer().getActor().getBaseProperties().RangedDefense * 0.5);
		if (q >= 2)
		{
			if (q > 25)
			{
				q = 25;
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
		local q = this.Math.floor(this.getContainer().getActor().getBaseProperties().RangedDefense * 0.5);
		if (q >= 2)
		{
			if (q > 25)
			{
				q = 25;
			}
			_properties.Hitpoints += q;
			_properties.Stamina += q;
		}
	}

});

