this.nggh_mod_goblin_shaman_helmet <- ::inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.Variants = [1];
		this.m.Variant = 1;
		this.updateVariant();
		this.m.ID = "armor.head.goblin_shaman_helmet";
		this.m.Name = "Ритуальный головной убор";
		this.m.Description = "Церемониальный предмет для шамана";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ImpactSound = ::Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.m.ImpactSound;
		this.m.Condition = 75;
		this.m.ConditionMax = 75;
		this.m.StaminaModifier = -1;
		this.m.Value = 40;

	}

	function updateVariant()
	{
		this.m.Sprite = "bust_goblin_02_helmet_01";
		this.m.SpriteDamaged = "bust_goblin_02_helmet_01_damaged";
		this.m.SpriteCorpse = "bust_goblin_02_helmet_01_dead";
		this.m.Icon = "helmets/inventory_goblin_02_helmet_01.png";
	}

	function getLootLayers()
	{
		return [];
	}

	function onEquip()
	{
		this.helmet.onEquip();
		local c = this.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
			return;

		c.getActor().getFlags().add("shaman_helmet");

		if (!c.getActor().getFlags().has("shaman_armor"))
			return;

		local perk = ::new("scripts/skills/nggh_legends/perks/perk_legend_mind_over_body");
		perk.m.IsSerialized = false;
		this.addSkill(perk);
	}

	function onUnequip()
	{
		local c = this.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
			return;

		c.getActor().getFlags().remove("shaman_helmet");

		local perk = c.getActor().getSkills().getSkillByID("perk.legend_mind_over_body");

		if (perk != null && !perk.isSerialized())
			c.getActor().getSkills().remove(perk);

		this.helmet.onUnequip();
	}

	function getTooltip()
	{
		local result = this.helmet.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/bravery.png",
			text = "[color=" + ::Const.UI.Color.PositiveValue + "]+25[/color] к устойчивости при проверках боевого духа против эффектов страха, паники или контроля разума."
		});
		
		local c = this.getContainer();

		if (c == null || c.getActor() == null || c.getActor().isNull())
			return result;

		if (c.getActor().getFlags().has("shaman_armor"))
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
					text = "Даёт навык [color=" + ::Const.UI.Color.PositiveValue + "]" + ::Const.Strings.PerkName.LegendMindOverBody + "[/color]"
				}
			]);

		return result;
	}

	function onUpdateProperties( _properties )
	{
		this.helmet.onUpdateProperties(_properties);
		_properties.MoraleCheckBravery[::Const.MoraleCheckType.MentalAttack] += 25;
	}

});

