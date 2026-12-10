this.legend_noble_event_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.legend_noble_event";
		this.m.Name = "Дворянин";
		this.m.Icon = "ui/backgrounds/noble_02.png";
		this.m.BackgroundDescription = "Дворянин этого королевства, обученный фехтованию, но не отличающийся хорошей физической формой.";
		this.m.GoodEnding = "Тяга к приключениям никогда не покинет такого человека, как %name%. {Вместо того, чтобы вернуться к своей семье, он оставил отряд \'%companyname%\' и отправился на восток в поисках редких существ. Говорят, он вернулся в город с головой какой-то гигантской ящерицы, но вряд ли стоит этому верить. | \'%companyname%\' попрощались с ним, и он направился на запад - за моря, в невиданные земли. Неизвестно, где он сейчас, но вы уверены что он вернётся с интересными историями. | \'%companyname%\' попрощались с ним, но, вместо того, чтобы вернуться к своему знатному семейству, он направился на юг. Говорят, он сражался в великой междоусобной войне, убил вождя орков, поднялся на величайшую вершину этого мира и в данный момент пишет эпическую поэму о своих странствиях. | \'%companyname%\' попрощались со своим благородным братом, и, предпочтя скукоте придворной жизни путешествия и приключения, он направился на север. Говорят, сейчас он возглавляет экспедицию исследователей самых дальних уголков мира.}";
		this.m.BadEnding = "Попрощавшись с отрядом \'%companyname%\', %name% продолжил свои приключения вдали от их взоров. {Он направился на восток, надеясь обнаружить логово зеленокожих, и с тех пор о нём не было вестей. | Он направился на север, в снежные пустоши. Говорят, его видели неделю назад: он двигался на юг, был бледен и в походке его было больше уставшего шарканья, нежели когда-то бодрого шага. | Он направился на юг, в безжалостные топи. Говорят, в тумане появилось таинственное пламя, и он направился прямо к нему. Люди, которые были свидетелями этого, сказали, что он исчез в тумане и больше его никто не видел. | Он направился на запад и плавал по открытому морю. Несмотря на отсутствие опыта в мореплавании, он всё же решил, что роль капитана судна ему по плечу. Поговаривают, что обломки его корабля и останки мёртвых моряков прибивало к берегу в течение нескольких недель.}";
		this.m.HiringCost = 2000;
		this.m.DailyCost = 25;
		this.m.Excluded = [
			"trait.weasel",
			"trait.fear_beasts",
			"trait.clubfooted",
			"trait.irrational",
			"trait.hesitant",
			"trait.drunkard",
			"trait.fainthearted",
			"trait.craven",
			"trait.dastard",
			"trait.fragile",
			"trait.insecure",
			"trait.asthmatic",
			"trait.spartan",
			"trait.loyal",
			"trait.legend_double_tongued"
		];
		this.m.Faces = this.Const.Faces.AllWhiteMale;
		this.m.Hairs = this.Const.Hair.TidyMale;
		this.m.HairColors = this.Const.HairColors.Young;
		this.m.Beards = this.Const.Beards.All;

		this.m.Level = 2;
		this.m.BackgroundType = ::Nggh_MagicConcept.BackgroundType.Combat | ::Nggh_MagicConcept.BackgroundType.Noble | ::Nggh_MagicConcept.BackgroundType.Untalented;
		this.m.AlignmentMin = ::Nggh_MagicConcept.Alignment.Dreaded;
		this.m.AlignmentMax = ::Nggh_MagicConcept.Alignment.Saintly;
		this.m.Modifiers.Ammo = ::Nggh_MagicConcept.ResourceModifiers.Ammo[1];
		this.m.Modifiers.ArmorParts = ::Nggh_MagicConcept.ResourceModifiers.ArmorParts[1];
		this.m.Modifiers.Meds = ::Nggh_MagicConcept.ResourceModifiers.Meds[1];
		this.m.Modifiers.Stash = ::Nggh_MagicConcept.ResourceModifiers.Stash[2];
		this.m.Modifiers.Healing = ::Nggh_MagicConcept.ResourceModifiers.Healing[1];
		this.m.Modifiers.Injury = ::Nggh_MagicConcept.ResourceModifiers.Injury[1];
		this.m.Modifiers.Barter = ::Nggh_MagicConcept.ResourceModifiers.Barter[1];
		this.m.Modifiers.ToolConsumption = ::Nggh_MagicConcept.ResourceModifiers.ToolConsumption[1];
		this.m.Modifiers.Training = ::Nggh_MagicConcept.ResourceModifiers.Training[1];

		}



	function onBuildDescription()
	{
		return "{Мелкий дворянин | Третий в очереди на наследование | Молодой и нахальный дворянин | Опытный фехтовальщик}, %name% понял, что жизнь при дворе {наскучила ему | была недостаточно увлекательна, со всеми этими бесконечными уроками придворного этикета и изучением семейного древа вплоть до давно уже сгнивших корней | была бесполезной тратой лучших лет жизни | была и в половину не так увлекательна, как все эти увлекательные истории о приключениях, о славных битвах, об охоте на ужасающих чудовищ и прекрасных дам}. {Носить семейный герб с гордостью | С поддержкой своего брата | К разочарованию своей матери | Наконец, решив что-то изменить}, %name% отправился прочь из дома, чтобы {проявить себя | сделать себе имя | обрести славу на поле боя | проверить свои навыки в бою} и {прожить ту жизнь, о которой он мечтал, провожая взглядом с крепостной стены закатное солнце | увидеть все чудеса и диковинные места этого мира | отвоевать своё место под солнцем | получить рыцарский титул за свою доблесть | стать знаменитым, завоевать любовь всего мира | стать проклятьем этого мира - тем, чьим именем пугают детей перед сном по всему свету}.";
	}



	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				-10,
				-10
			],
			Bravery = [
				20,
				20
			],
			Stamina = [
				-10,
				-10
			],
			MeleeSkill = [
				10,
				10
			],
			RangedSkill = [
				-5,
				-5
			],
			MeleeDefense = [
				5,
				5
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				-5,
				-5
			]
		};
		return c;
	}

	function onAddEquipment()
	{
		local trait = ::new("scripts/skills/traits/disloyal_trait");
		this.getContainer().add(trait);
		if (trait.getContainer() != null)
			trait.addTitle();
		local talents = this.getContainer().getActor().getTalents();
		talents.resize(this.Const.Attributes.COUNT, 0);
		talents[this.Const.Attributes.Bravery] = 3;
		talents[this.Const.Attributes.MeleeSkill] = 2;
		this.getContainer().getActor().fillTalentValues();
		local items = this.getContainer().getActor().getItems();
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/noble_tunic"]
		]).roll()));
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/noble_headgear"],
			[1, "scripts/items/helmets/noble_headgear"],
			[1, "scripts/items/helmets/feathered_hat"],
			[1, "scripts/items/helmets/hood"]
		]).roll()));
		local r;
		r = this.Math.rand(1, 3);

		if (r <= 1)
		{
			items.equip(this.new("scripts/items/weapons/dagger"));
			items.equip(this.new("scripts/items/shields/buckler_shield"));
		}
		else if (r == 2)
		{
			items.equip(this.new("scripts/items/weapons/fencing_sword"));
			items.equip(this.new("scripts/items/shields/buckler_shield"));
		}
		else if (r == 3)
		{
			items.equip(this.new("scripts/items/weapons/rondel_dagger"));
		}
		else if (r == 4)
		{
			items.equip(this.new("scripts/items/weapons/estoc"));
		}
	}
});
