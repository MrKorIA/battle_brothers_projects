this.legend_necromancer_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_necromancer";
		this.m.Icon = "ui/backgrounds/background_necromancer_4.png";
		this.m.Name = "Некромант";
		this.m.HiringCost = 1000;
		this.m.DailyCost = 20;
		this.m.Excluded = [
			"trait.brave",
			"trait.athletic",
			"trait.brute",
			"trait.dexterous",
			"trait.eagle_eyes",
			"trait.fearless",
			"trait.huge",
			"trait.loyal",
			"trait.quick",
			"trait.swift",
			"trait.sure_footing",
			"trait.tough",
			"trait.disloyal",
			"trait.loyal"
		];
		this.m.Titles = [
			"Отвратительный",
			"Презренный",
			"Глумящийся над вдовами",
			"Повелитель плоти",
			"Танцующий с мёртвыми",
			"Кукловод"
		];
		this.m.Faces = this.Const.Faces.Necromancer;
		this.m.Hairs = this.Const.Hair.Vampire;
		this.m.HairColors = this.Const.HairColors.Zombie;
		this.m.Beards = this.Const.Beards.Raider;

		this.m.Level = 1;
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Untalented | ::Nggh_MagicConcept.BackgroundType.Outlaw;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Dreaded;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Merciless;
		this.m.Modifiers.Meds = ::Nggh_MagicConcept.ResourceModifiers.Meds[3];
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[1];
		this.m.Modifiers.Healing = ::Nggh_MagicConcept.ResourceModifiers.Healing[2];
		this.m.Modifiers.Injury = ::Nggh_MagicConcept.ResourceModifiers.Injury[2];
		this.m.Modifiers.MedConsumption = ::Nggh_MagicConcept.ResourceModifiers.MedConsumption[3];
		
	}



	function onBuildDescription()
	{
		return "{В странных чёрных одеждах %name% больше похож на посланника тьмы, чем на человека из плоти и крови. | %name% — странный тип с сутулой осанкой, словно его давит потустороннее знание. | Лицо %name% надёжно скрыто во мраке капюшона, и лишь полумесяц жёлтых зубов выдаёт, что внутри находится человек. | О %name% известно немного, но за ним следуют странные слухи о колдовстве и тёмных искусствах. | Где бы ни начинали загадочно дохнуть животные, там непременно появляется %name%. | Броши на плаще %name% словно кружатся и танцуют, как полночь в кувшине. | Руки %name% можно увидеть редко: они появляются лишь затем, чтобы выразить чувства лица, скрытого глубоко в капюшоне. | Глаза %name% в один день можно принять за кошачьи, а на следующий — за глаза слепца.} {О том, откуда он прибыл, почти ничего не известно. | Его родина остаётся загадкой для большинства. | Говорят, он уходил далеко в северные предгорья и вернулся с знаниями, которыми не делится. | Он утверждает, что тёмные искусства — его наследие, во всяком случае, так себя подаёт. | Прошлое этого человека скрыто от всех. Может, оно просто неинтересно, а может, всё как раз наоборот. | Один слух гласит, что он странствовал по стране как фокусник. | Вокруг него вьются слухи о магии, хотя недоверчивых скептиков это едва ли впечатляет. | Одни говорят, что он мошенник, другие — что чародей. Вы не знаете, какой вариант предпочесть. | Учитывая слухи о возвращении тёмных искусств, его заявления о владении магией вполне могут оказаться правдой. | Говорят, на завтрак он ест жаб, а на ужин — чёрных кошек.} {Вы задаёте %name% множество вопросов, но после нескольких взмахов руки и кивков понимаете, что забыли его ответы. Или вы вообще не задавали вопросов? | %name% достаёт из рукава голубя. Старый трюк никого не впечатляет, пока птица не поворачивает в воздухе и не возвращается к нему вороном. | %name% показал, что умеет выпускать дым изо рта. Это не огонь, но уже близко, и люди начинают переговариваться шёпотом. | %name% заставляет золотую монету парить в воздухе. Поразительное зрелище, после которого он слишком устаёт, чтобы повторить трюк. | Предсказывать погоду пытаются многие, но %name% необычайно точен в своих прогнозах. | %name% предлагает погадать вам по ладони. Вы отказываетесь. Его присутствие — уже достаточно близкий контакт для вас. | %name% утверждает, что звёзды — это карта пути в иной мир. Похоже, он много знает о небесах. | %name% говорит, что небеса на самом деле являются бесконечными потоками существ, длящимися целые эпохи. Какая нелепость! | %name% указывает на одну из звёзд и словно намекает, что прибыл именно оттуда. Вы не просите уточнить.}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				15,
				20
			],
			Bravery = [
				-10,
				-5
			],
			Stamina = [
				5,
				5
			],
			MeleeSkill = [
				5,
				10
			],
			RangedSkill = [
				-5,
				-5
			],
			MeleeDefense = [
				-5,
				-5
			],
			RangedDefense = [
				-10,
				-5
			],
			Initiative = [
				10,
				10
			]
		};
		return c;
	}


	function onAddEquipment()
	{
		local talents = this.getContainer().getActor().getTalents();
		talents.resize(this.Const.Attributes.COUNT, 0);
		talents[this.Const.Attributes.Fatigue] = 2;
		talents[this.Const.Attributes.Hitpoints] = 3;
		this.getContainer().getActor().fillTalentValues();
		local items = this.getContainer().getActor().getItems();
		local helmScript = ::MSU.Class.WeightedContainer([
			[1, false],
			[1, "scripts/items/helmets/witchhunter_hat"],
			[1, "scripts/items/helmets/dark_cowl"]
		]).roll();
		if (helmScript != false)
			items.equip(::new(helmScript));
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/thick_dark_tunic"]
		]).roll()));
		items.equip(this.new("scripts/items/nggh_legends/weapons/legend_grisly_scythe"));
		local stash = this.World.Assets.getStash()
	}
});
