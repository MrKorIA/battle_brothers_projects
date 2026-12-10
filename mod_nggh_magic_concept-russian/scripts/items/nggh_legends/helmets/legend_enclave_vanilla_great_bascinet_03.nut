this.legend_enclave_vanilla_great_bascinet_03 <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.enclave_vanilla_great_bascinet_03";
		this.m.Name = "Большой басцинет с забралом";
		this.m.Description = "Большой басцинет из цельной охватывающей пластины, полностью закрывающей голову, шею и часть плеч. Для дополнительной защиты лица имеется забрало в форме свиного рыла.";
		this.m.ShowOnCharacter = true;
		this.m.HideCharacterHead = true;
		this.m.HideCorpseHead = true;
		this.m.HideHair = true;
		this.m.HideBeard = true;
		this.m.IsDroppedAsLoot = true;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.Value = 3200;
		this.m.Condition = 365;
		this.m.ConditionMax = 365;
		this.m.StaminaModifier = -26;
		this.m.Vision = -3;
	}

	function updateVariant()
	{
		this.m.Sprite = "enclave_vanilla_great_bascinet_03";
		this.m.SpriteDamaged = "enclave_vanilla_great_bascinet_03_damaged";
		this.m.SpriteCorpse = "enclave_vanilla_great_bascinet_03_dead";
		this.m.IconLarge = "";
		this.m.Icon = "helmets/inventory_enclave_vanilla_great_bascinet_03.png";
	}

});

