this.nggh_mod_orc_berserker_medium_armor <- ::inherit("scripts/items/armor/armor", {
	m = {},
	function create()
	{
		this.armor.create();
		this.m.Variants = [2];
		this.m.Variant = 2;
		this.updateVariant();
		this.m.ID = "armor.body.orc_berserker_medium_armor";
		this.m.Name = "Костяной доспех";
		this.m.Description = "Доспех, сделанный из неизвестных костей. Ценный предмет, показывающий высокое положение его владельца в орде.";
		this.m.SlotType = ::Const.ItemSlot.Body;
		this.m.ShowOnCharacter = true;
		this.m.ImpactSound = ["sounds/enemies/skeleton_hurt_03.wav"];
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 125;
		this.m.ConditionMax = 125;
		this.m.StaminaModifier = -10;

	}

	function updateVariant()
	{
		this.m.Sprite = "bust_orc_02_armor_02";
		this.m.SpriteDamaged = "bust_orc_02_armor_02_damaged";
		this.m.SpriteCorpse = "bust_orc_02_armor_02_dead";
		this.m.Icon = "armor/icon_orc_02_armor_02.png";
		this.m.IconLarge = "armor/inventory_goblin_body_armor.png";
	}

	function onEquip()
	{
		this.armor.onEquip();
		this.m.IsDroppedAsLoot = ::Nggh_MagicConcept.isHexeOrigin();

		local c = this.getContainer();

		if (c != null && c.getActor() != null && !c.getActor().isNull())
			c.getActor().getFlags().add("berserker_armor");
	}

	function onUnequip()
	{
		local c = this.getContainer();

		if (c != null && c.getActor() != null && !c.getActor().isNull())
			c.getActor().getFlags().remove("berserker_armor");

		this.armor.onUnequip();
	}

	function getTooltip()
	{
		local result = this.armor.getTooltip();
		result.push({
			id = 10,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = "[color=" + ::Const.UI.Color.PositiveValue + "]+50[/color] к решимости"
		});

		local c = this.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
			return result;

		if (c.getActor().getFlags().has("berserker_helmet"))
			result.extend([
				{
					id = 11,
					type = "text",
					text = "[u][size=14]Накладывает эффект[/size][/u]"
				},
				{
					id = 12,
					type = "text",
					icon = "ui/icons/special.png",
					text = "Не может быть уменьшен до [color=" + ::Const.UI.Color.NegativeValue + "]" + ::Const.MoraleStateName[::Const.Orc.BerserkerArmorMoraleThreshold - 1] + "[/color] боевого духа, только [color=" + ::Const.UI.Color.PositiveValue + "]" + ::Const.MoraleStateName[::Const.Orc.BerserkerArmorMoraleThreshold] + "[/color]."
				}
			]);

		return result;
	}

	function onUpdateProperties ( _properties )
	{
		this.armor.onUpdateProperties(_properties);
		_properties.Bravery += 50;
	}

});

