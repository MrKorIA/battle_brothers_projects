this.uq_lute <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {
		StunChance = 30
	},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.lute";
		this.m.Name = "Lute (Named)";
		this.m.Description = "A musical instrument that, if in the right hands, is capable of producing pleasant sounds with its vibrating strings.";
		this.m.Categories = "Musical Instrument, Mace, Two-Handed";
		this.m.IconLarge = "uq_lute_01.png";
		this.m.Icon = "uq_lute_01_70x70.png";
		this.m.BreakingSound = "sounds/combat/lute_break_01.wav";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_lute";
		this.m.Value = 120;
		this.m.Condition = 120.0;
		this.m.ConditionMax = 120.0;
		this.m.StaminaModifier = -4;
		this.m.RegularDamage = 75;
		this.m.RegularDamageMax = 95;
		this.m.ArmorDamageMult = 1.25;
		this.m.DirectDamageMult = 0.5;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local ss = this.new("scripts/skills/actives/cudgel_skill");
		ss.m.Icon = "skills/active_88.png";
		ss.m.IconDisabled = "skills/active_88_sw.png";
		ss.m.Overlay = "active_88";
		ss.m.SoundOnHit = [
			"sounds/combat/lute_break_01.wav"
		];
		this.addSkill(ss);
	}

});

