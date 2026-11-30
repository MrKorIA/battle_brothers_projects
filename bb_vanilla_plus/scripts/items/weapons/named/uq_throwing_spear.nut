this.uq_throwing_spear <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function isAmountShown()
	{
		return true;
	}

	function getAmountString()
	{
		return this.m.Ammo + "/" + this.m.AmmoMax;
	}

	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.throwing_spear";
		this.m.Name = "Impaled Throwing Spear (Named)";
		this.m.Description = "Lighter than a common spear, but heavier than a javelin, this weapon is intended to be thrown over short distances.";
		this.m.Categories = "Throwing Weapon, One-Handed";
		this.m.IconLarge = "uq_throwing_spear_01.png";
		this.m.Icon = "uq_throwing_spear_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Ammo | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_throwing_spear_01";
		this.m.Value = 80;
		this.m.Ammo = 1;
		this.m.AmmoMax = 1;
		this.m.RangeMin = 2;
		this.m.RangeMax = 4;
		this.m.RangeIdeal = 4;
		this.m.StaminaModifier = -6;
		this.m.RegularDamage = 45;
		this.m.RegularDamageMax = 280;
		this.m.ArmorDamageMult = 1.1;
		this.m.DirectDamageMult = 0.45;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local qq = this.new("scripts/skills/actives/throw_javelin");
		qq.m.Name = "Throw Spear";
		qq.m.Description = "Hurl a spear at a target. Ignores the opponent\'s shield. Can not be used while engaged in melee.";
		qq.m.KilledString = "Impaled";
		qq.m.Icon = "skills/active_138.png";
		qq.m.IconDisabled = "skills/active_138_sw.png";
		qq.m.Overlay = "active_138";
		qq.m.SoundOnUse = [
			"sounds/combat/dlc2/throwing_spear_throw_01.wav",
			"sounds/combat/dlc2/throwing_spear_throw_02.wav",
			"sounds/combat/dlc2/throwing_spear_throw_03.wav"
		];
		qq.m.SoundOnHit = [
			"sounds/combat/dlc2/throwing_spear_hit_01.wav",
			"sounds/combat/dlc2/throwing_spear_hit_02.wav",
			"sounds/combat/dlc2/throwing_spear_hit_03.wav",
			"sounds/combat/dlc2/throwing_spear_hit_04.wav"
		];
		qq.m.SoundOnMiss = [
			"sounds/combat/dlc2/throwing_spear_miss_01.wav",
			"sounds/combat/dlc2/throwing_spear_miss_02.wav",
			"sounds/combat/dlc2/throwing_spear_miss_03.wav",
			"sounds/combat/dlc2/throwing_spear_miss_04.wav"
		];
		qq.m.SoundOnHitShield = [
			"sounds/combat/dlc2/throwing_spear_hit_shield_01.wav",
			"sounds/combat/dlc2/throwing_spear_hit_shield_02.wav",
			"sounds/combat/dlc2/throwing_spear_hit_shield_03.wav",
			"sounds/combat/dlc2/throwing_spear_hit_shield_04.wav"
		];
		qq.m.IsShieldRelevant = false;
		this.addSkill(qq);
	}

	function setAmmo( _a )
	{
		this.weapon.setAmmo(_a);
		if (this.m.Ammo > 0)
		{
			this.m.ShowArmamentIcon = true;
			this.m.IconLarge = "weapons/ranged/throwing_spear_01.png";
			this.m.Icon = "weapons/ranged/throwing_spear_01_70x70.png";
		}
		else
		{
			this.m.ShowArmamentIcon = false;
			this.m.IconLarge = "weapons/ranged/javelins_01_bag.png";
			this.m.Icon = "weapons/ranged/javelins_01_bag_70x70.png";
		}
		this.updateAppearance();
	}

});

