this.nggh_mod_orc_warrior_medium_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [2];
		this.m.Variant = 2;
		this.updateVariant();
		this.m.ID = "armor.body.orc_warrior_medium_armor";
		this.m.Name = "Трофейная усиленная кольчуга";
		this.m.Description = "Самодельный доспех из обрывков кольчуг, собранных с полей битв, обеспечивает достойную защиту.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 350;
		this.m.ConditionMax = 350;
		this.m.StaminaModifier = -26;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_03_armor_02";
		this.m.SpriteDamaged = "bust_orc_03_armor_02_damaged";
		this.m.SpriteCorpse = "bust_orc_03_armor_02_dead";
		this.m.Icon = "armor/icon_orc_03_armor_02.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

