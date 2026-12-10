this.nggh_mod_unhold_armor_heavy <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.ID = "armor.body.unhold_armor_heavy";
		this.m.Name = "Пластинчатая броня тролля";
		this.m.Description = "Грубая броня из металлических пластин для гигантского существа, очень прочная.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ImpactSound = ::Const.Sound.ArmorUnholdImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Value = 0;
		this.m.Condition = 400;
		this.m.ConditionMax = 400;
		this.m.StaminaModifier = -25;
		this.blockUpgrades();
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_armored_unhold_body_01";
		this.m.SpriteDamaged = "bust_armored_unhold_body_01";
		this.m.SpriteCorpse = "bust_armored_unhold_body_01_dead";
		this.m.Icon = "armor/icon_armored_unhold_body_01.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

