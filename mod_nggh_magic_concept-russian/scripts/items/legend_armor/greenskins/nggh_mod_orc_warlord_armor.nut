this.nggh_mod_orc_warlord_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.body.orc_warlord_armor";
		this.m.Name = "Боевой доспех вождя";
		this.m.Description = "Самодельная броня из частей доспехов его сильнейших жертв.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ::Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 600;
		this.m.ConditionMax = 600;
		this.m.StaminaModifier = -50;
		this.blockUpgrades();
	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_04_armor_01";
		this.m.SpriteDamaged = "bust_orc_04_armor_01_damaged";
		this.m.SpriteCorpse = "bust_orc_04_armor_01_dead";
		this.m.Icon = "armor/icon_orc_04_armor_01.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();
	}

	function getTooltip()
	{
		local result = this.armor.getTooltip();
		result.push({
			id = 10,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = "[color=" + ::Const.UI.Color.PositiveValue + "]+10%[/color] к решимости"
		});
		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.armor.onUpdateProperties(_properties);
		_properties.BraveryMult *= 1.1;
	}

});

