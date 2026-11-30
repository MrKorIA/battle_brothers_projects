this.uq_xxcestusb <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxcestusb";
		this.m.Name = "Cestus (Named)";
		this.m.Description = "Combat gloves designed to protect boxer\'s hands.";
		this.m.Categories = "Weapon, Two-Handed";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.EquipSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.IconLarge = "uq_xx_weapon_21_70x70.png";
		this.m.Icon = "uq_xx_weapon_21.png";
		this.m.ArmamentIcon = "icon_xx_weapon_21";
		this.m.Value = 150;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = 0;
		this.m.RegularDamage = 40;
		this.m.RegularDamageMax = 110;
		this.m.ArmorDamageMult = 0.5;
		this.m.DirectDamageMult = 0.1;
		this.m.ChanceToHitHead = 10;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "+1% Chance to hit head per level"
		});
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "If you do not have the Quick Hands perk: +20 Initiative, +5 Melee Defense"
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_cestusaa_skill"));
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		_properties.HitChance[this.Const.BodyPart.Head] += this.getContainer().getActor().getLevel() * 1;
		if (!this.getContainer().getActor().getSkills().hasSkill("perk.quick_hands"))
		{
			_properties.Initiative += 20;
			_properties.MeleeDefense += 5;
		}
	}

});

