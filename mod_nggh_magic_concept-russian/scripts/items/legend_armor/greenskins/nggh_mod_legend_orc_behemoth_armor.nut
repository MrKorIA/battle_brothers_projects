this.nggh_mod_legend_orc_behemoth_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.legend_orc_behemoth_armor";
		this.m.Name = "Трофейная усиленная кольчуга";
		this.m.Description = "Огромные доспехи, созданные для чемпиона всех орков.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 300;
		this.m.ConditionMax = 300;
		this.m.StaminaModifier = -35;
		this.blockUpgrades();
	}

	function updateVariant()
	{
		this.m.Sprite = "legend_orc_behemoth_armour_01";
		this.m.SpriteDamaged = "legend_orc_behemoth_armour_01_damaged";
		this.m.SpriteCorpse = "legend_orc_behemoth_armour_01_dead";
		this.m.Icon = "armor/icon_legend_orc_behemoth_armour_01.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

