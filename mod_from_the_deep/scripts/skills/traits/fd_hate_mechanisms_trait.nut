this.fd_hate_mechanisms_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.fd_hate_mechanisms";
		this.m.Name = "Ненавидит механизмы";
		// \\TODO [DONE] Заменить временную ванильную иконку на иконку черты «Ненавидит механизмы» (фаза 56A).
		this.m.Icon = "ui/traits/trait_icon_002.png";
		this.m.Description = "Встреча с холодными стальными машинами вызывает у этого бойца не страх, а яростную ненависть, которую он обращает в боевой дух.";
		this.m.Excluded = [
			"trait.weasel",
			"trait.craven",
			"trait.dastard",
			"trait.fainthearted",
			"trait.fd_fear_mechanisms"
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
				icon = "ui/icons/bravery.png",
				text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10[/color] к решимости в битвах с механизмами"
			}
		];
	}

	function onUpdate( _properties )
	{
		if (this.getContainer() == null)
		{
			return;
		}

		local actor = this.getContainer().getActor();
		if (::FromTheDeep.Zwerg.isMechanism(actor))
		{
			return;
		}

		if (::FromTheDeep.Zwerg.hasMechanismEnemy(actor))
		{
			_properties.Bravery += 10;
		}
	}

});
