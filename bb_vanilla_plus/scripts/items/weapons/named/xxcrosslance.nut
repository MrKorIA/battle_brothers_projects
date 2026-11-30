this.xxcrosslance <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxcrosslance";
		this.m.Description = "Оружие легендарного героя, который в одиночку сражался с тысячей врагов ради народа. Пропитанное душой героя, это оружие обладает мистической силой.";
		this.m.Categories = "Spear/Polearm, Two-Handed";
		this.m.IconLarge = "xx_weapon_10.png";
		this.m.Icon = "xx_weapon_10_70x70.png";
		this.m.ArmamentIcon = "icon_xx_weapon_10";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 3500;
		this.m.ShieldDamage = 0;
		this.m.Condition = 90;
		this.m.ConditionMax = 90;
		this.m.StaminaModifier = -15;
		this.m.RangeMin = 1;
		this.m.RangeMax = 1;
		this.m.RangeIdeal = 1;
		this.m.RegularDamage = 60;
		this.m.RegularDamageMax = 70;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.25;
		this.m.ChanceToHitHead = 10;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Копье, мастерство владения копьем: +10 к максимальному урону"
		});
		ret.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "+10 к защите в ближнем бою, +10 к решимости"
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/thrust"));
		this.addSkill(this.new("scripts/skills/actives/spearwall"));
		local ss = this.new("scripts/skills/actives/impale");
		ss.m.ID = "actives.nouse";
		ss.m.IsIgnoredAsAOO = true;
		ss.m.DirectDamageMult = 0.5;
		ss.m.FatigueCost = 20;
		this.addSkill(ss);
		this.addSkill(this.new("scripts/skills/actives/ai_spearwall_fake"));
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInSpears)
		{
			_properties.DamageRegularMax += 10;
		}
		if (this.getContainer().getActor().getCurrentProperties().IsSpecializedInPolearms)
		{
			_properties.DamageRegularMax += 10;
		}
		_properties.MeleeDefense += 10;
		_properties.Bravery += 10;
	}

});

