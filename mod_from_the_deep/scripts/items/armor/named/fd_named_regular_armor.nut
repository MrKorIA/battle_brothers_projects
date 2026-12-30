this.fd_named_regular_armor <- this.inherit("scripts/items/armor/named/named_armor", {
	m = {},
	function create()
	{
		this.named_armor.create();
		this.m.ID = "armor.body.fd_named_regular_armor";
		this.m.Description = "Парадный панцирь регулярной гвардии, сработанный на заказ для полководцев и героев кланов. Он и прочнее, и легче обычного панциря — на такую работу казна кланов не скупилась ни в стали, ни в золоте.";
		this.m.NameList = [
			"Панцирь",
			"Заслон",
			"Доспех клана",
			"Панцирь тейга",
			"Нагрудник гвардии",
			"Страж бастиона",
			"Доспех горы"
		];
		this.m.Variant = 30;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] База именного доспеха боссов регуляров до randomizeValues, окончательная настройка в фазе 61.
		this.m.Value = 18000;
		this.m.Condition = 360;
		this.m.ConditionMax = 360;
		this.m.StaminaModifier = -38;
		this.randomizeValues();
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
