this.fantasy_monster_encounter_12_event <- this.inherit("scripts/events/event", {
	m = {
		Title1 = "Воин",
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_12_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_26.png[/img]{У наёмников и искателей приключений за плечами часто водится такое, о чём в приличном обществе не рассказывают. За привалом один из братьев делится историей своей жизни. Вы слушаете, позабыв про еду, и лишь стук котелка возвращает вас к действительности. | За беседой с одним из наёмников вы незаметно для себя разговорились о его прошлом. Он спокойно рассказывает, чем занимался до того, как взялся за меч. Закончив, он смотрит прямо на вас.%SPEECH_ON%Давно я ни с кем так не разговаривал. Спасибо, что выслушал, босс.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Это была интересная история.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.HedgeKnight1.improveMood(1, "Чувствует себя лучше");
				_event.m.HedgeKnight1.getFlags().add("PastDone");
				local back_type = [
					"Крестьянин",
					"Вор исподнего",
					"Запойный рукоблуд",
					"Покоритель вдов",
					"Козлиный любовник",
					"Знаток мочи",
					"Собиратель заразы",
					"Девственный чародей",
					"Запойный игрок",
					"Сукин сын",
					"Беглец",
					"Инквизитор",
					"Сирота",
					"Преступник",
					"Мститель",
					"Посредник",
					"Ремесленник",
					"Пират",
					"Подлец",
					"Плут",
					"Наёмный дуэлянт",
					"Герой изгоев",
					"Любовник",
					"Романтик",
					"Прелюбодей",
					"Телохранитель",
					"Палач",
					"Линчеватель",
					"Мечтатель",
					"Плясун",
					"Певец",
					"Ублюдок",
					"Драчун",
					"Ополченец",
					"Оруженосец",
					"Ученик",
					"Отставной солдат",
					"Бродяга",
					"Беженец",
					"Рудокоп",
					"Батрак",
					"Рыбак",
					"Дровосек",
					"Охотник",
					"Наёмник"
				];
				_event.m.Title1 = back_type[this.Math.rand(0, back_type.len() - 1)];
				this.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[_event.m.HedgeKnight1.getMoodState()],
					text = _event.m.HedgeKnight1.getName() + " в прошлом: " + _event.m.Title1
				});
				_event.m.HedgeKnight1.setTitle(_event.m.Title1);
				local r = this.Math.rand(1, 3);
				_event.m.HedgeKnight1.getBaseProperties().MeleeSkill += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().RangedSkill += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().MeleeDefense += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().RangedDefense += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().Hitpoints += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().Stamina += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().Initiative += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getBaseProperties().Bravery += this.Math.rand(0, r);
				_event.m.HedgeKnight1.getSkills().update();
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 10)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local targetBackgrounds = [
			"background.adventurer",
			"background.killer_on_the_run",
			"background.thief",
			"background.graverobber",
			"background.raider",
			"background.nomad"
		];
		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}
			if (bro.getLevel() < 5 || bro.getFlags().has("PastDone"))
			{
				continue;
			}
			local bgID = bro.getBackground().getID();
			if (targetBackgrounds.find(bgID) != null)
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() == 0)
		{
			return;
		}
		this.m.HedgeKnight1 = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = candidates.len() * 3 + 2;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hedgeknight1",
			this.m.HedgeKnight1.getName()
		]);
	}

	function onClear()
	{
		this.m.Title1 = "Воин";
		this.m.HedgeKnight1 = null;
	}

});

