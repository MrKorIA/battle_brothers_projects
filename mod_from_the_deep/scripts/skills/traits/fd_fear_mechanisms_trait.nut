this.fd_fear_mechanisms_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.fd_fear_mechanisms";
		this.m.Name = "Боится механизмов";
		// \\TODO [DONE] Заменить временную ванильную иконку на иконку черты «Боится механизмов» (фаза 56A).
		this.m.Icon = "ui/traits/trait_icon_001.png";
		this.m.Description = "Шум шестерён, паровые клапаны и бездушный лязг стальных конструкций ослабляют волю этого персонажа при встрече с ними на поле боя.";
		this.m.Excluded = [
			"trait.fearless",
			"trait.brave",
			"trait.determined",
			"trait.cocky",
			"trait.bloodthirsty",
			"trait.fd_hate_mechanisms"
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
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]-10[/color] к решимости в битвах с механизмами"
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
			_properties.Bravery -= 10;
		}
	}

});
