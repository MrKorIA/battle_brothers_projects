this.fd_named_marauder_armor <- this.inherit("scripts/items/armor/named/named_armor", {
	m = {},
	function create()
	{
		this.named_armor.create();
		this.m.ID = "armor.body.fd_named_marauder_armor";
		this.m.Description = "Тяжёлый панцирь из мастерской отступников, покрытый гравировкой и скреплённый особо прочными заклёпками. Такую броню носят вожаки мародёров и их лучшие бойцы.";
		this.m.NameList = [
			"Панцирь",
			"Заслон",
			"Нагрудник",
			"Панцирь отступников",
			"Доспех вожака",
			"Страж глубин",
			"Панцирь клана"
		];
		this.m.Variant = 27;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] База именного доспеха боссов отступников до randomizeValues, окончательная настройка в фазе 61.
		this.m.Value = 16000;
		this.m.Condition = 340;
		this.m.ConditionMax = 340;
		this.m.StaminaModifier = -40;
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
