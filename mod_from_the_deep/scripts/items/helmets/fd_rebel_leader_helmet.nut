this.fd_rebel_leader_helmet <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.fd_rebel_leader_helmet";
		this.m.Name = "Шлем главаря";
		this.m.Description = "Латный шлем с алым плюмажем на гребне и широкой смотровой полосой, в которой видны глаза носителя. Носится вместе с доспехом главаря мятежников.";
		this.m.IsDroppedAsLoot = false;
		this.m.ShowOnCharacter = true;
		this.m.HideCharacterHead = false;
		this.m.HideCorpseHead = false;
		this.m.HideHair = true;
		this.m.HideBeard = true;
		this.m.ReplaceSprite = true;
		this.m.Variant = 28;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] Характеристики фиксированного боссового шлема фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 9500;
		this.m.Condition = 360;
		this.m.ConditionMax = 360;
		this.m.StaminaModifier = -21;
		this.m.Vision = -2;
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
