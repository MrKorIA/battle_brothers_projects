this.nggh_mod_legend_orc_behemoth_helmet <- ::inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.head.legend_orc_behemoth_helmet";
		this.m.Name = "Чудовищный шлем";
		this.m.Description = "Исполинский шлем для сурового, крутого чемпиона.";
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 300;
		this.m.ConditionMax = 300;
		this.m.StaminaModifier = -18;
		
	}

	function updateVariant()
	{
		this.m.Sprite = "legend_orc_behemoth_helmet_01";
		this.m.SpriteDamaged = "legend_orc_behemoth_helmet_01_damaged";
		this.m.SpriteCorpse = "legend_orc_behemoth_helmet_01_dead";
		this.m.Icon = "helmets/inventory_legend_orc_behemoth_helmet_01.png";
	}

	function onEquip()
	{
		this.helmet.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

});

