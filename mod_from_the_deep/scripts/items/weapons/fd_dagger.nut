this.fd_dagger <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.fd_dagger";
		this.m.Name = "Кинжал";
		this.m.Description = "Короткий кинжал с прямым острым клинком. Подходит для ударов в уязвимые части доспехов.";
		this.m.Categories = "Кинжал, одноручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.Variant = 1;
		this.updateVariant();
		// \\TODO [BALANCE] Характеристики оружия фазы 05: стартовые значения от ванильной основы с модификатором ТЗ §6.1, окончательная настройка в фазе 61.
		this.m.Value = 220;
		this.m.Condition = 44.0;
		this.m.ConditionMax = 44.0;
		this.m.StaminaModifier = -2;
		this.m.RegularDamage = 18;
		this.m.RegularDamageMax = 40;
		this.m.ArmorDamageMult = 0.65;
		this.m.DirectDamageMult = 0.2;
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
		this.addSkill(this.new("scripts/skills/actives/stab"));
		this.addSkill(this.new("scripts/skills/actives/puncture"));
	}

});
