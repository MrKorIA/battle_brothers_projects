this.fd_greataxe <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.fd_greataxe";
		this.m.Name = "Двуручный топор";
		this.m.Description = "Массивный двуручный топор с двумя лезвиями на длинном топорище. Подходит для ударов по нескольким противникам и раскола щитов.";
		this.m.Categories = "Топор, двуручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = true;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ShieldDamage = 40;
		this.m.Variant = 19;
		this.updateVariant();
		// \\TODO [BALANCE] Характеристики оружия фазы 05: стартовые значения от ванильной основы с модификатором ТЗ §6.1, окончательная настройка в фазе 61.
		this.m.Value = 2700;
		this.m.Condition = 84.0;
		this.m.ConditionMax = 84.0;
		this.m.StaminaModifier = -18;
		this.m.RegularDamage = 90;
		this.m.RegularDamageMax = 112;
		this.m.ArmorDamageMult = 1.6;
		this.m.DirectDamageMult = 0.4;
		this.m.ChanceToHitHead = 0;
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
		this.addSkill(this.new("scripts/skills/actives/split_man"));
		this.addSkill(this.new("scripts/skills/actives/round_swing"));
		local skillToAdd = this.new("scripts/skills/actives/split_shield");
		skillToAdd.setApplyAxeMastery(true);
		skillToAdd.setFatigueCost(skillToAdd.getFatigueCostRaw() + 5);
		this.addSkill(skillToAdd);
	}

});
