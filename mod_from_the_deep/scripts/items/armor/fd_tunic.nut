this.fd_tunic <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_tunic";
		this.m.Name = "Туника";
		this.m.Description = "Плотная тканевая туника с кантом по вороту и рукавам, подпоясанная кожаным ремнём. Повседневная одежда цвергов: от сильного удара не спасёт, но и движения почти не стесняет.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		local variants = [5, 6, 7, 8, 9, 10];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		// \\TODO [BALANCE] Характеристики брони фазы 03: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 120;
		this.m.Condition = 25;
		this.m.ConditionMax = 25;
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
