this.fantasy_monster_encounter_7_event <- this.inherit("scripts/events/event", {
	m = {
		SwornBroA = null,
		SwornBroB = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_7_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{Вы замечаете, что %swornbroa% и %swornbrob% тихо разговаривают в стороне от остальных. Оба давно сражаются бок о бок, но сейчас эти грубые ветераны улыбаются с непривычной застенчивостью. Можно подойти ближе и послушать, а можно оставить их в покое.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Подслушать их разговор.",
					function getResult( _event )
					{
						return "B";
					}
				},
				{
					Text = "Не мешать им.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.SwornBroA.getImagePath());
				this.Characters.push(_event.m.SwornBroB.getImagePath());
			}
		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_172.png[/img]{%SPEECH_ON%Мы давно сражаемся бок о бок, друг. Если бы не ты, мои кости давно лежали бы в холодной земле. Ты мне как родной брат. Попадёшь в беду — я рискну всем, но вытащу тебя.%SPEECH_OFF%Они обмениваются рукопожатием и отныне становятся побратимами.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Да, братство превыше всего.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.SwornBroA.getImagePath());
				this.Characters.push(_event.m.SwornBroB.getImagePath());
				_event.m.SwornBroA.improveMood(10, "Обрел побратима");
				_event.m.SwornBroB.improveMood(10, "Обрел побратима");
				this.List.push({
					id = 10,
					icon = this.Const.MoodStateIcon[_event.m.SwornBroA.getMoodState()],
					text = _event.m.SwornBroA.getName() + " обрёл побратима (+5 ко всем характеристикам)"
				});
				this.List.push({
					id = 11,
					icon = this.Const.MoodStateIcon[_event.m.SwornBroB.getMoodState()],
					text = _event.m.SwornBroB.getName() + " обрёл побратима (+5 ко всем характеристикам)"
				});
				local r = 5;
				_event.m.SwornBroA.getBaseProperties().MeleeSkill += r;
				_event.m.SwornBroA.getBaseProperties().RangedSkill += r;
				_event.m.SwornBroA.getBaseProperties().MeleeDefense += r;
				_event.m.SwornBroA.getBaseProperties().RangedDefense += r;
				_event.m.SwornBroA.getBaseProperties().Hitpoints += r;
				_event.m.SwornBroA.getBaseProperties().Stamina += r;
				_event.m.SwornBroA.getBaseProperties().Initiative += r;
				_event.m.SwornBroA.getBaseProperties().Bravery += r;
				_event.m.SwornBroA.getSkills().update();
				_event.m.SwornBroB.getBaseProperties().MeleeSkill += r;
				_event.m.SwornBroB.getBaseProperties().RangedSkill += r;
				_event.m.SwornBroB.getBaseProperties().MeleeDefense += r;
				_event.m.SwornBroB.getBaseProperties().RangedDefense += r;
				_event.m.SwornBroB.getBaseProperties().Hitpoints += r;
				_event.m.SwornBroB.getBaseProperties().Stamina += r;
				_event.m.SwornBroB.getBaseProperties().Initiative += r;
				_event.m.SwornBroB.getBaseProperties().Bravery += r;
				_event.m.SwornBroB.getSkills().update();
				_event.m.SwornBroA.getFlags().add("SwornBrotherS");
				_event.m.SwornBroB.getFlags().add("SwornBrotherS");
				_event.m.SwornBroA.setTitle("Побратим");
				_event.m.SwornBroB.setTitle("Побратим");
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 100)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];

		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkill("trait.player") && !bro.getFlags().has("SwornBrotherS") && bro.getLevel() >= 10)
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() < 2)
		{
			return;
		}

		this.m.SwornBroA = candidates.remove(this.Math.rand(0, candidates.len() - 1));
		this.m.SwornBroB = candidates.remove(this.Math.rand(0, candidates.len() - 1));
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"swornbroa",
			this.m.SwornBroA.getName()
		]);
		_vars.push([
			"swornbrob",
			this.m.SwornBroB.getName()
		]);
	}

	function onClear()
	{
		this.m.SwornBroA = null;
		this.m.SwornBroB = null;
	}

});

