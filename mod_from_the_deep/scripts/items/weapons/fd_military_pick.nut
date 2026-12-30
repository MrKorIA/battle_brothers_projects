this.fd_military_pick <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.fd_military_pick";
		this.m.Name = "Боевая кирка";
		this.m.Description = "Одноручная кирка с загнутым клювом и тупым бойком на короткой рукояти. Предназначена для пробивания брони.";
		this.m.Categories = "Кирка, одноручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ShieldDamage = 0;
		this.m.Variant = 8;
		this.updateVariant();
		// \\TODO [BALANCE] Характеристики оружия фазы 05: стартовые значения от ванильной основы с модификатором ТЗ §6.1, окончательная настройка в фазе 61.
		this.m.Value = 1050;
		this.m.Condition = 84.0;
		this.m.ConditionMax = 84.0;
		this.m.StaminaModifier = -10;
		this.m.RegularDamage = 24;
		this.m.RegularDamageMax = 40;
		this.m.ArmorDamageMult = 2.1;
		this.m.DirectDamageMult = 0.5;
	}

	function updateVariant()
	{
		local variant = this.m.Variant < 10 ? "00" + this.m.Variant : (this.m.Variant < 100 ? "0" + this.m.Variant : "" + this.m.Variant);
		this.m.ArmamentIcon = "dp_weapon_" + variant;
		this.m.IconLarge = "weapons/dp_inventory_weapon_" + variant + ".png";
		this.m.Icon = "weapons/dp_icon_weapon_" + variant + ".png";
	}

	function onEquip()
	{
		this.weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/hammer"));
		this.addSkill(this.new("scripts/skills/actives/crush_armor"));
	}

});
