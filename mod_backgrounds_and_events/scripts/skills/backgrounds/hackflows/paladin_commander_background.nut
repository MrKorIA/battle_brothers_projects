this.paladin_commander_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.hackflows_paladin_commander";
		this.m.Name = "Паладин";
        this.m.Icon = "ui/backgrounds/background_paladin.png";
        this.m.BackgroundDescription = "Паладины - это живые легенды, чьи праведные свершения вошли в баллады. Редко встретишь столь грозного воина на пыльных дорогах, и ещё реже найдётся отряд, чья казна способна потянуть неподъёмный контракт.";
        this.m.GoodEnding = "Ходят слухи, что паладин %name% всё ещё жив - и это, пожалуй, лучшая новость, какую вы слышали за последние годы. Поговаривают, будто где-то далеко на севере он всё-таки нашёл ту самую добычу, с которой не смел встретиться в одиночку, и что после той схватки леса в округе на много дней затихли. Крестьяне в тех краях до сих пор ставят ему свечи в часовнях, хотя сам он не просил ни свечей, ни памяти - только тишины, в которой больше ничего не рычит.";
        this.m.BadEnding = "Поговаривают, что паладин %name% нашёл-таки то, что искал, - и что поход этот оказался последним. Крестьяне сложили о нём песню, в которой он побеждает, - так уж заведено: песни поют не о том, что было. Тела его так и не нашли; зато чудищ в тех краях заметно стало больше, и никто больше не приходит их выжигать.";
		this.m.HiringCost = 6000;
		this.m.DailyCost = 66;
		this.m.Excluded = [
			"trait.fear_beasts",
			"trait.fear_greenskins",
			"trait.fear_undead",
			"trait.ailing",
			"trait.asthmatic",
			"trait.bleeder",
			"trait.bloodthirsty",
			"trait.clubfooted",
			"trait.clumsy",
			"trait.cocky",
			"trait.craven",
			"trait.dastard",
			"trait.disloyal",
			"trait.dumb",
			"trait.fainthearted",
			"trait.fat",
			"trait.fragile",
			"trait.greedy",
			"trait.hesitant",
			"trait.impatient",
			"trait.insecure",
			"trait.irrational",
			"trait.superstitious",
			"trait.tiny",
			"trait.weasel"
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.Initiative,
			this.Const.Attributes.RangedSkill,
			this.Const.Attributes.RangedDefense
		];
		this.m.Titles = [
			"Герой",
			"Легенда",
			"Паладин",
			"Львиное сердце",
			"Справедливый",
			"Каратель",
			"Благословенный",
			"Героический",
			"Светлый",
			"Убийца тьмы",
			"Несущий свет",
			"Рыцарь"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Muscular;
		this.m.Level = this.Math.rand(5, 6);
		this.m.IsCombatBackground = true;
		if ("Legends" in getroottable()) this.setupLegends();
	}

	function getTooltip()
	{
		local ret = this.character_background.getTooltip();
		if ("Reforged" in getroottable()) {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString(_("Has the [Exude Confidence|Perk+perk_rf_exude_confidence] [perk|Concept.Perk] permanently for free"))
			});
		}
		return ret;
	}

	function onBuildDescription()
	{
        return "{Расхожая поговорка гласит: бывает два типа людей - добрые и могущественные. %name% - редкое исключение из этого правила, живое опровержение этой поговорки. Крестьяне славят его как героя, ведь где бы он ни появился, нападения чудовищ неизменно становятся реже, а потом и вовсе прекращаются. | Немногие могут похвастать тем, что сила и добродетель уживаются в одном человеке, и почти никто - тем, что обе они изо дня в день брошены на охоту за чудовищами. %name% - редкое исключение. | Там, где обычный наёмник ищет выгодный контракт, %name%, по слухам, ищет очередное логово чудовищ, которое стоит выжечь дотла.} {На ваш вопрос, зачем такому человеку вообще искать место в наёмном отряде, он лишь пожимает плечами: ему известны логова, с которыми даже ему не совладать в одиночку. | Он признаётся, что в одиночку выследил и истребил немало тварей, но кое-какие гнёзда чудовищ ему не по силам уничтожить без помощи умелых клинков. | По его словам, где-то на севере залегло чудовище настолько древнее и могучее, что попытка одолеть его в одиночку была бы не героизмом, а глупостью. | Он говорит, что предпочёл бы работать один, но некоторые твари водятся стаями, а стаю в одиночку не перебить, каким бы умелым бойцом ты ни был.} {А его баснословное жалование - всего лишь плата за участие в обычных сражениях в перерывах между охотой на чудовищ. | Заламывая цену, от которой большинство нанимателей поперхнулось бы элем, %name% невозмутимо поясняет: это плата лишь за обычную работу, а охоту на чудовищ он ведёт по велению души, а не кошелька. | %name% равнодушен к золоту, когда речь идёт о монстрах, но за прочие поручения назначает такую цену, что вы начинаете подозревать в нём скрытую жадность - или просто хорошее чувство юмора.}";
	}

	function onSetAppearance()
	{
		local actor = this.getContainer().getActor();
		local tattoo_body = actor.getSprite("tattoo_body");
		local tattoo_head = actor.getSprite("tattoo_head");

		if (this.Math.rand(1, 100) <= 25)
		{
			local body = actor.getSprite("body");
			tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
			tattoo_body.Visible = true;
		}

		if (this.Math.rand(1, 100) <= 25)
		{
			tattoo_head.setBrush("scar_02_head");
			tattoo_head.Visible = true;
		}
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
				14,
				20
			],
			Bravery = [
				15,
				23
			],
			Stamina = [
				14,
				18
			],
			MeleeSkill = [
				14,
				14
			],
			RangedSkill = [
				0,
				0
			],
			MeleeDefense = [
				8,
				8
			],
			RangedDefense = [
				-4,
				0
			],
			Initiative = [
				-8,
				0
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		items.equip(this.new("scripts/items/weapons/named/named_greatsword"));
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.equip(::XBE.armor("coat_of_plates"));
		}
		else if (r == 1)
		{
			items.equip(::XBE.armor("coat_of_scales"));
		}

		items.equip(::XBE.helmet("full_helm"));
	}

	function setupLegends()
	{
		this.m.BackgroundType = ::Const.BackgroundType.Combat | ::Const.BackgroundType.Crusader;
		::XBE.legendsModifiers(this, {ArmorParts = 2, Repair = 2, Salvage = 1, ToolConsumption = 1, Training = 3, Terrain = "paladin"});
		this.m.PerkTreeDynamicMins.Weapon = 10;
		this.m.PerkTreeDynamicMins.Traits = 9;
		this.m.PerkTreeDynamic = ::XBE.perkTrees({
			Weapon = ["SwordTree", "HammerTree", "MaceTree", "FlailTree", "ShieldTree"],
			Defense = ["HeavyArmorTree"],
			Traits = ["TrainedTree", "LargeTree", "SturdyTree", "FitTree", "IndestructibleTree", "MartyrTree"],
			Enemy = ["UndeadTree", "OccultTree"],
			Class = ["FaithClassTree"],
			Profession = [],
			Magic = []
		});
	}

	function createPerkTreeBlueprint()
	{
		return ::new(::DynamicPerks.Class.PerkTree).init({
			DynamicMap = {
				"pgc.rf_exclusive_1": [
					"pg.rf_soldier"
				],
				"pgc.rf_shared_1": [],
				"pgc.rf_weapon": [],
				"pgc.rf_armor": [
					"pg.rf_heavy_armor"
				],
				"pgc.rf_fighting_style": []
			}
		});
	}

	function getPerkGroupCollectionMin( _collection )
	{
		switch (_collection.getID())
		{
			case "pgc.rf_shared_1":
				return _collection.getMin() + 2;

			case "pgc.rf_weapon":
				return _collection.getMin() + 2;

			case "pgc.rf_fighting_style":
				return _collection.getMin() + 1;
		}
	}

	function getPerkGroupMultiplier( _groupID, _perkTree )
	{
		if (::Reforged.Skills.getPerkGroupMultiplier_MeleeOnly(_groupID, _perkTree) == 0)
			return 0;

		switch(_groupID)
		{
			case "pg.special.rf_back_to_basics":
			case "pg.special.rf_professional":
				return -1;

			case "pg.special.rf_leadership":
			case "pg.rf_tactician":
			case "pg.rf_vicious":
			case "pg.rf_dagger":
			case "pg.rf_polearm":
			case "pg.rf_light_armor":
				return 0;

			case "pg.rf_agile":
				return 0.5;

			case "pg.rf_fast":
				return 0.25;

			case "pg.rf_trained":
				return 4;

			case "pg.rf_tough":
				return 5;

			case "pg.rf_unstoppable":
				return 7;

			case "pg.rf_vigorous":
				return 8;

			default:
				return this.character_background.getPerkGroupMultiplier(_groupID, _perkTree);
		}
	}

	function onAdded()
	{
		if (this.m.IsNew && ("Reforged" in getroottable()))
		{
			this.getContainer().add(::Reforged.new("scripts/skills/perks/perk_rf_exude_confidence", function(o) {
				o.m.IsRefundable = false;
			}));
		}
		return this.character_background.onAdded();
	}
});

