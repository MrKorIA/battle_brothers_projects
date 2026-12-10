this.nggh_mod_named_serpent_skin_legend_upgrade <- ::inherit("scripts/items/armor_upgrades/named/nggh_mod_named_armor_upgrade", {
	m = {
		DefaultName = "Накидка из змеиной кожи"
	},
	function create()
	{
		this.nggh_mod_named_armor_upgrade.create();
		this.m.ID = "legend_named_armor_upgrade.serpent_skin";
		this.m.Name = "Накидка из змеиной кожи";
		this.m.Description = "Накидка, сделанная из тонкой и блестящей чешуи пустынных змей, особенно устойчива к жаре и пламени.";
		this.m.ArmorDescription = "К этой броне была прикреплена накидка из змеиной кожи, что делает её более устойчивой к жаре и огню.";
		this.m.Icon = "armor_upgrades/named_upgrade_27.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = "armor_upgrades/icon_named_upgrade_27.png";
		this.m.OverlayIconLarge = "armor_upgrades/inventory_named_upgrade_27.png";
		this.m.SpriteFront = null;
		this.m.SpriteBack = "upgrade_27_back";
		this.m.SpriteDamagedFront = null;
		this.m.SpriteDamagedBack = "upgrade_27_back_damaged";
		this.m.SpriteCorpseFront = null;
		this.m.SpriteCorpseBack = "upgrade_27_back_dead";
		this.m.Value = 600;
		this.m.ConditionModifier = 25;
		this.m.ConditionModifier = 25;
		this.m.StaminaModifier = -1;
		this.randomizeValues();
	}

	function randomizeValues()
	{
		this.m.StaminaModifier = ::Math.min(0, this.m.StaminaModifier + ::Math.rand(0, 2));
		this.m.ConditionModifier = this.m.Condition;
	}

	function setName( _prefix = "" )
	{
		if (this.m.DefaultName.len() == 0)
		{
			this.m.Name = _prefix;
			return;
		}

		if (_prefix.len() == 0)
		{
			this.m.Name = this.m.DefaultName;
			return;
		}

		this.m.Name = _prefix + " " + this.m.DefaultName;
	}

	function getTooltip()
	{
		local result = this.nggh_mod_named_armor_upgrade.getTooltip();
		result.push({
			id = 15,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Снижает получаемый урон от огня и огнестрельного оружия на [color=" + ::Const.UI.Color.NegativeValue + "]33%[/color]"
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Снижает получаемый урон от огня и огнестрельного оружия на [color=" + ::Const.UI.Color.NegativeValue + "]33%[/color]"
		});
	}

	function onEquip()
	{
		this.nggh_mod_named_armor_upgrade.onEquip();
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getSkills().add(::new("scripts/skills/items/firearms_resistance_skill"));
	}

	function onUnequip()
	{
		local c = this.m.Armor.getContainer();

		if (!::MSU.isNull(c) && !::MSU.isNull(c.getActor()))
			c.getActor().getSkills().removeByID("items.firearms_resistance");
		
		this.nggh_mod_named_armor_upgrade.onUnequip();
	}
});
