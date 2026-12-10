this.legend_southern_cloth_headress <- ::inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.legend_southern_veil";
		this.m.Name = "Южный тканевый головной убор";
		this.m.Description = "Южный головной убор из складок мягкой ткани.";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
		this.m.ReplaceSprite = true;
		this.m.Variant = ::Math.rand(1, 7);
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorChainmailImpact;
		this.m.InventorySound = ::Const.Sound.ArmorChainmailImpact;
		this.m.Value = 50;
		this.m.Condition = 20;
		this.m.ConditionMax = 20;
		this.m.StaminaModifier = 0;
		this.m.Vision = 0;
	}

	function updateVariant()
	{
		local variant = this.m.Variant > 9 ? this.m.Variant : "0" + this.m.Variant;
		this.m.Sprite = "southern_cloth_headress_" + variant;
		this.m.SpriteDamaged = "southern_cloth_headress_" + variant + "_damaged";
		this.m.SpriteCorpse = "southern_cloth_headress_" + variant + "_dead";
		this.m.IconLarge = "";
		this.m.Icon = "helmets/inventory_southern_cloth_headress_" + variant + ".png";
	}
});
