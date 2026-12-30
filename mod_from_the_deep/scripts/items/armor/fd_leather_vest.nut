this.fd_leather_vest <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_leather_vest";
		this.m.Name = "Кожаный жилет";
		this.m.Description = "Толстая обработанная кожа поверх плотной стёганой подкладки. Крепкие ремни удерживают жилет на широком корпусе цверга.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.Variant = 13;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		// \\TODO [BALANCE] Характеристики брони фазы 03: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 150;
		this.m.Condition = 62;
		this.m.ConditionMax = 62;
		this.m.StaminaModifier = -8;
	}

	function updateVariant()
	{
		local variant = this.m.Variant < 10 ? "00" + this.m.Variant : (this.m.Variant < 100 ? "0" + this.m.Variant : "" + this.m.Variant);
		this.m.Sprite = "dp_body_" + variant;
		this.m.SpriteDamaged = "dp_body_" + variant + "_damaged";
		this.m.SpriteCorpse = "dp_body_" + variant + "_dead";
		this.m.IconLarge = "armor/dp_inventory_body_armor_" + variant + ".png";
		this.m.Icon = "armor/dp_icon_body_armor_" + variant + ".png";
	}

});
