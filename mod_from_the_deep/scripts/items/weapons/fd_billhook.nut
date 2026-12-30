this.fd_billhook <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.fd_billhook";
		this.m.Name = "Алебарда";
		this.m.Description = "Древковое оружие с тяжёлым лезвием на длинном древке. Подходит для атак на дистанции и притягивание противника.";
		this.m.Categories = "Древковое оружие, двуручное";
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
		this.m.Variant = 6;
		this.updateVariant();
		// \\TODO [BALANCE] Характеристики оружия фазы 05: стартовые значения от ванильной основы с модификатором ТЗ §6.1, окончательная настройка в фазе 61.
		this.m.Value = 1600;
		this.m.Condition = 76.0;
		this.m.ConditionMax = 76.0;
		this.m.StaminaModifier = -16;
		this.m.RegularDamage = 62;
		this.m.RegularDamageMax = 94;
		this.m.ArmorDamageMult = 1.45;
		this.m.DirectDamageMult = 0.3;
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
		local strike = this.new("scripts/skills/actives/strike_skill");
		strike.m.Icon = "skills/active_93.png";
		strike.m.IconDisabled = "skills/active_93_sw.png";
		strike.m.Overlay = "active_93";
		this.addSkill(strike);
		this.addSkill(this.new("scripts/skills/actives/hook"));
	}

});
