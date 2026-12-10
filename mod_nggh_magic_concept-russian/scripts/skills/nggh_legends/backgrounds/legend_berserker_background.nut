this.legend_berserker_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {
		Tattoo = 0
	},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_berserker";
		this.m.Name = "Берсерк";
		this.m.Icon = "ui/backgrounds/background_berserker.png";
		this.m.BackgroundDescription = "Берсерков с Севера боятся даже среди дикарей и варваров. Они невероятно выносливы и зачастую обезумели от чрезмерного употребления грибов, а по грубой силе почти равны оркам.";
		this.m.GoodEnding = "В то время как отряд \'%companyname%\' остановился в городе для отдыха, местная принцесса положила глаз на дикаря, что звался %name%. Он был тут же \'приобретён в собственность\' за целую гору золотых монет и вручен знатной леди. Недавно вы имели честь посетить своего боевого товарища: на званом ужине он восседал во главе королевского стола, непрестанно и насильно одаривая озадаченных дворян своим знатным оскалом, а также награждал их за терпение своей выдающейся мимикой, изображая всех и каждого из числа тех, кто имел счастье ужинать в таком приятном обществе. Его новоиспечённая и очень странная жена просто обожала своего сообразного мужа, а он отвечал ей взаимностью. Когда вы с ним попрощались, %name% снял со своей аристократической головы налитую свинцом традиций и стародавних событий золотую корону и протянул её вам. Вы с поклоном отметили, что короне не сыскать места надёжнее, чем голова бывшего дикаря, после чего тот пожал плечами и пошёл по своим делам, вращая корону вокруг пальца.";
		this.m.BadEnding = "Дикарь %name% некоторое время держался с постепенно разваливающимся отрядом \'%companyname%\', но однажды куда-то пропал. Отряд отправился в лес на его поиски и спустя какое-то время обнаружил что-то вроде примитивной записки: огромная куча крон рядом с нарисованными грязью членами отряда \'%companyname%\', которых обнимает крупный, но тощий - похожий на жердь - человек с глупой улыбкой. Также рядом в виде щедрого подношения лежал наполовину съеденный кролик.";
		this.m.HiringCost = 1000;
		this.m.DailyCost = 35;
		this.m.Excluded = [
			"trait.weasel",
			"trait.teamplayer",
			"trait.fear_beasts",
			"trait.hate_undead",
			"trait.paranoid",
			"trait.night_blind",
			"trait.ailing",
			"trait.clubfooted",
			"trait.fat",
			"trait.tiny",
			"trait.gluttonous",
			"trait.pessimist",
			"trait.optimist",
			"trait.short_sighted",
			"trait.dexterous",
			"trait.insecure",
			"trait.hesitant",
			"trait.asthmatic",
			"trait.greedy",
			"trait.fragile",
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.bright",
			"trait.cocky",
			"trait.dastard",
			"trait.drunkard",
			"trait.disloyal",
			"trait.loyal",
			"trait.legend_sureshot",
			"trait.legend_steady_hands",
			"trait.legend_predictable",
		];
		this.m.Titles = [
			"Берсерк",
			"Ульфхеднар",
			"Безумный",
			"Неудержимый",
			"Неистовый"
		];
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.WildMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.Wild;
		this.m.BeardChance = 100;
		this.m.Bodies = this.Const.Bodies.LegendTattos;
		this.m.Ethnicity = 0;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Cruel;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.NeutralMax;
		this.m.Level = this.Math.rand(2, 4);
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat | ::Nggh_MagicConcept.BackgroundType.Lowborn | ::Nggh_MagicConcept.BackgroundType.Outlaw | ::Nggh_MagicConcept.BackgroundType.Untalented;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Cruel;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Good;
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[1];
		this.m.Modifiers.Hunting = ::Nggh_MagicConcept.ResourceModifiers.Hunting[2];
		this.m.Modifiers.Scout = ::Nggh_MagicConcept.ResourceModifiers.Scout[2];
		this.m.Modifiers.Gathering = ::Nggh_MagicConcept.ResourceModifiers.Gather[1];
		this.m.Modifiers.Terrain = [
			0.0, // ?
			0.0, //ocean
			0.0,//plains
			0.025, //swamp
			0.025, //hills
			0.0, //forest
			0.0, //forest
			0.0, //forest_leaves
			0.0, //autumn_forest
			0.025, //mountains
			0.0, // ?
			0.0, //farmland
			0.025, // snow
			0.025, // badlands
			0.025, //highlands
			0.0, //stepps
			0.0, //ocean
			0.0, //desert
			0.0 //oasis
		];
		
	}

	function getTooltip ()
	{
		local ret = this.character_background.getTooltip();
		ret.push({
			id = 12,
			type = "text",
			icon = "ui/icons/regular_damage.png",
			text = "[color=%positive%]5%[/color] дополнительного урона для [color=#400080]Рукопашного боя[/color] и [color=#400080]Удушения[/color]"
		});
		return ret;
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill.getID() == "actives.legend_choke" || _skill.getID() == "actives.hand_to_hand")
		{
			_properties.DamageTotalMult *= 1.05;
		}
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

	}

	function onBuildDescription()
	{
		return "{Для некоторых дикая природа - это пристанище, островок безопасности в суматохе современного мира. | Говорят, каждый человек рождается дикарём, но лишь немногие находят в себе силы поступить правильно, не отворачиваясь от своей сути. | Цивилизация подобна опухоли, из поколения в поколение разрастающейся и усиливающейся с одной лишь целью - победить своего исконного врага, Мать-Природу. | Неудивительно, что в военное время многие ищут прибежища в дикой природе. | Некоторые люди бегут из города в город в поисках лучшей жизни. Другие же останавливаются где-то посередине: они исчезают в безмятежном спокойствии лесов.} {Когда-то %name% нашёл себе приют среди деревьев, но то дело прошлое. | Будучи одно время таинственной личностью для охотников - знаменитым Чёзамаскохреном, %name%, по столь же таинственным причинам, решает покинуть лоно природы и возвращается в сточные канавы цивилизации. | %name% обладает руками настоящего кузнеца, но создаётся ощущение, что вырос он в свинарнике. | Может несчастная любовь, а может просто война - что-то разбило его сердце, и последний десяток лет %name% провёл вдали от человечества. | Возможно, %name% - браконьер, осевший несчётное количество лет назад на \'своих\' охотничьих угодьях. | Его одеяние сшито настолько ладно и со знанием дела, что наводит на мысль о том, что %name% был портным или кожевником в прошлой жизни.} {Несмотря на языковой барьер между дикарём и остальными членами отряда, его желание драться всем ясно как божий день. Остаётся лишь надеяться, что его новое \'призвание\' - благородно, и за ним не скрываются какие-то тёмные мысли. | Его тело окольцовано вытатуированными красочными ритуальными знаками. Когда его спросили, почему он он желает присоединиться к группе наёмников, он гикнул и вычертил скрюченным пальцем в небе одно из изображений со своего тела. | На его и без того пёстром теле особо выделяются жемчужины его дикарской коллекции - раны, старые и новые: это не какие-то там царапины, а красноречивые свидетельства отчаянной борьбы за существование в диких землях. | Он постоянно задаётся вопросом, не станут ли преследовавшие его в лесах бедствия гнаться за ним снова. | Судя по его диким крикам, разносящимся по лагерю, сомнительно, чтобы он так уж сильно скучал по цивилизации. | Годы, проведённые в затворничестве, не стёрли у него память о том, что проклятые кроны могут сделать с человеком. Возникает вопрос: зачем же он тогда вернулся? | Этот дикарь настолько здоров, что смог бы одолеть и кабана... и, судя по опутавшей его тело паутине шрамов, вы не исключаете того, что он этим и занимался.}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				15,
				15
			],
			Bravery = [
				5,
				5
			],
			Stamina = [
				15,
				15
			],
			MeleeSkill = [
				20,
				20
			],
			RangedSkill = [
				-5,
				-5
			],
			MeleeDefense = [
				10,
				10
			],
			RangedDefense = [
				-5,
				-5
			],
			Initiative = [
				-5,
				-5
			]
		};
		return c;
	}

	function onSetAppearance()
	{
		local actor = this.getContainer().getActor();
		local dirt = actor.getSprite("dirt");
		dirt.Visible = true;
		this.m.Tattoo = this.Math.rand(0, 1);
		local tattoo_body = actor.getSprite("tattoo_body");
		local tattoo_head = actor.getSprite("tattoo_head");
		local body = actor.getSprite("body");
		tattoo_body.setBrush((this.m.Tattoo == 0 ? "warpaint_01_" : "scar_02_") +  body.getBrush().Name);
		tattoo_body.Visible = true;
		tattoo_head.setBrush(this.m.Tattoo == 0 ? "warpaint_01_head" : "scar_02_head");
		tattoo_head.Visible = true;
	}

	function updateAppearance()
	{
		local actor = this.getContainer().getActor();
		local tattoo_body = actor.getSprite("tattoo_body");

		if (tattoo_body.HasBrush)
		{
			local body = actor.getSprite("body");
			tattoo_body.setBrush((this.m.Tattoo == 0 ? "warpaint_01_" : "scar_02_") + body.getBrush().Name);
		}
	}

	function onAddEquipment()
	{
		local talents = this.getContainer().getActor().getTalents();
		talents.resize(this.Const.Attributes.COUNT, 0);
		talents[this.Const.Attributes.Hitpoints] = 3;
		 this.getContainer().getActor().fillTalentValues();

		local items = this.getContainer().getActor().getItems();
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/barbarians/hide_and_bone_armor"],
			[1, "scripts/items/armor/barbarians/rugged_scale_armor"],
			[1, "scripts/items/armor/barbarians/scrap_metal_armor"],
			[1, "scripts/items/armor/barbarians/reinforced_animal_hide_armor"],
			[1, "scripts/items/armor/barbarians/heavy_iron_armor"],
			[1, "scripts/items/armor/barbarians/heavy_iron_armor"],
			[1, "scripts/items/armor/barbarians/thick_plated_barbarian_armor"]
		]).roll()));
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/barbarians/closed_scrap_metal_helmet"],
			[1, "scripts/items/helmets/barbarians/crude_faceguard_helmet"],
			[1, "scripts/items/helmets/barbarians/crude_metal_helmet"],
			[1, "scripts/items/helmets/barbarians/leather_helmet"]
		]).roll()));
		local weapons = [
			"weapons/barbarians/skull_hammer",
			"weapons/barbarians/two_handed_spiked_mace",
			"weapons/barbarians/rusty_warblade",
			"weapons/barbarians/heavy_rusty_axe"
		];

		items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));

		this.getContainer().getActor().TherianthropeInfectionRandom();
	}

	function onSerialize( _out )
	{
		this.character_background.onSerialize(_out);
		_out.writeU8(this.m.Tattoo);
	}

	function onDeserialize( _in )
	{
		this.character_background.onDeserialize(_in);
		this.m.Tattoo = _in.readU8();
	}

});
