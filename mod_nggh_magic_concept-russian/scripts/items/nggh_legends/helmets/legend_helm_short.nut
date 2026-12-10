this.legend_helm_short <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.legend_helm_short";
		this.m.Name = "Закрытый шлем с защитой шеи";
		this.m.Description = "Закрытый металлический шлем с пластиной для защиты шеи. Обеспечивает лучшую защиту ценой ухудшения дыхания.";
		this.m.ShowOnCharacter = true;
		this.m.HideCharacterHead = true;
		this.m.HideCorpseHead = true;
		this.m.HideHair = true;
		this.m.HideBeard = true;
		this.m.IsDroppedAsLoot = true;
		local variants = [
			1
		];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.Value = 3250;
		this.m.Condition = 330;
		this.m.ConditionMax = 330;
		this.m.StaminaModifier = -22;
		this.m.Vision = -2;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_helmet_04";
		this.m.SpriteDamaged = "bust_helmet_04_damaged";
		this.m.SpriteCorpse = "bust_helmet_04_dead";
		this.m.IconLarge = "helmets/inventory_helmet_04_short.png";
		this.m.Icon = "helmets/inventory_helmet_04_short.png";
	}

});

