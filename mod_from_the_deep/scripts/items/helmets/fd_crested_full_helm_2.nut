this.fd_crested_full_helm_2 <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.fd_crested_full_helm_2";
		this.m.Name = "Закрытый шлем с гребнем";
		this.m.Description = "Закрытый латный шлем с высоким гребнем, бордовым плюмажем и утолщёнными пластинами на затылке. Чуть прочнее обычного закрытого шлема с гребнем — и так же тяжёлый.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.HideCharacterHead = true;
		this.m.HideCorpseHead = true;
		this.m.HideHair = true;
		this.m.HideBeard = true;
		this.m.ReplaceSprite = true;
		this.m.Variant = 23;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] Характеристики шлема фазы 04: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 4150;
		this.m.Condition = 342;
		this.m.ConditionMax = 342;
		this.m.StaminaModifier = -24;
		this.m.Vision = -3;
	}

	function updateVariant()
	{
		local variant = this.m.Variant < 10 ? "00" + this.m.Variant : (this.m.Variant < 100 ? "0" + this.m.Variant : "" + this.m.Variant);
		this.m.Sprite = "dp_helmet_" + variant;
		this.m.SpriteDamaged = "dp_helmet_" + variant + "_damaged";
		this.m.SpriteCorpse = "dp_helmet_" + variant + "_dead";
		this.m.IconLarge = "";
		this.m.Icon = "helmets/dp_inventory_helmet_" + variant + ".png";
	}

});
