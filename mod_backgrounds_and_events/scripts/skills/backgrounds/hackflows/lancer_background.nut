this.lancer_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.hackflows_lancer";
		this.m.Name = "Копейщик";
		this.m.Icon = "ui/backgrounds/background_lancer.png";
		this.m.BackgroundDescription = "Верные своему призванию, копейщики виртуозно владеют пиками и древковым оружием. Хотя им нет равных на рыцарских турнирах, в затяжном бою они заметно уступают в выносливости истинным рыцарям.";
        this.m.GoodEnding = "Копейщик %name% оставался в отряде \'%companyname%\' дольше, чем сам, вероятно, рассчитывал: привычки ристалища в настоящем бою пригодились не сразу, и первые месяцы он больше учился, чем учил. Зато потом, когда понял, что на войне нет ни зрителей, ни правил, ни заранее расписанных исходов, он стал настоящим бойцом, чья работа говорит сама за себя. Поговаривают, что после работы наёмником он вернулся на турнирное поле, но уже как распорядитель, а не как участник, - и что всякий раз, глядя, как молодые выбивают друг друга из седла, он морщится и уходит, не досмотрев до конца.";
        this.m.BadEnding = "Копейщик %name% покинул отряд \'%companyname%\' после первой же настоящей кампании - он-то думал, что война и есть то самое место, где его мастерство наконец заговорит в полную силу. Место оказалось другим: на войне древко имеет свойство ломаться в самый неподходящий момент, а против нескольких вооружённых людей мастерство одного человека значит куда меньше, чем на ристалище. В одной из стычек по дороге домой его сбили с ног - не соперник на ристалище, а обычный пехотинец с топором. Рассказывают, что перед смертью он успел удивиться: до последнего мгновения ждал, что противник сначала объявит свой выпад.";
		this.m.HiringCost = 30;
		this.m.DailyCost = 22;
		this.m.Excluded = [
			"trait.fear_beasts",
			"trait.fear_greenskins",
			"trait.fear_undead",
			"trait.ailing",
			"trait.asthmatic",
			"trait.bleeder",
			"trait.clubfooted",
			"trait.clumsy",
			"trait.craven",
			"trait.dastard",
			"trait.fragile",
			"trait.hesitant",
			"trait.impatient",
			"trait.insecure",
			"trait.irrational",
		];
		this.m.ExcludedTalents = [
			this.Const.Attributes.RangedSkill,
			this.Const.Attributes.RangedDefense
		];
		this.m.Titles = [
			"Копейщик",
			"Копье",
			"Турнирный боец",
			"Копейщик",
			"Дитя света",
			"Колун"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.IsCombatBackground = true;
		this.m.Level = this.Math.rand(2, 4);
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
				text = ::Reforged.Mod.Tooltips.parseString(_("Has the [Polearm Mastery|Perk+perk_mastery_polearm] [perk|Concept.Perk] permanently for free"))
			});
		}
		return ret;
	}

	function onBuildDescription()
	{
        return "{Получив особую воинскую выучку ещё в юности, %name% зарабатывал на жизнь копьём, объезжая турниры и раз за разом выбивая соперников из седла. | Оруженосец захудалого рыцаря, %name% годами оттачивал удар копьём на ристалище, пока однажды не превзошёл в мастерстве своего господина. | %name% с детства обучался владению копьём при дворе одного мелкого лорда, вечно мечтавшего о турнирной славе, которой ему самому было не суждено добиться, - и вскоре начал одерживать на турнирах победы, каких лорд не видел за всю свою жизнь. | Крестьянский сын, %name% каким-то чудом попался на глаза странствующему рыцарю и был взят в оруженосцы - редкая удача, которой он воспользовался сполна. | Не имея ни титула, ни родословной, %name% годами тренировался в одиночку, пока не набрался достаточно уверенности, чтобы выйти на ристалище наравне с настоящими рыцарями. | Младший сын в семье потомственных турнирных бойцов, %name% с пелёнок знал, с какого конца браться за копьё, и с юных лет собирал победы на малых деревенских ристалищах. | %name% служил в конной страже одного лорда, пока не обнаружил, что настоящие деньги приносит не караульная служба, а турнирное поле.} {Но со временем копейщик почувствовал, что слава турнирного ристалища пуста: тупые наконечники и расписанные заранее правила не оставляли места настоящей опасности. | Гибель соперника на, казалось бы, безобидном турнире заставила его задуматься: если смерть возможна и в игре по правилам, к чему тогда сами правила? | Победа за победой на ристалище перестала приносить радость - зрители аплодировали одинаково что мастерству, что счастливой случайности, и он устал притворяться, что видит разницу. | Обвинённый соперниками в нечестном преимуществе после слишком уверенной победы, он был отстранён от турниров - и решил, что честь его копья докажет себя там, где правила не имеют значения. | Раз за разом выбивая противников из седла, он так и не встретил на ристалище равного - и заскучал по-настоящему, желая наконец испытать себя всерьёз. | Тяжёлая рана, полученная не в честном поединке, а из-за подстроенной поломки турнирного копья соперника, отбила у него всякое доверие к рыцарским правилам чести. | Раненая гордость - вот что осталось после того, как некий заезжий чемпион с юга без труда выбил его из седла на глазах у всего города; с тех пор он ищет способ доказать себе, что тот бой был случайностью.} {Он держит копьё так, будто оно продолжение его собственной руки - расслабленно, но готовое сорваться с места в любой момент. | На пальцах его до сих пор заметны мозоли от многолетней турнирной выучки, хотя сама выучка эта, судя по всему, годится не только для показательных боёв. | Он с видимым сожалением поглядывает на своё копьё, будто оно заслуживает большего, чем очередной турнир с заранее известным исходом. | Он охотно рассказывает о своих турнирных победах, но каждый раз обрывает рассказ словами \'но это было ненастоящее\'. | В отличие от многих турнирных бойцов, он не боится крови - складывается ощущение, что он давно втайне мечтал увидеть её на своём копье. | Он двигается с уверенностью человека, который слишком долго побеждал понарошку и теперь горит желанием узнать, чего стоит его мастерство на самом деле.}";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [0, 0]
			Bravery = [10, 3]
			Stamina = [4, 8]
			MeleeSkill = [13, 10]
			RangedSkill = [0, 0]
			MeleeDefense = [2, 4]
			RangedDefense = [0, 4]
			Initiative = [5, 5]
		};
		return c;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		items.equip(this.new("scripts/items/weapons/fighting_spear"));
		items.addToBag(this.new("scripts/items/weapons/throwing_spear"));
		r = this.Math.rand(1, 100);

		if (r > 95)
		{
			items.equip(::XBE.helmet("sallet_helmet"));
		}
		else if (r > 70)
		{
			items.equip(::XBE.helmet("closed_mail_coif"));
		}
		else if (r > 30)
		{
			items.equip(::XBE.helmet("rusty_mail_coif"));
		}

		r = this.Math.rand(0, 2);

		if (r == 0)
		{
			items.equip(::XBE.armor("leather_lamellar"));
		}
		else if (r == 1)
		{
			items.equip(::XBE.armor("leather_scale_armor"));
		}
		else if (r == 2)
		{
			items.equip(::XBE.armor("gambeson"));
		}
	}

	function setupLegends()
	{
		this.m.BackgroundType = ::Const.BackgroundType.Combat;
		local levels = {ArmorParts = 1, Stash = 1, Training = 2};
		if ("BackgroundModifiers" in ::Legends) levels.Terrain <- "legend_horserider";
		::XBE.legendsModifiers(this, levels);
		// Legends 19's horserider script lacks the _background suffix ::XBE.legendsModifiers() looks for
		if (!("BackgroundModifiers" in ::Legends))
			this.m.Modifiers.Terrain = ::new("scripts/skills/backgrounds/legend_horserider").m.Modifiers.Terrain;
		this.m.PerkTreeDynamicMins.Weapon = 10;
		this.m.PerkTreeDynamic = ::XBE.perkTrees({
			Weapon = ["PolearmTree", "SpearTree", "ShieldTree", "MaceTree"],
			Defense = ["HeavyArmorTree", "MediumArmorTree"],
			Traits = ["TrainedTree", "InspirationalTree", "IntelligentTree", "FitTree"],
			Enemy = ["SwordmastersTree"],
			Class = [],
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
				"pgc.rf_weapon": [
					"pg.rf_polearm",
					"pg.rf_spear"
				],
				"pgc.rf_armor": [],
				"pgc.rf_fighting_style": []
			}
		});
	}

	function getPerkGroupCollectionMin( _collection )
	{
		switch (_collection.getID())
		{
			case "pgc.rf_weapon":
				return _collection.getMin() + 2;
		}
	}

	function getPerkGroupMultiplier( _groupID, _perkTree )
	{
		if (::Reforged.Skills.getPerkGroupMultiplier_MeleeOnly(_groupID, _perkTree) == 0)
			return 0;

		switch(_groupID)
		{
			case "pg.rf_cleaver":
			case "pg.rf_dagger":
			case "pg.rf_sword":
				return 0;
			case "pg.rf_throwing":
				return 0;

			case "pg.rf_agile":
				return 1.5;

			case "pg.rf_fast":
			case "pg.rf_unstoppable":
			case "pg.rf_vicious":
				return 2;

			case "pg.rf_vigorous":
				return 2.5;

			case "pg.special.rf_leadership":
				return 4;

			case "pg.rf_tactician":
				return 7.5;

			default:
				return this.character_background.getPerkGroupMultiplier(_groupID, _perkTree);
		}
	}

	function onBuildPerkTree()
	{
		local perkTree = this.getContainer().getActor().getPerkTree();
		if (perkTree.hasPerk("perk.rf_professional"))
		{
			perkTree.removePerk("perk.rf_professional");
		}
	}

	function onAdded()
	{
		if (this.m.IsNew && ("Reforged" in getroottable()))
		{
			this.getContainer().add(::Reforged.new("scripts/skills/perks/perk_mastery_polearm", function(o) {
				o.m.IsRefundable = false;
			}));
		}
		return this.character_background.onAdded();
	}
});

