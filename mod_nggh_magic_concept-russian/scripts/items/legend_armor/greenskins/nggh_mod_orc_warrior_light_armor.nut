this.nggh_mod_orc_warrior_light_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.orc_warrior_light_armor";
		this.m.Name = "Трофейная чешуйчатая броня";
		this.m.Description = "Самодельная броня из частей доспехов, собранных с полей битв. Этот доспех считается лёгким для орка.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 300;
		this.m.ConditionMax = 300;
		this.m.StaminaModifier = -24;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_03_armor_01";
		this.m.SpriteDamaged = "bust_orc_03_armor_01_damaged";
		this.m.SpriteCorpse = "bust_orc_03_armor_01_dead";
		this.m.Icon = "armor/icon_orc_03_armor_01.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

