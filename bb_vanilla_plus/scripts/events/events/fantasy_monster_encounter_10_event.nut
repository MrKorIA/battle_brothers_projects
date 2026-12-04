this.fantasy_monster_encounter_10_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_10_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_78.png[/img]{В лагерь прибывает человек в роскошных одеждах в сопровождении вооружённой охраны. Наёмники хватаются за оружие, но гость останавливает своих людей жестом и говорит со спокойным достоинством.\n\nОн называет себя отпрыском королевского рода и предлагает стать покровителем отряда. Взамен просит принять его в ваши ряды: он хочет на собственной шкуре узнать, как живут наёмники.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Добро пожаловать, ваше высочество.",
					function getResult( _event )
					{
						return "B";
					}
				},
				{
					Text = "Мы отказываемся, ваше высочество.",
					function getResult( _event )
					{
						return "C";
					}
				}
			],
			function start( _event )
			{
			}
		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_78.png[/img]{Когда вы соглашаетесь, вперёд выходит предводитель охраны. Он сурово предупреждает, что будет следить за отрядом и не простит вам, если хоть волосок упадёт с головы его господина. Затем охрана покидает лагерь.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Жизнь наёмника покажется вам нелёгкой, ваше высочество.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local roster = this.World.getPlayerRoster();
				local xxlonexx = roster.create("scripts/entity/tactical/player");
				xxlonexx.setStartValuesEx([
					"xxheroroyal_background"
				]);
				xxlonexx.m.HireTime = this.Time.getVirtualTimeF();
				xxlonexx.m.PerkPoints = 1;
				xxlonexx.m.LevelUps = 1;
				xxlonexx.m.Level = 2;
				xxlonexx.m.Talents = [];
				xxlonexx.m.Attributes = [];
				local talents = xxlonexx.getTalents();
				talents.resize(this.Const.Attributes.COUNT, 0);
//				talents[this.Const.Attributes.Hitpoints] = 3;
//				talents[this.Const.Attributes.Bravery] = 3;
//				talents[this.Const.Attributes.Fatigue] = 3;
				talents[this.Const.Attributes.MeleeSkill] = 3;
//				talents[this.Const.Attributes.RangedSkill] = 3;
				talents[this.Const.Attributes.MeleeDefense] = 3;
//				talents[this.Const.Attributes.RangedDefense] = 3;
				talents[this.Const.Attributes.Initiative] = 3;
				xxlonexx.fillAttributeLevelUpValues(this.Const.XP.MaxLevelWithPerkpoints - 1);
				this.Characters.push(xxlonexx.getImagePath());
				return 0;
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_78.png[/img]{Охранники возмущённо хватаются за рукояти, но их господин останавливает их широкой улыбкой.%SPEECH_ON%Очень жаль. Я надеялся сделать вас своими людьми. Что ж, может, ещё встретимся друзьями, а не врагами, господа наёмники.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Прощайте, ваше высочество.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 100)
		{
			return;
		}

		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax())
		{
			return;
		}
		local brothers = this.World.getPlayerRoster().getAll();
		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.xxheroroyal")
			{
				return;
				break;
			}
		}
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});

