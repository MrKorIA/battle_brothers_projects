this.fd_named_regular_helmet <- this.inherit("scripts/items/helmets/named/named_helmet", {
	m = {},
	function create()
	{
		this.named_helmet.create();
		this.m.ID = "armor.head.fd_named_regular_helmet";
		this.m.Description = "Закрытый шлем полководцев регулярной армии с синим плюмажем и красными стёклами смотровых щелей. Каждая пластина подогнана и скреплена на совесть — сработан для тех, кому отвечать за строй.";
		this.m.NameList = [
			"Шлем",
			"Топфхельм",
			"Бацинет",
			"Шлем гвардейца",
			"Гвардейский шлем",
			"Шлем клана",
			"Шлем мастера"
		];
		this.m.ShowOnCharacter = true;
		this.m.HideCharacterHead = true;
		this.m.HideCorpseHead = true;
		this.m.HideHair = true;
		this.m.HideBeard = true;
		this.m.ReplaceSprite = true;
		this.m.Variant = 27;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		// \\TODO [BALANCE] База именного шлема боссов регуляров до randomizeValues, окончательная настройка в фазе 61.
		this.m.Value = 12500;
		this.m.Condition = 335;
		this.m.ConditionMax = 335;
		this.m.StaminaModifier = -19;
		this.m.Vision = -2;
		this.randomizeValues();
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
