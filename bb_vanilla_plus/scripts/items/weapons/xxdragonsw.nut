this.xxdragonsw <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.xxdragonsw";
		this.m.Name = "Убийца драконов";
		this.m.Description = "Он был слишком велик, чтобы его можно было назвать мечом. Массивный, толстый, тяжелый и слишком грубый. По сути, это был кусок необработанного железа. Это оружие игнорирует бонус к ближней защите, предоставляемый щитами.";
		this.m.Categories = "Меч, двуручное";
		this.m.IconLarge = "xx_weapon_08.png";
		this.m.Icon = "xx_weapon_08_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.IsAgainstShields = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_08";
		this.m.Value = 7000;
		this.m.ShieldDamage = 42;
		this.m.Condition = 200;
		this.m.ConditionMax = 200;
		this.m.StaminaModifier = -34;
		this.m.RegularDamage = 100;
		this.m.RegularDamageMax = 110;
		this.m.ArmorDamageMult = 1.3;
		this.m.DirectDamageMult = 0.3;
		this.m.FatigueOnSkillUse = 5;
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "+45 Damage at night"
		});
		return ret;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_dragonswaa_skill"));
		this.addSkill(this.new("scripts/skills/actives/xxitem_dragonswbb_skill"));
		local ss = this.new("scripts/skills/actives/split_shield");
		ss.setFatigueCost(ss.getFatigueCostRaw() + 5);
		ss.m.ActionPointCost = 7;
		this.addSkill(ss);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		if (this.getContainer().getActor().getSkills().hasSkill("special.night"))
		{
			_properties.DamageRegularMin += 45;
			_properties.DamageRegularMax += 45;
		}
	}

});

