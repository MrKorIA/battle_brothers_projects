this.legend_noble_shield <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_noble_shield";
		this.m.Name = "Пехотинец";
		this.m.Icon = "ui/backgrounds/background_nobleshield.png";
		this.m.HiringCost = 300;
		this.m.DailyCost = 35;
		this.m.DailyCostMult = 1.0;
		this.m.Excluded = [
			"trait.hate_undead",
			"trait.hate_beasts",
			"trait.hate_greenskins",
			"trait.legend_hate_nobles",
			"trait.huge",
			"trait.weasel",
			"trait.fear_undead",
			"trait.fear_beasts",
			"trait.fear_greenskins",
			"trait.legend_fear_nobles",
			"trait.paranoid",
			"trait.night_blind",
			"trait.ailing",
			"trait.impatient",
			"trait.asthmatic",
			"trait.greedy",
			"trait.dumb",
			"trait.clubfooted",
			"trait.drunkard",
			"trait.disloyal",
			"trait.tiny",
			"trait.fragile",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.dastard",
			"trait.insecure",
			"trait.legend_double_tongued"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.RangedSkill
		];
		this.m.GoodEnding = "%name% поддерживал вас с самого начала и разделил с вами отставку, покинув отряд вскоре после вас. Хотя он был простым крестьянином, он проявил себя в битве за битвой и постепенно стал таким надёжным и ценным другом, какого только можно найти в наёмном отряде.";
		this.m.BadEnding = "%name% поддерживал вас с самого начала и был столь же предан, сколь и талантлив. Он оставался с отрядом некоторое время, а затем отправился искать собственный путь. Недавно вы получили от наёмника письмо: он основал собственный отряд и отчаянно нуждался в помощи. К несчастью, письмо было датировано почти годом ранее. Когда вы навели справки о его отряде, выяснилось, что его полностью уничтожили в сражении между дворянами.";
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;

		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Dreaded;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Saintly;
		this.m.Modifiers.ArmorParts = ::Nggh_MagicConcept.ResourceModifiers.ArmorParts[1];
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[2];
		this.m.Modifiers.Injury = ::Nggh_MagicConcept.ResourceModifiers.Injury[1];
		this.m.Modifiers.Training = ::Nggh_MagicConcept.ResourceModifiers.Training[1];
		;
	}

	function setGender( _gender = -1 )
	{
		if (_gender == -1) _gender = ::Math.rand(0, 1);

		if (_gender != 1) return;

		this.m.Faces = this.Const.Faces.AllWhiteFemale;
		this.m.Hairs = this.Const.Hair.AllFemale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = null;
		this.m.BeardChance = 0;
		this.m.Bodies = this.Const.Bodies.NorthernFemale;
		this.addBackgroundType(::Nggh_MagicConcept.BackgroundType.Female);
		this.m.GoodEnding = "%name% поддерживала ваше дело с самого начала и разделила с вами отставку, покинув отряд вскоре после вас. Хотя она была простой крестьянкой, она проявила себя в битве за битвой и постепенно стала таким надёжным и ценным другом, какого только можно найти в наёмном отряде.";
		this.m.BadEnding = "%name% поддерживала ваше дело с самого начала и была столь же предана, сколь и талантлива. Она оставалась с отрядом некоторое время, а затем отправилась искать собственный путь. Недавно вы получили от наёмницы письмо: она основала собственный отряд и отчаянно нуждалась в помощи. К несчастью, письмо было датировано почти годом ранее. Когда вы навели справки о её отряде, выяснилось, что его полностью уничтожили в сражении между дворянами.";
	}



	function onBuildDescription()
	{
		if (this.isBackgroundType(::Nggh_MagicConcept.BackgroundType.Female))
		{
			return "%name% не отличается разговорчивостью, хотя у неё есть полное право похвастаться. {Она спасла жизнь многим членам отряда. | Однажды она уберегла вас от жуткой орочьей цепи. | Если бы не эта женщина, убийца прикончил бы местного дворянина в таверне. | Случайный выстрел из арбалета едва не лишил вас глаза — к счастью, щит %name% оказался на пути болта. | Однажды она столкнула двух человек с утёса, используя лишь щит и свои сильные ноги. | Она научилась сражаться у своего отца, бойца авангарда в Битве Многих Имён. | Пожертвовав фамильной реликвией — старым щитом из дерева и клёпаного железа, — она спасла жизнь местному дворянину. | Проявив очередной героизм, она вытащила пьяного капитана из горящей таверны. | Оказавшись перед ордой гоблинов, она щитом и силой пробила брешь в их строю, открыв остальному отряду путь, чтобы перебить всех врагов.} Быстрыми круговыми движениями и ударами щита эта женщина отражала самые разные смертельные опасности. Хотя она довольно молчалива, вы убедились, что место %name% в стене щитов совершенно незаменимо.";
		}
		else
		{
			return "%name% не отличается разговорчивостью, хотя у него есть полное право похвастаться. {Он спас жизнь многим членам отряда. | Однажды он уберёг вас от жуткой орочьей цепи. | Если бы не этот человек, убийца прикончил бы местного дворянина в таверне. | Случайный выстрел из арбалета едва не лишил вас глаза — к счастью, щит %name% оказался на пути болта. | Однажды он столкнул двух человек с утёса, используя лишь щит и свои сильные ноги. | Он научился сражаться у своего отца, бойца авангарда в Битве Многих Имён. | Пожертвовав фамильной реликвией — старым щитом из дерева и клёпаного железа, — он спас жизнь местному дворянину. | Проявив очередной героизм, он вытащил пьяного капитана из горящей таверны. | Оказавшись перед ордой гоблинов, он щитом и силой пробил брешь в их строю, открыв остальному отряду путь, чтобы перебить всех врагов.} Быстрыми круговыми движениями и ударами щита этот человек отражал самые разные смертельные опасности. Хотя он довольно молчалив, вы убедились, что место %name% в стене щитов совершенно незаменимо.";
		}
	}

	function onPrepareVariables( _vars )
	{
		_vars.extend(this.World.Assets.getFounderNames());
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				5,
				5
			],
			Bravery = [
				10,
				5
			],
			Stamina = [
				3,
				3
			],
			MeleeSkill = [
				10,
				10
			],
			RangedSkill = [
				-5,
				0
			],
			MeleeDefense = [
				5,
				10
			],
			RangedDefense = [
				5,
				5
			],
			Initiative = [
				-5,
				-5
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();
		local actor = this.getContainer().getActor();

		if (this.Math.rand(0, 3) == 3)
		{
			actor.setTitle(this.Const.Strings.SellswordTitles[this.Math.rand(0, this.Const.Strings.SellswordTitles.len() - 1)]);
		}
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();

		items.equip(this.new("scripts/items/weapons/militia_spear"));
		items.equip(this.new("scripts/items/shields/wooden_shield"));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/padded_surcoat"],
			[2, "scripts/items/armor/basic_mail_shirt"]
		]).roll()));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[10, "scripts/items/helmets/aketon_cap"],
			[10, "scripts/items/helmets/open_leather_cap"],
			[10, "scripts/items/helmets/kettle_hat"],
			[10, "scripts/items/helmets/padded_kettle_hat"],
			[10, "scripts/items/helmets/kettle_hat_with_mail"],
			[10, "scripts/items/helmets/mail_coif"],
			[1, "scripts/items/nggh_legends/helmets/legend_enclave_vanilla_armet_02"],
			[1, "scripts/items/nggh_legends/helmets/legend_enclave_vanilla_skullcap_01"]
		]).roll()));
	}
});
