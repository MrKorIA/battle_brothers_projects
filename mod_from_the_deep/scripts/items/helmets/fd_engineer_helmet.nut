this.fd_engineer_helmet <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.fd_engineer_helmet";
		this.m.Name = "Шлем инженера";
		this.m.Description = "Кожаный подшлемник инженера с защитными очками от искр и каменной пыли. Лёгкая защита головы для тех, кто работает у горна и станка.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.HideHair = true;
		this.m.HideBeard = false;
		this.m.ReplaceSprite = true;
		local variants = [1, 2, 3];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.ClothEquip;
		// \\TODO [BALANCE] Характеристики шлема фазы 04: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 85;
		this.m.Condition = 38;
		this.m.ConditionMax = 38;
		this.m.StaminaModifier = -2;
		this.m.Vision = 0;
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
