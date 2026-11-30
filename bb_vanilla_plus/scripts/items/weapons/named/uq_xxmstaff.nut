this.uq_xxmstaff <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxmstaff";
		this.m.Name = "Hextech Staff (Named)";
		this.m.Description = "A highly accurate ranged weapon. It exposes the target\'s weaknesses.";
		this.m.Categories = "Weapon, Two-Handed";
		this.m.IconLarge = "uq_xx_weapon_04.png";
		this.m.Icon = "uq_xx_weapon_04_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_04";
		this.m.Value = 8000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.m.StaminaModifier = -10;
		this.m.RangeMin = 1;
		this.m.RangeMax = 6;
		this.m.RangeIdeal = 6;
		this.m.RegularDamage = 40;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 2.0;
		this.m.DirectDamageMult = 0.4;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_mstaffaa_skill"));
	}

});

