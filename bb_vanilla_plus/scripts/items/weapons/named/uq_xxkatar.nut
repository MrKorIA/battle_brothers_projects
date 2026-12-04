this.uq_xxkatar <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxkatar";
		this.m.Name = "Катар (именной)";
		this.m.Description = "Пара необычных клинков с поперечными рукоятями, которые зажимают в кулаках.";
		this.m.Categories = "Кинжал, двуручное";
		this.m.IconLarge = "uq_xx_weapon_01.png";
		this.m.Icon = "uq_xx_weapon_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_01";
		this.m.Value = 5000;
		this.m.Condition = 80;
		this.m.ConditionMax = 80;
		this.m.StaminaModifier = -5;
		this.m.RegularDamage = 80;
		this.m.RegularDamageMax = 90;
		this.m.ArmorDamageMult = 0.9;
		this.m.DirectDamageMult = 0.2;
		this.m.ChanceToHitHead = 10;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_kataraa_skill"));
		this.addSkill(this.new("scripts/skills/actives/xxitem_katarbb_skill"));
	}

});

