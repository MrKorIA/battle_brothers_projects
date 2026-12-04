this.fantasy_monster_encounter_11_event <- this.inherit("scripts/events/event", {
	m = {
		HedgeKnight1 = null,
		SSitem = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_11_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_58.png[/img]{Пока отряд отдыхает, %hedgeknight1% просит вас уделить ему минуту.%SPEECH_ON%Босс, во время странствий мне попалась редкая вещь. Думал продать её, когда завяжу с наёмным ремеслом, но здесь она принесёт больше пользы. Однако и я должен что-то получить взамен. Удвой моё жалованье — и она твоя. По-моему, честно.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Принять предложение: %hedgeknight1%",
					function getResult( _event )
					{
						_event.m.HedgeKnight1.improveMood(this.Math.rand(2, 3), "Вы приняли предложение");
						_event.m.HedgeKnight1.getBaseProperties().DailyWage += (_event.m.HedgeKnight1.getDailyCost() * 1) + 1;
						_event.m.HedgeKnight1.getSkills().update();
						_event.m.SSitem = null;
						return 0;
					}
				},
				{
					Text = "Отклонить предложение: %hedgeknight1%",
					function getResult( _event )
					{
						_event.m.HedgeKnight1.worsenMood(this.Math.rand(2, 3), "Вы отклонили предложение.");
						this.World.Assets.getStash().remove(_event.m.SSitem);
						_event.m.SSitem = null;
						return 0;
					}
				}
			],
			function start( _event )
			{
				local iitem;
				if ("LegendMod" in this.Const)
				{
					iitem = "weapons/named/named_greatsword";
				}
				else
				{
					iitem = "armor/xxsteelarmor";
				}
				iitem = this.new("scripts/items/" + iitem);
				this.World.Assets.getStash().add(iitem);
				this.List.push({
					id = 10,
					icon = "ui/items/" + iitem.getIcon(),
					text = "Предлагаемая вещь: " + this.Const.Strings.getArticle(item.getName()) + iitem.getName()
				});
				_event.m.SSitem = iitem;
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 150)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local rr = 1;
		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}
			if (bro.getLevel() >= 15 && bro.getBackground().getID() == "background.adventurer")
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() < rr)
		{
			return;
		}
		rr = this.Math.rand(0, candidates.len() - 1);
		this.m.HedgeKnight1 = candidates[rr];
		candidates.remove(rr);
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
		this.m.SSitem = null;
	}

});

