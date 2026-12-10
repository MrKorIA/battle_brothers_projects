this.legend_conscript_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_conscript";
		this.m.Name = "Ополченец";
		this.m.Icon = "ui/backgrounds/background_conscript.png";
		this.m.BackgroundDescription = "Ополченцы лучше обучены и экипированы, чем северное ополчение, и составляют основу южного войска.";
		this.m.GoodEnding = "Кочевник %name% покинул отряд \'%companyname%\' через несколько месяцев после вас. По-видимому, он отправился на юг и теперь возглавляет так называемый \'Город на ногах\' — огромное сообщество людей, кочующих по пустыням. Говорят, это общество настолько богато и преуспевает, что визири опасаются, будто их собственный народ устремится туда.";
		this.m.BadEnding = "Вы узнали, что кочевник %name% покинул отряд в надежде найти новые просторы для кочевья. Видимо, ему пришло в голову отправиться далеко на север и устроиться среди тамошних варваров. Надо отдать ему должное: если не считать культуры, языка, религии, законов, тягот, конфликтов и внешности, образ жизни варваров и кочевников действительно похож. Кочевника зарезали почти сразу после того, как он вошёл в варварский лагерь, а его останки съели во время воинского обряда.";
		this.m.HiringCost = 300;
		this.m.DailyCost = 35;
		this.m.DailyCostMult = 1.0;
		this.m.Excluded = [
			"trait.legend_hate_nobles",
			"trait.huge",
			"trait.weasel",
			"trait.fear_greenskins",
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
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.insecure"
		];
		this.m.Titles = [
			"Ополченец"
		];
		this.m.Ethnicity = this.Math.rand(1, 2);
		if (this.m.Ethnicity == 1)
		{
			this.m.Bodies = this.Const.Bodies.SouthernMuscular;
			this.m.Faces = this.Const.Faces.SouthernMale;
			this.m.Hairs = this.Const.Hair.SouthernMale;
			this.m.HairColors = this.Const.HairColors.Southern;
		}
		else
		{
			this.m.Bodies = this.Const.Bodies.AfricanMale;
			this.m.Faces = this.Const.Faces.AfricanMale;
			this.m.Hairs = this.Const.Hair.SouthernMale;
			this.m.HairColors = this.Const.HairColors.African;
		}
		this.m.Beards = this.Const.Beards.Southern;
		this.m.BeardChance = 90;
		this.m.Names = this.Const.Strings.SouthernNames;
		this.m.LastNames = this.Const.Strings.SouthernNamesLast;
		this.m.Level = this.Math.rand(2, 4);
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat;
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[1];
		this.m.Modifiers.Training = ::Nggh_MagicConcept.ResourceModifiers.Training[2];
		this.m.Modifiers.Scout = ::Nggh_MagicConcept.ResourceModifiers.Scout[1];
		this.m.Modifiers.Terrain = [
				0.0, // ?
				0.0, //ocean
				0.05, //plains
				0.0, //swamp
				0.0, //hills
				0.0, //forest
				0.0, //forest
				0.0, //forest_leaves
				0.0, //autumn_forest
				0.0, //mountains
				0.0, // ?
				0.0, //farmland
				0.0, // snow
				0.0, // badlands
				0.0, //highlands
				0.1, //stepps
				0.0, //ocean
				0.1, //desert
				0.2 //oasis
			];
		
	}

	function onBuildDescription() //Male only // —
	{
		return "{Как и многие южане, %name% вырос в пустыне, но ему было суждено редко отлучаться от городских стен. | Родившись в военной семье, %name% с ранних лет продолжил традицию службы визирю. | Семья %name% давно обосновалась в этих краях — её члены просили милостыню, торговали и в конце концов своим трудом обеспечили детям достойную жизнь. | Кочевники постоянно странствуют, а такие ополченцы, как %name%, хотели приключений без долгих переходов. | %name% редко говорит о службе под знамёнами визиря, но у вас складывается впечатление, что большая часть его обязанностей была ему не по душе.} {Политика на юге устроена иначе, и %name% всегда обращается с вами с уважением и почтением — даже если вы подозреваете, что это неискренне. | Недавно %name% поссорился со своим командиром — причина была связана с мортирой, козой и полудюжиной вёдер риса. | %name% едва избежал казни, когда в его палатке нашли несколько бутылок вина. С тех пор жизнь ополченца перестала его привлекать. | %name% всегда носит с собой набор \'счастливых\' костей — судя по количеству вопросов о жалованье, удача пока ему не сопутствует. | После засады зеленокожих %name% выжил, спрятавшись в стволе мортиры и медленно прожариваясь на пустынной жаре, пока его не нашли и не отчитали за трусость.} {Растущие долги заставили его искать новый путь — либо скрыться от заимодавцев, либо заработать достаточно монет, чтобы выкупиться из беды. | Хотя %name% обучен и вымуштрован лучше других ополченцев, ему ещё есть над чем поработать — если только удастся оторвать его от бутылки. | Жизнь среди стали, пороха и палящего зноя кого угодно заставит захотеть перемен, и %name% намерен их добиться. | %name% подумывал некоторое время пожить с кочевниками, но мощь армии визиря, которую он увидел своими глазами, заставила его передумать и найти более законное занятие. | Хотя у него нет опыта профессионального солдата, %name% способен самостоятельно и с достоинством противостоять почти любой угрозе.}";
	}

	function updateAppearance()
	{
		local actor = this.getContainer().getActor();
		local tattoo_body = actor.getSprite("tattoo_body");

		if (tattoo_body.HasBrush)
		{
			local body = actor.getSprite("body");
			tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
		}
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				8,
				8
			],
			Bravery = [
				10,
				5
			],
			Stamina = [
				4,
				0
			],
			MeleeSkill = [
				7,
				10
			],
			RangedSkill = [
				0,
				5
			],
			MeleeDefense = [
				5,
				10
			],
			RangedDefense = [
				5,
				2
			],
			Initiative = [
				10,
				10
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/perks/perk_legend_throw_sand");
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(this.new("scripts/items/weapons/oriental/polemace"));
		}
		else if (r == 1)
		{
			items.equip(this.new("scripts/items/weapons/oriental/swordlance"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/oriental/nomad_mace"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/weapons/oriental/light_southern_mace"));
			items.equip(this.new("scripts/items/shields/oriental/southern_light_shield"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/weapons/oriental/firelance"));
		}

		items.equip(::new(::MSU.Class.WeightedContainer([
			[2, "scripts/items/armor/oriental/linothorax"],
			[1, "scripts/items/armor/oriental/southern_mail_shirt"]
		]).roll()));

		local helm = ::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/oriental/southern_head_wrap"],
			[1, "scripts/items/helmets/oriental/wrapped_southern_helmet"],
			[1, "scripts/items/helmets/oriental/spiked_skull_cap_with_mail"]
		]).roll());
		items.equip(helm);
	}

});
