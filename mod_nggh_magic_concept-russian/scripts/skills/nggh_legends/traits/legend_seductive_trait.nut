this.legend_seductive_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {
		Amount = 0.003
	},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.legend_seductive";
		this.m.Name = "Соблазнительный";
		this.m.Icon = "ui/traits/trait_seductive.png";
		this.m.Description = "Хотя многое можно взять на острие меча, некоторые вещи всегда будут сильнее холодной стали: взмах ресниц, встреча взглядов...";
		this.m.Excluded = [
			"trait.paranoid",
			"trait.cocky",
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
				id = 10,
				type = "text",
				icon = "ui/icons/asset_money.png",
				text = "[color=%positive%]+0.3%[/color] к торговле"
			},
		];
	}

	function getModifier()
	{
		return this.m.Amount;
	}

	function onAdded()
	{
		if (this.World.State.getPlayer() == null)
		{
			return;
		}

		this.World.State.getPlayer().calculateBarterMult();
	}

	function onRemoved()
	{
		if (this.World.State.getPlayer() == null)
		{
			return;
		}

		this.World.State.getPlayer().calculateBarterMult();
	}

});

