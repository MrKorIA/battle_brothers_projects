this.fd_adorned_coat_of_plates <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_adorned_coat_of_plates";
		this.m.Name = "Украшенный панцирь";
		this.m.Description = "Панцирь из отборной стали с гравированным узором и синим подбоем. Редкий случай, когда красота не обернулась лишним весом: он и легче, и прочнее боевого панциря.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		local variants = [25, 26];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] Характеристики брони фазы 03: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 11500;
		this.m.Condition = 365;
		this.m.ConditionMax = 365;
		this.m.StaminaModifier = -40;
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
