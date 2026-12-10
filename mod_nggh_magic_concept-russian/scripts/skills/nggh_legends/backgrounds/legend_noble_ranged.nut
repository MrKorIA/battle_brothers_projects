this.legend_noble_ranged <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_noble_ranged";
		this.m.Name = "Арбалетчик";
		this.m.Icon = "ui/backgrounds/background_nobleranged.png";
		this.m.HiringCost = 900;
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
			"trait.impatient",
			"trait.asthmatic",
			"trait.greedy",
			"trait.clubfooted",
			"trait.dumb",
			"trait.fragile",
			"trait.short_sighted",
			"trait.disloyal",
			"trait.drunkard",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.craven",
			"trait.dastard",
			"trait.insecure",
			"trait.hesitant",
			"trait.legend_double_tongued"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.Hitpoints,
			this.Const.Attributes.MeleeSkill,
			this.Const.Attributes.MeleeDefense
		];
		this.m.GoodEnding = "%name% поддерживал вас с самого начала и разделил с вами отставку, покинув отряд вскоре после вас. Но он ещё не завершил воинский путь и поступил на службу в другой отряд — свой собственный. Многому научившись под вашим руководством, он заставляет вас гордиться им, как родным сыном. По иронии судьбы, ему не нравится, когда вы видите в нём сына, а вы всегда отвечаете, что у вас в принципе не могло бы быть такого уродливого сына. Вы поддерживаете связь по сей день.";
		this.m.BadEnding = "%name% поддерживал вас с самого начала и был столь же предан, сколь и талантлив. Он оставался с отрядом некоторое время, а затем отправился искать собственный путь. Недавно вы получили от наёмника письмо: он основал собственный отряд и отчаянно нуждался в помощи. К несчастью, письмо было датировано почти годом ранее. Когда вы навели справки о его отряде, выяснилось, что его полностью уничтожили в сражении между дворянами.";
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;

		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Dreaded;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Saintly;
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat | ::Nggh_MagicConcept.BackgroundType.Ranger;
		this.m.Modifiers.Ammo = ::Nggh_MagicConcept.ResourceModifiers.Ammo[1];
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[2];
		this.m.Modifiers.Training = ::Nggh_MagicConcept.ResourceModifiers.Training[1];
		
	}

	//Default Male
	function setGender(_gender = -1)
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
			return "%name% — одна из самых талантливых женщин-стрелков, которых вы встречали в своих странствиях. {После того как она спасла вам жизнь, пустив стрелу в сердце предполагаемого убийцы, вы немедленно наняли её. | Найти эту женщину было легко: достаточно отыскать победительницу местного состязания по стрельбе. | Однажды она победила в состязании лучников, в котором участвовало более сотни человек со всех земель. | Говорят, она способна расщепить стрелу прямо в полёте. | Вы нашли её на ферме, где, как вам показалось, её талант стрелка пропадал зря. | Браконьерка, мастер луков, лучница — её умения всегда находили применение. Вы подозреваете, что она с готовностью приняла предложение стать наёмницей, просто чтобы сказать, что \'испробовала всё\'. | Однажды вы видели, как она выстрелила в Луну, хотя, возможно, это был какой-то трюк. | Эта умелая лучница однажды выпустила две стрелы одновременно и убила двух бежавших на неё разбойников.} Хотя %name% любит убивать издалека, в ближнем бою она тоже не новичок.";
		}
		else {
			return "%name% — один из самых талантливых стрелков, которых вы встречали в своих странствиях. {После того как он спас вам жизнь, пустив стрелу в сердце предполагаемого убийцы, вы немедленно наняли его. | Найти этого человека было легко: достаточно отыскать победителя местного состязания по стрельбе. | Однажды он победил в состязании лучников, в котором участвовало более сотни человек со всех земель. | Говорят, он способен расщепить стрелу прямо в полёте. | Вы нашли его на ферме, где, как вам показалось, его талант стрелка пропадал зря. | Браконьер, мастер луков, лучник — его умения всегда находили применение. Вы подозреваете, что он с готовностью принял предложение стать наёмником, просто чтобы сказать, что \'испробовал всё\'. | Однажды вы видели, как он выстрелил в Луну, хотя, возможно, это был какой-то трюк. | Этот умелый лучник однажды выпустил две стрелы одновременно и убил двух бежавших на него разбойников.} Хотя %name% любит убивать издалека, в ближнем бою он тоже не новичок.";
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
				-5,
				0
			],
			Bravery = [
				5,
				5
			],
			Stamina = [
				0,
				0
			],
			MeleeSkill = [
				3,
				6
			],
			RangedSkill = [
				23,
				20
			],
			MeleeDefense = [
				3,
				6
			],
			RangedDefense = [
				8,
				12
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
		local r;
		items.equip(::new(::MSU.Class.WeightedContainer([
			// [3, "scripts/items/helmets/hunters_hat"],
			[1, "scripts/items/helmets/aketon_cap"],
			[1, "scripts/items/helmets/open_leather_cap"]
		]).roll()));

		items.equip(this.new("scripts/items/weapons/light_crossbow"));
		items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		items.addToBag(this.new("scripts/items/weapons/knife"));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[2, "scripts/items/armor/padded_surcoat"],
			[1, "scripts/items/armor/basic_mail_shirt"]
		]).roll()));
	}

});
