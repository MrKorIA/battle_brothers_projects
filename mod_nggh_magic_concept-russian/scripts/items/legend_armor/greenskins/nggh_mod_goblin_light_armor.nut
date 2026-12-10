this.nggh_mod_goblin_light_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.goblin_light_armor";
		this.m.Name = "Гоблинская лёгкая чешуйчатая броня";
		this.m.Description = "Простой доспех из кожаных чешуек, довольно прочный и лёгкий.";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.m.StaminaModifier = -1;
		this.m.Value = 40;
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_goblin_01_armor_01";
		this.m.SpriteDamaged = "bust_goblin_01_armor_01_damaged";
		this.m.SpriteCorpse = "bust_goblin_01_armor_01_dead";
		this.m.Icon = "armor/icon_goblin_01_armor_01.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

