this.legend_noble_2h <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_noble_2h";
		this.m.Name = "Воин";
		this.m.Icon = "ui/backgrounds/background_noble2h.png";
		this.m.HiringCost = 500;
		this.m.DailyCost = 35;
		this.m.DailyCostMult = 1.0;
		this.m.Excluded = [
			"trait.hate_undead",
			"trait.hate_beasts",
			"trait.hate_greenskins",
			"trait.legend_hate_nobles",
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
			"trait.dexterous",
			"trait.legend_double_tongued"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.RangedSkill,
			this.Const.Attributes.RangedDefense
		];
		this.m.BackgroundDescription = "Воинов дворянских домов вербуют из крестьян, а затем обучают владению двуручным оружием и ношению тяжёлых доспехов.";
		this.m.GoodEnding = "%name% поддерживал ваше дело с самого начала и разделил с вами отставку, покинув отряд вскоре после вас. Хотя он был простым крестьянином, он проявил себя в битве за битвой и постепенно стал таким надёжным и ценным другом, какого только можно найти в наёмном отряде.";
		this.m.BadEnding = "%name% поддерживал вас с самого начала и был столь же предан, сколь и талантлив. Он оставался с отрядом некоторое время, а затем отправился искать собственный путь. Недавно вы получили от наёмника письмо: он основал собственный отряд и отчаянно нуждался в помощи. К несчастью, письмо было датировано почти годом ранее. Когда вы навели справки о его отряде, выяснилось, что его полностью уничтожили в сражении между дворянами.";
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Raider;

		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Dreaded;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Saintly;
		this.m.Modifiers.ArmorParts = ::Nggh_MagicConcept.ResourceModifiers.ArmorParts[1];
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
			return "%name% угрюма и временами самоубийственно безрассудна, поэтому неудивительно, что она часто бросается в бой, вооружённая лишь большим двуручным оружием. {Одержимая жаждой убийства, она однажды на ваших глазах разрубила человека надвое — сверху вниз. | Говорят, однажды она разрубила орка-воина надвое, и его ноги так и остались стоять. | Эта женщина готова пренебречь собственной жизнью, лишь бы отнять чужую. | Она расцветает в гуще боя, где может размахивать оружием, почти не заботясь о безопасности и точности. | Говорят, она однажды победила в рыцарском турнире, но была вынуждена бежать после того, как переспала с женой наблюдавшего за турниром дворянина. | Эта женщина не убийца по ремеслу, хотя могла бы им стать. | Временами она кажется неудержимой, и вас радует, что она сражается на вашей стороне. | Однажды в приступе кровожадной ярости она насадила двух гоблинов на одну пику. | Она невероятно сильна: вы видели, как %name% убила человека просто обратным взмахом оружия.} Она будет пользоваться любым оружием, которое вы ей дадите, но %name% особенно тяготеет к тому, что способно превращать человеческое тело в ужасающие останки.";
		}
		else
		{
			return "%name% угрюм и временами самоубийственно безрассуден, поэтому неудивительно, что он часто бросается в бой, вооружённый лишь большим двуручным оружием. {Одержимый жаждой убийства, он однажды на ваших глазах разрубил человека надвое — сверху вниз. | Говорят, однажды он разрубил орка-воина надвое, и его ноги так и остались стоять. | Этот человек готов пренебречь собственной жизнью, лишь бы отнять чужую. | Он расцветает в гуще боя, где может размахивать оружием, почти не заботясь о безопасности и точности. | Говорят, он однажды победил в рыцарском турнире, но был вынужден бежать после того, как переспал с женой наблюдавшего за турниром дворянина. | Этот человек не убийца по ремеслу, хотя мог бы им стать. | Временами он кажется неудержимым, и вас радует, что он сражается на вашей стороне. | Однажды в приступе кровожадной ярости он насадил двух гоблинов на одну пику. | Он невероятно силён: вы видели, как %name% убил человека просто обратным взмахом оружия.} Он будет пользоваться любым оружием, которое вы ему дадите, но %name% особенно тяготеет к тому, что способно превращать человеческое тело в ужасающие останки.";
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
				10
			],
			Bravery = [
				5,
				5
			],
			Stamina = [
				5,
				5
			],
			MeleeSkill = [
				12,
				17
			],
			RangedSkill = [
				-5,
				-5
			],
			MeleeDefense = [
				3,
				6
			],
			RangedDefense = [
				2,
				4
			],
			Initiative = [
				-5,
				-10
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

		items.equip(this.new("scripts/items/nggh_legends/weapons/legend_infantry_axe"));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/padded_surcoat"],
			[2, "scripts/items/armor/basic_mail_shirt"],
			[1, "scripts/items/armor/gambeson"]
		]).roll()));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/nggh_legends/helmets/legend_enclave_vanilla_armet_01"],
			[10, "scripts/items/nggh_legends/helmets/legend_enclave_vanilla_skullcap_01"],
			[50, "scripts/items/helmets/greatsword_hat"]
		]).roll()));

	}
});
