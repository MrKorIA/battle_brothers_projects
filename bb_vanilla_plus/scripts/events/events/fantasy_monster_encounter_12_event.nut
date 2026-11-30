this.fantasy_monster_encounter_12_event <- this.inherit("scripts/events/event", {
	m = {
		Title1 = "Warrior",
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_12_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_26.png[/img]{Люди с опасными и необычными профессиями, такие как наемники и авантюристы, часто имеют свое прошлое. Во время перерыва, разговаривая с членами группы, вы услышали историю об одном из них. История была настолько интересной, что вы слушали ее до тех пор, пока не принесли еду, и благодаря ей вы узнали, что с ним произошло в прошлом. | Пока вы беседовали с одним из членов группы, вам случайно удалось услышать историю из его прошлого. Он спокойным тоном продолжил рассказ о том, чем занимался до того, как стал авантюристом и наемником, и это была довольно интересная история. Когда длинный рассказ закончился, он посмотрел прямо на вас и заговорил.%SPEECH_ON%It\'s Давно я не вел с кем-то столь глубокую беседу. Спасибо, что выслушали, босс.%SPEECH_OFF%}",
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
					"Villager",
					"Underwear Thief",
					"Addicted Wanker", 
					"Widow Hunter", 
					"Goat Shagger",
					"Piss Taster", 
					"Pox Collector",
					"Virgin Wizard",
					"Gambling Addict",
					"Son of Whore",
					"Runaway",
					"Inquisitor",
					"Orphan",
					"Criminal",
					"Avenger",
					"Fixer",
					"Craftsman",
					"Pirate",
					"Scumbag",
					"Cheater",
					"Proxy Duelist",
					"Outlaw Hero",
					"Lover",
					"Romanticist",
					"Adulterer",
					"Bodyguard",
					"Executioner",
					"Vigilante",
					"Daydreamer",
					"Dancer",
					"Singer",
					"Bastard",
					"Brawler",
					"Militia",
					"Squire",
					"Apprentice",
					"Retired Soldier",
					"Vagabond",
					"Refugee",
					"Miner",
					"Farmhand",
					"Fisherman",
					"Lumberjack",
					"Hunter",
					"Sellsword"
				];
				_event.m.Title1 = back_type[this.Math.rand(0, back_type.len() - 1)];
				this.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[_event.m.HedgeKnight1.getMoodState()],
					text = _event.m.HedgeKnight1.getName() + " was a " + _event.m.Title1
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
		this.m.Title1 = "Warrior";
		this.m.HedgeKnight1 = null;
	}

});

