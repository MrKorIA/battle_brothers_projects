this.fantasy_monster_encounter_14_event <- this.inherit("scripts/events/event", {
	m = {
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_14_event";
		this.m.Title = "Неожиданное событие...";
		this.m.Cooldown = 60.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_43.png[/img]{До вас доходят слухи: в городе, где вы недавно останавливались, кто-то жестоко убил {сельских жителей | девочек | женщин | детей}. Некоторые горожане винят в этом пришлых наёмников — то есть вас. Подобные обвинения не редкость для тех, кто живёт мечом. Вы припоминаете, что несколько братьев вели себя странно, но отгоняете эту мысль.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Возможно, здесь замешан %hedgeknight1%. Но это не наше дело.",
					function getResult( _event )
					{
						local r = this.Math.rand(1, 2);
						_event.m.HedgeKnight1.getBaseProperties().MeleeSkill += r;
						_event.m.HedgeKnight1.getBaseProperties().RangedSkill += r;
						_event.m.HedgeKnight1.getBaseProperties().Initiative += r;
						_event.m.HedgeKnight1.getBaseProperties().Bravery += r;
						_event.m.HedgeKnight1.improveMood(10, "Чувствует себя лучше");
						_event.m.HedgeKnight1.getSkills().update();
						return 0;
					}
				},
				{
					Text = "Идём дальше.",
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
		if (this.World.getTime().Days < 10)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkill("trait.player") && bro.getBackground().getID() == "background.killer_on_the_run")
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() < 1)
		{
			return;
		}
		this.m.HedgeKnight1 = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Score = 3;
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
		this.m.HedgeKnight1 = null;
	}

});

