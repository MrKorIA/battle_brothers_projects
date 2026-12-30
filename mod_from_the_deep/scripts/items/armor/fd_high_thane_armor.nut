this.fd_high_thane_armor <- this.inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.fd_high_thane_armor";
		this.m.Name = "Доспех Верховного Тана";
		this.m.Description = "Панцирь Верховного Тана из лучшей стали горных мастерских, украшенный знаками кланов и позолотой. Под богатой отделкой скрываются тяжёлые стальные пластины — этот доспех сделан для боя, а не только для парада.";
		this.m.IsDroppedAsLoot = false;
		this.m.ShowOnCharacter = true;
		this.m.Variant = 29;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] Характеристики фиксированного боссового доспеха фазы 03, окончательная настройка в фазе 61.
		this.m.Value = 20000;
		this.m.Condition = 410;
		this.m.ConditionMax = 410;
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
