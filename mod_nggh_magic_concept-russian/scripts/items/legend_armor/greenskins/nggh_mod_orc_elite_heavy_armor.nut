this.nggh_mod_orc_elite_heavy_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.orc_elite_heavy_armor";
		this.m.Name = "Окровавленный трофейный пластинчатый доспех";
		this.m.Description = "Самодельная броня из частей доспехов, собранных с полей битв. Окрашен в красный цвет запёкшейся кровью.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 550;
		this.m.ConditionMax = 550;
		this.m.StaminaModifier = -45;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_elite_armor_01";
		this.m.SpriteDamaged = "bust_orc_elite_armor_01_damaged";
		this.m.SpriteCorpse = "bust_orc_elite_armor_01_dead";
		this.m.Icon = "armor/icon_orc_elite_armor_01.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

