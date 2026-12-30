this.fd_polehammer <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.fd_polehammer";
		this.m.Name = "Дальнобойный двуручный молот";
		this.m.Description = "Боевой молот с клювом на длинном древке для атаки с дистанции. Опасен против тяжелобронированных противников.";
		this.m.Categories = "Молот, двуручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ShieldDamage = 0;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.Variant = 27;
		this.updateVariant();
		// \\TODO [BALANCE] Характеристики оружия фазы 05: стартовые значения от ванильной основы с модификатором ТЗ §6.1, окончательная настройка в фазе 61.
		this.m.Value = 1750;
		this.m.Condition = 108.0;
		this.m.ConditionMax = 108.0;
		this.m.StaminaModifier = -16;
		this.m.RegularDamage = 56;
		this.m.RegularDamageMax = 84;
		this.m.ArmorDamageMult = 1.95;
		this.m.DirectDamageMult = 0.5;
		this.m.ChanceToHitHead = 5;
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
		local batter = this.new("scripts/skills/actives/batter_skill");
		this.addSkill(batter);
		local demolish = this.new("scripts/skills/actives/demolish_armor_skill");
		this.addSkill(demolish);
	}

});
