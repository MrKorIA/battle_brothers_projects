this.longbug_shell_upgrade <- this.inherit("scripts/items/armor_upgrades/armor_upgrade", {
	m = {},
	function create()
	{
		this.armor_upgrade.create();
		this.m.ID = "armor_upgrade.longbug_shell";
		this.m.Name = "Наплечники из пластины анкхега";
		this.m.Description = "Лёгкие и прочные хитиновые пластины анкхега. Дают отличную защиту при небольшой прибавке веса.";
		this.m.ArmorDescription = "К этой броне прикреплены хитиновые пластины анкхега, которые дают очень хорошую броню за небольшую плату весом.";
		this.m.Icon = "armor_upgrades/longbug_upgrade.png";
		this.m.IconLarge = this.m.Icon;
		this.m.OverlayIcon = "armor_upgrades/icon_upgrade_longbug.png";
		this.m.OverlayIconLarge = "armor_upgrades/inventory_upgrade_longbug.png";
		this.m.SpriteFront = null;
		this.m.SpriteBack = "longbug_upgrade_back";
		this.m.SpriteDamagedFront = null;
		this.m.SpriteDamagedBack = "longbug_upgrade_back_damaged";
		this.m.SpriteCorpseFront = null;
		this.m.SpriteCorpseBack = "longbug_upgrade_back_dead";
		this.m.ConditionModifier = 40;
		this.m.Value = 550;
		this.m.StaminaModifier = 1;
	}

	function getTooltip()
	{
		local result = this.armor_upgrade.getTooltip();
		result.push({
			id = 13,
			type = "text",
			icon = "ui/icons/armor_body.png",
			text = "[color=" + this.Const.UI.Color.PositiveValue + "]+40[/color] к прочности"
		});
		result.push({
			id = 14,
			type = "text",
			icon = "ui/icons/fatigue.png",
			text = "[color=" + this.Const.UI.Color.NegativeValue + "]-1[/color] к выносливости"
		});
		return result;
	}

});

