this.fd_engineer_apron <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_engineer_apron";
		this.m.Name = "Фартук инженера";
		this.m.Description = "Тяжёлый кожаный фартук инженера на клёпаных ремнях, с карманами для инструментов. Защищает от искр, острой стружки и случайных ударов — и у верстака, и в бою.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		local variants = [19, 20];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		// \\TODO [BALANCE] Характеристики брони фазы 03: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 110;
		this.m.Condition = 36;
		this.m.ConditionMax = 36;
		this.m.StaminaModifier = -2;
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
