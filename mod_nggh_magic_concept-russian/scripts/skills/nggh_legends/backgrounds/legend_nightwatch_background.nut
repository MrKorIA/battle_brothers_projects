this.legend_nightwatch_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_nightwatch";
		this.m.Name = "Ночной стражник";
		this.m.Icon = "ui/backgrounds/background_nightwatch.png";
		this.m.BackgroundDescription = "Ночные стражники — те немногие несчастные, которым выпало разнимать драки и поддерживать порядок в городе в самое тяжёлое время суток.";
		this.m.GoodEnding = "Служба во тьме пришлась %name% по душе: работа в отряде позволила освоить много полезных навыков. После ухода на покой бывший стражник присоединился к группе охотников на чудовищ, выслеживающих ночные ужасы. По последним сведениям, дела шли очень хорошо: обнаружить и изгнать альпа из деревни теперь не составляло никакого труда.";
		this.m.BadEnding = "После множества бессонных ночей и воспоминаний об ужасах, пережитых в отряде, %Name% вернулся в родную деревню и снова стал ночным стражником. К несчастью, несколько дней спустя его нашли мёртвым на посту: глаза закрыты, а лицо искажено ужасом. Ни один житель не слышал ночью никакого шума, но один сообщил, что видел в лунном свете удаляющуюся бледную фигуру.";
		this.m.HiringCost = 120;
		this.m.DailyCost = 10;
		this.m.Excluded = [
			"trait.weasel",
			"trait.fear_undead",
			"trait.hate_undead",
			"trait.night_blind",
			"trait.clubfooted",
			"trait.asthmatic",
			"trait.legend_unpredictable"
		];

		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;

		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.NeutralMax;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Saintly;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Lowborn;
		this.m.Modifiers.Scout = ::Nggh_MagicConcept.ResourceModifiers.Scout[2];
		this.m.Modifiers.Terrain = [
				0.0, // ?
				0.0, //ocean
				0.015,//plains
				0.0, //swamp
				0.01, //hills
				0.0, //forest
				0.0, //forest
				0.0, //forest_leaves
				0.0, //autumn_forest
				0.0, //mountains
				0.0, // ?
				0.015, //farmland
				0.0, // snow
				0.01, // badlands
				0.01, //highlands
				0.0, //stepps
				0.0, //ocean
				0.0, //desert
				0.0 //oasis
			];
		
	}

	//Default Male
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
		this.m.GoodEnding = "Служба во тьме пришлась %name% по душе: работа в отряде позволила освоить много полезных навыков. После ухода на покой бывшая стражница присоединилась к группе охотников на чудовищ, выслеживающих ночные ужасы. По последним сведениям, дела шли очень хорошо: обнаружить и изгнать альпа из деревни теперь не составляло никакого труда.";
		this.m.BadEnding = "После множества бессонных ночей и воспоминаний об ужасах, пережитых в отряде, %Name% вернулась в родную деревню и снова стала ночной стражницей. К несчастью, несколько дней спустя её нашли мёртвой на посту: глаза закрыты, а лицо искажено ужасом. Ни один житель не слышал ночью никакого шума, но один сообщил, что видел в лунном свете удаляющуюся бледную фигуру.";

	}

	function onBuildDescription()
	{
		if (this.isBackgroundType(::Nggh_MagicConcept.BackgroundType.Female))
		{
			return "{Никогда не боявшаяся ночи, %name% пошла по пути стражницы. | Бледная кожа и налитые кровью глаза придают %name% характерный облик ночной стражницы. | %name% носит на плече старый фонарь, прикреплённый к палке, и смотрит на вас с жутковатой улыбкой. | С её громоподобным голосом и острым зрением неудивительно, что %name% выбрали стражницей города %townname%. | %name% назначили на службу в наказание за сон среди дня, обрекая на тёмную и одинокую службу в местном ополчении. | %name% заставили стать ночной стражницей в наказание после обвинения в серии ночных краж в городе %townname%.} {Тихая ночная жизнь стала для %name% одиноким и тягостным испытанием. Она захотела большего, повесила фонарь на гвоздь и решила присоединиться к отряду странствующих наёмников. | Однажды она уснула в самый неподходящий момент, и двое детей были похищены прямо из своих домов. %name% любыми способами пыталась избежать наказания за эту оплошность. | После череды жутких ночных видений %name% поняла, что больше не может этого выносить, немедленно ушла со службы и начала искать новую работу.} {Служба ночной стражницей сделала её бледной и жилистой, но она всё ещё неплохой боец. | Учитывая все ужасы, что рыщут в темноте, %name% будет подходящим членом отряда. | %name% выглядит так, словно не спала несколько дней, но уверяет, что отдыхает достаточно и её необычный режим сна не станет проблемой. | Острые глаза %name% будут /очень/ полезны в ближайшие дни. Когда по ночам рядом бродят такие твари, иметь кого-то, кто сторожит ваш сон, — настоящее благословение.}";
		}
		else
		{
			return "{Никогда не боявшийся ночи, %name% пошёл по пути стражника. | Бледная кожа и налитые кровью глаза придают %name% характерный облик ночного стражника. | %name% носит на плече старый фонарь, прикреплённый к палке, и смотрит на вас с жутковатой улыбкой. | С его громоподобным голосом и острым зрением неудивительно, что %name% выбрали стражником города %townname%. | %name% назначили на службу в наказание за сон среди дня, обрекая на тёмную и одинокую службу в местном ополчении. | %name% заставили стать ночным стражником в наказание после обвинения в серии ночных краж в городе %townname%.} {Тихая ночная жизнь стала для %name% одиноким и тягостным испытанием. Он захотел большего, повесил фонарь на гвоздь и решил присоединиться к отряду странствующих наёмников. | Однажды он уснул в самый неподходящий момент, и двое детей были похищены прямо из своих домов. %name% любыми способами пытался избежать наказания за эту оплошность. | После череды жутких ночных видений %name% понял, что больше не может этого выносить, немедленно ушёл со службы и начал искать новую работу.} {Служба ночным стражником сделала его бледным и жилистым, но он всё ещё неплохой боец. | Учитывая все ужасы, что рыщут в темноте, %name% будет подходящим членом отряда. | %name% выглядит так, словно не спал несколько дней, но уверяет, что отдыхает достаточно и его необычный режим сна не станет проблемой. | Острые глаза %name% будут /очень/ полезны в ближайшие дни. Когда по ночам рядом бродят такие твари, иметь кого-то, кто сторожит ваш сон, — настоящее благословение.}";
		}

	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				4,
				8
			],
			Bravery = [
				6,
				8
			],
			Stamina = [
				8,
				12
			],
			MeleeSkill = [
				0,
				4
			],
			RangedSkill = [
				0,
				8
			],
			MeleeDefense = [
				0,
				0
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				0,
				0
			]
		};
		return c;
	}

	function onAdded() // always has night owl
	{
		if (this.m.IsNew)
			::Nggh_MagicConcept.grantSkill(this, "scripts/skills/traits/night_owl_trait");
		this.character_background.onAdded();
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/wooden_stick"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/hatchet"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/nggh_legends/weapons/legend_staff"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/nggh_legends/weapons/legend_dilapitated_sling"));
		}

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/sackcloth"],
			[1, "nggh_legends/linen_tunic", this.Math.rand(6, 7)]
		]).roll()));

		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/hood"],
			[2, "scripts/items/helmets/aketon_cap"]
		]).roll()));
	}
});

