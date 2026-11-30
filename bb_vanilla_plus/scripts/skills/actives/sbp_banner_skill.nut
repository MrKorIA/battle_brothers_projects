this.sbp_banner_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sbp_banner_skill";
		this.m.Name = "81. Лорд знаменосец (пассивный)";
		this.m.Icon = "ui/xxp16.png";
		this.m.Description = "При использовании боевого знамени (знамени) вы получаете +20 к урону, +7 к навыку ближнего боя, +7 к защите в ближнем бою и +7 к защите в дальнем бою.";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast + 100;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = true;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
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
			}
		];
		return ret;
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);
		if (item != null)
		{
			if (item.getID() == "weapon.player_banner")
			{
				local r = 5;
				_properties.MeleeSkill += r;
				_properties.RangedSkill += r;
				_properties.MeleeDefense += r;
				_properties.RangedDefense += r;
				_properties.Stamina += r;
				_properties.Hitpoints += r;
				_properties.Initiative += r;
				_properties.Bravery += r;
				_properties.DamageRegularMin += 20;
				_properties.DamageRegularMax += 20;
			}
		}
	}

});

