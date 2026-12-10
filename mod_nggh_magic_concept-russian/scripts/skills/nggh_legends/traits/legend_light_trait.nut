this.legend_light_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.legend_light";
		this.m.Name = "Лёгкий";
		this.m.Icon = "ui/traits/light_trait.png";
		this.m.Description = "Этот персонаж необычайно лёгок: его удары не очень болезненны, зато чрезвычайно быстры.";
		this.m.Titles = [
			"Перо",
			"Кролик",
			"Молния"
		];
		this.m.Excluded = [
			"trait.fat",
			"trait.huge",
			"trait.strong",
			"trait.tough",
			"trait.brute",
			"trait.iron_jaw",
			"trait.hesitant",
			"trait.gluttonous",
			"trait.legend_heavy"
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
				text = "[color=%negative%]-10%[/color] к урону в ближнем бою"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/initiative.png",
				text = "[color=%positive%]+20[/color] к инициативе"
			}
		];
	}

	function onUpdate( _properties )
	{
		_properties.MeleeDamageMult *= 0.9;
		_properties.Initiative += 20;
	}

});

