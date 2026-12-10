this.legend_heavy_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.legend_heavy";
		this.m.Name = "Тяжеловесный";
		this.m.Icon = "ui/traits/heavy_trait.png";
		this.m.Description = "Этот персонаж необычайно целеустремлён: его удары очень болезненны, но и более медленны.";
		this.m.Titles = [
			"Гора",
			"Бык",
			"Медведь",
			"Железный",
			"Гигант",
			"Башня",
			"Бык"
		];
		this.m.Excluded = [
			"trait.tiny",
			"trait.quick",
			"trait.fragile",
			"trait.legend_light"
		];
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "[color=%positive%]+10%[/color] к урону в ближнем бою"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "[color=%negative%]-20[/color] к инициативе"
			}
		];
	}

	function onUpdate( _properties )
	{
		_properties.MeleeDamageMult *= 1.1;
		_properties.Initiative -= 20;
	}

});

