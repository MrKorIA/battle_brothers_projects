this.fd_leather_armor_2 <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_leather_armor_2";
		this.m.Name = "Кожаный доспех";
		this.m.Description = "Жёсткий кожаный доспех из полос толстой кожи, нашитых внахлёст, с многослойными наплечниками. Его чаще других выбирают молодые воины кланов.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.Variant = 15;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		// \\TODO [BALANCE] Характеристики брони фазы 03: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 280;
		this.m.Condition = 90;
		this.m.ConditionMax = 90;
		this.m.StaminaModifier = -10;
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
