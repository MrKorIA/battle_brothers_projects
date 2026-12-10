this.nggh_mod_orc_warlord_helmet <- ::inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.head.orc_warlord_helmet";
		this.m.Name = "Боевой шлем военачальника";
		this.m.Description = "Плохо выкованный шлем, сделанный из частей доспехов, собранных с тел самых жестоких противников, с которыми сражался владелец этого шлема.";
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 500;
		this.m.ConditionMax = 500;
		this.m.StaminaModifier = -25;

	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_04_helmet_0" + this.m.Variant;
		this.m.SpriteDamaged = "bust_orc_04_helmet_0" + this.m.Variant + "_damaged";
		this.m.SpriteCorpse = "bust_orc_04_helmet_0" + this.m.Variant + "_dead";
		this.m.Icon = "helmets/inventory_orc_04_helmet_01.png";
	}

	function onEquip()
	{
		this.helmet.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

