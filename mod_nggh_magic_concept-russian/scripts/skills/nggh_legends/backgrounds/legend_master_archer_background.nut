this.legend_master_archer_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_master_archer";
		this.m.Name = "Мастер-лучник";
		this.m.Icon = "ui/backgrounds/background_master_archer.png";
		this.m.BackgroundDescription = "Мастера-лучники годами оттачивали своё мастерство на охоте, в состязаниях и на войне.";
		this.m.GoodEnding = "И хотя отряд \'%companyname%\' уверенно шёл к успеху, %name%, охотник, решил оставить войну позади. Он вернулся к тишине лесов и полей, бил оленей и мелкую дичь, не брезгая, увы, и охотой на человека. Вам хочется верить, что однажды он покончит с этим грязным промыслом. Насколько известно, сейчас у него всё хорошо: он купил участок земли и зарабатывает на жизнь, сопровождая дворян на охоте. ";
		this.m.BadEnding = "Когда отряд \'%companyname%\' развалился, %name%, охотник, вернулся к пушному промыслу, но и там неудачи не оставили его. Большая облава на кабана закончилась трагедией: матёрый секач пропорол нежный аристократический зад. Предчувствуя недоброе, старый вояка прикончил лорда, а заодно и его телохранителя, и растворился в лесах. Больше его никто никогда не видел.";
		this.m.HiringCost = 885;
		this.m.DailyCost = 32;
		this.m.Excluded = [
			"trait.fear_undead",
			"trait.fear_beasts",
			"trait.hate_beasts",
			"trait.night_blind",
			"trait.clubfooted",
			"trait.brute",
			"trait.short_sighted",
			"trait.fat",
			"trait.fragile",
			"trait.dumb",
			"trait.clumsy",
			"trait.gluttonous",
			"trait.asthmatic",
			"trait.craven",
			"trait.insecure",
			"trait.dastard"
		];
		this.m.Titles = [
			"Ищейка",
			"Меткий",
			"Лучник",
			"Расщепляющий стрелы",
			"Верный выстрел",
			"Один выстрел",
			"Орлиный глаз"
		];

		this.m.ExcludedTalents = [
			this.Const.Attributes.MeleeSkill,
			this.Const.Attributes.MeleeDefense
		];

		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.Untidy;

		this.m.Level = this.Math.rand(3, 6);
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat | ::Nggh_MagicConcept.BackgroundType.Ranger | ::Nggh_MagicConcept.BackgroundType.ExpertHunter;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Cruel;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Chivalrous;
		this.m.Modifiers.Ammo = ::Nggh_MagicConcept.ResourceModifiers.Ammo[3];
		this.m.Modifiers.Hunting = ::Nggh_MagicConcept.ResourceModifiers.Hunting[3];
		this.m.Modifiers.Fletching = ::Nggh_MagicConcept.ResourceModifiers.Fletching[3];
		this.m.Modifiers.Scout = ::Nggh_MagicConcept.ResourceModifiers.Scout[3];
		this.m.Modifiers.Terrain = [
				0.0, // ?
				0.0, //ocean
				0.0,//plains
				0.0, //swamp
				0.0, //hills
				0.25, //forest
				0.25, //forest
				0.25, //forest_leaves
				0.25, //autumn_forest
				0.0, //mountains
				0.0, // ?
				0.0, //farmland
				0.01, // snow
				0.01, // badlands
				0.01, //highlands
				0.0, //stepps
				0.0, //ocean
				0.0, //desert
				0.0 //oasis
			];

		
	}

	function setGender(_gender = -1)
	{
		if (_gender == -1) _gender = ::Math.rand(0, 1);

		if (_gender != 1) return;

		this.m.Faces = this.Const.Faces.AllWhiteFemale;
		this.m.Hairs = this.Const.Hair.AllFemale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.BeardChance = 0;
		this.m.Bodies = this.Const.Bodies.NorthernFemale;
		this.addBackgroundType(::Nggh_MagicConcept.BackgroundType.Female);
	}

	function onBuildDescription()
	{
		return "{Несмотря на то что %name% рос без отца, мать научила его стрельбе из лука и тому, как прокормить всю семью. | Родом из глухих предместий города %randomtown%, %name% большую часть жизни провёл в лесах, охотясь на диких зверей. | Однажды %name% решил на спор сбить выстрелом яблоко с головы свиньи, но промазал. Отобедав свининой, он обещал себе больше никогда не промахиваться. Если это не даст ему ещё кусочек сала, конечно. | В детстве %name% любил прогуляться по лесу. Когда на него напала бешеная лисица, он научился держать при себе лук. Когда чёртов орёл разодрал ему лицо, он научился стрелять из него.} {Раньше он служил егерем у местного дворянина. Но однажды лорд не вернулся с охоты на кабана... %name% тоже решил не возвращаться. | Всю свою жизнь охотник пытался избегать одной мысли: самая привлекательная дичь на свете - человек. | Засуха и лесные пожары разогнали всю живность в округе, заставив охотника искать новый источник дохода. | К сожалению, он не так хорошо готовит оленей, как стреляет в них. Ужин, состоящий из недоваренного мяса, отравил всю его семью. Понятно, почему теперь он ведёт себя столь безрассудно. | После очередной неудачной попытки сбыть мясо и шкуры, он откликнулся на предложение присоединиться к компании наёмников. | Войны вынудили дичь покинуть леса, а его - оставить своё ремесло охотника. Сейчас %name% ищет другую работу. | Когда его жена заболела, мясо, добываемое им, никак не могло ей помочь. Нуждаясь в кронах, чтобы оплатить лечение, он решил стать наёмником, вольным клинком - или, в его случае, вольным лучником.} {Меткий стрелок пригодится любому отряду. | Нельзя сказать, что %name% безупречен в своих навыках, но так или иначе - он профессиональный лучник. | %name% тут же демонстрирует свои умения: пускает одну стрелу высоко в небо, а вторым выстрелом сбивает её. Впечатляет. | Необходимо понимать, что %name% отличный стрелок - и только. Он не знает, с какой стороны держаться за меч. В буквальном смысле. | Охотник владеет луком, как птица крыльями, стрелы его точны, как слова проповедника.}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				0,
				0
			],
			Bravery = [
				0,
				5
			],
			Stamina = [
				5,
				7
			],
			MeleeSkill = [
				-5,
				-5
			],
			RangedSkill = [
				23,
				27
			],
			MeleeDefense = [
				-6,
				-3
			],
			RangedDefense = [
				6,
				10
			],
			Initiative = [
				8,
				14
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local actor = this.getContainer().getActor();
		local items = actor.getItems();
		local r;
		items.equip(this.new("scripts/items/weapons/war_bow"));
		items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.addToBag(this.new("scripts/items/weapons/knife"));
		}

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/padded_surcoat"],
			[1, "scripts/items/armor/thick_tunic"],
			[1, "scripts/items/armor/leather_tunic"]
		]).roll()));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/hood"]
			// [1, "scripts/items/helmets/hunters_hat"]
		]).roll()));

	}

});

