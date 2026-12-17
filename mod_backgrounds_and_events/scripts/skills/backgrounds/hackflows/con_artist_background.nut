this.con_artist_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.hackflows_con_artist";
		this.m.Name = "Мошенник";
		this.m.Icon = "ui/backgrounds/background_con_artist.png";
		this.m.BackgroundDescription = "Мошенники зарабатывают обманом других людей. Те из них, кто достаточно смышлён, чтобы вовремя сделать ноги до прибытия городской стражи, часто скрываются в наёмных отрядах, чтобы начать всё с чистого листа.";
        this.m.GoodEnding = "Покинув отряд \'%companyname%\', мошенник %name% не пропал, а, напротив, неплохо устроился: выторговывает лишнюю монету и договаривается с теми, с кем честные люди говорить не умеют. Вы слышали, что он перестал бегать от своих кредиторов и даже понемногу им платит, ведь репутация в наёмном деле стоит дороже любых долгов. Впрочем, ходят слухи, что долги он выплачивает чужими деньгами. Жив ли он до сих пор и где именно - доподлинно неизвестно, и в этом, пожалуй, весь он.";
        this.m.BadEnding = "Покинув отряд \'%companyname%\', мошенник %name% прихватил с собой всё, что плохо лежало, а лежало плохо многое. Далее он пустился в бега и прятался по убежищам, в которых не оставался дольше месяца: слишком много людей по всей округе желало с ним поквитаться. Затем на {севере | юге | западе | востоке} нашли тело, которое опознали по перстню с крупным камнем. Камень, как водится, оказался поддельным, как и всё остальное, что у него было.";
		this.m.HiringCost = 90;
		this.m.DailyCost = 6;
		this.m.Excluded = [
			"trait.brute",
			"trait.clubfooted",
			"trait.clumsy",
			"trait.dumb",
			"trait.hesitant",
			"trait.insecure",
			"trait.loyal",
			"trait.spartan",
			"trait.teamplayer",
		];
		this.m.Titles = [
			"Мошенник",
			"Аферист",
			"Двуличный",
			"Обманщик",
			"Вор",
			"Неблагонадежный",
			"Плут",
			"Проныра"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.IsLowborn = true;
		if ("Legends" in getroottable()) this.setupLegends();
	}

	function onBuildDescription()
	{
        return "{%name% нервно косится на вас, стоит вам подойти ближе, и, не дав вам и слова сказать, выпаливает, что не должен вам ни монеты и что все сделки, которые он когда-либо заключал, были окончательными. | Завидев вас, %name% тут же вскидывает руки и клянётся, что тот золотой перстень был настоящим, а если и нет - то он тут совершенно ни при чём. | %name% испуганно пятится назад и бормочет что-то про недопонимание, хотя вы ещё даже не открыли рот. | Едва вы приближаетесь, %name% начинает частить оправданиями, путаясь в собственных словах быстрее, чем вы успеваете разобрать хоть одно из них. | %name% выдавливает нервную улыбку и уверяет, что та лошадь была абсолютно здорова, когда он её продавал - по крайней мере, выглядела вполне бодро.} {Как оказалось, этот проходимец скрывается от стольких людей и уже так долго, что вы на мгновение и сами всерьёз задумываетесь: а вдруг он и правда вам что-то должен? | Судя по тому, как нервно он озирается по сторонам, список желающих с ним поквитаться явно длиннее, чем список его удачных сделок. | Он явно принял вас за одного из своих многочисленных кредиторов - и, судя по всему, у него были все основания этого опасаться. | Похоже, недовольных его услугами накопилось столько, что он давно сбился со счёта, кто именно и за что должен с ним разобраться. | Вы ещё толком ничего не сказали, а он уже перечислил три разных города, откуда якобы бежал не по своей вине.} {В его глазах читается что-то опасное и отчаянное одновременно, и совершенно ясно, что он ищет отряд наёмников исключительно ради защиты. О его прошлом вам известно немного, но так ли уж это важно? | Взгляд у него затравленный, как у человека, которому давно надоело оглядываться через плечо - защита ему нужна позарез, и он этого не скрывает. | Отчаяние в его взгляде выдаёт человека, который слишком долго бегал в одиночку - большего о его прошлом знать, пожалуй, и не требуется.}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [0, 0]
			Bravery = [0, 0]
			Stamina = [0, 0]
			MeleeSkill = [4, 4]
			RangedSkill = [2, 2]
			MeleeDefense = [2, 2]
			RangedDefense = [2, 2]
			Initiative = [5, 5]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 4);

		if (r == 0)
		{
			items.equip(::XBE.armor("noble_tunic"));
		}
		else
		{
			items.equip(::XBE.armor("linen_tunic"));
		}

		r = this.Math.rand(0, 3);

		if (r == 0)
		{
			items.equip(::XBE.helmet("feathered_hat"));
		}
	}

	function setupLegends()
	{
		this.m.BackgroundType = ::Const.BackgroundType.Lowborn | ::Const.BackgroundType.Outlaw | ::Const.BackgroundType.Performing;
		::XBE.legendsModifiers(this, {Barter = 2, Scout = 1});
		this.m.PerkTreeDynamicMins.Defense = 1;
		this.m.PerkTreeDynamic = ::XBE.perkTrees({
			Weapon = ["DaggerTree", "SwordTree", "ThrowingTree", "CrossbowTree"],
			Defense = ["ClothArmorTree", "LightArmorTree"],
			Traits = ["DeviousTree", "FastTree", "AgileTree", "IntelligentTree"],
			Enemy = ["CivilizationTree"],
			Class = ["ConArtistTree"],
			Profession = ["BarterProfessionTree"],
			Magic = []
		});
	}

	function createPerkTreeBlueprint()
	{
		return ::new(::DynamicPerks.Class.PerkTree).init({
			DynamicMap = {
				"pgc.rf_exclusive_1": [
					"pg.rf_knave"
				],
				"pgc.rf_shared_1": [],
				"pgc.rf_weapon": [],
				"pgc.rf_armor": [],
				"pgc.rf_fighting_style": []
			}
		});
	}

	function getPerkGroupCollectionMin( _collection )
	{
		switch (_collection.getID())
		{
			case "pgc.rf_armor":
				return _collection.getMin() - 1;
		}
	}

	function getPerkGroupMultiplier( _groupID, _perkTree )
	{
		switch(_groupID)
		{
			case "pg.special.rf_leadership":
				return 0;

			case "pg.rf_agile":
				return 1.33;

			case "pg.rf_vicious":
				return 1.5;

			case "pg.rf_fast":
			case "pg.rf_tactician":
				return 2;

			default:
				return this.character_background.getPerkGroupMultiplier(_groupID, _perkTree);
		}
	}
});

