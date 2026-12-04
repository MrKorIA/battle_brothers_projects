this.uq_xxnodachi <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxnodachi";
		this.m.Name = "Нодати (именной)";
		this.m.Description = "Заморский двуручный меч с очень длинным клинком. Только опытный воин сможет использовать его как следует.";
		this.m.Categories = "Меч, двуручное";
		this.m.IconLarge = "uq_xx_weapon_07.png";
		this.m.Icon = "uq_xx_weapon_07_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = false;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_07";
		this.m.Value = 5000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 80;
		this.m.ConditionMax = 80;
		this.m.StaminaModifier = -15;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 70;
		this.m.ArmorDamageMult = 0.8;
		this.m.DirectDamageMult = 0.2;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=" + this.Const.UI.Color.PositiveValue + "]+2.5[/color] к урону за уровень (максимум +50)"
		});
		ret.push({
			id = 8,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=" + this.Const.UI.Color.NegativeValue + "]-30%[/color] к защите в ближнем и дальнем бою"
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/slash"));
		local ss = this.new("scripts/skills/actives/gash_skill");
		ss.m.DirectDamageMult = 0.35;
		ss.m.ActionPointCost = 5;
		ss.m.FatigueCost = 20;
		this.addSkill(ss);
		ss = this.new("scripts/skills/actives/swing");
		ss.m.DirectDamageMult = 0.2;
		ss.m.ActionPointCost = 5;
		this.addSkill(ss);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		local actor = this.getContainer().getActor();
		local rr = this.Math.min(actor.getLevel() * 2.5, 50);
		_properties.DamageRegularMin += rr;
		_properties.DamageRegularMax += rr;
		_properties.MeleeDefenseMult *= 0.7;
		_properties.RangedDefenseMult *= 0.7;
	}

});

