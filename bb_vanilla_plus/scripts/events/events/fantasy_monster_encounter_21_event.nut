this.fantasy_monster_encounter_21_event <- this.inherit("scripts/events/event", {
	m = {
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_21_event";
		this.m.Title = "Неожиданные события...";
		this.m.Cooldown = 50.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_82.png[/img]%hedgeknight1% has settled into %companyname% and is now a veteran brother. It brings to mind when you first hired him. He looked like a hopeless weakling who would never survive as a mercenary, yet through his stubborn grit and resilience, he has remained with you to this day. He may lack natural talent, but his hard work and diligence have carried him this far.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "A genius forged through sheer hard work!",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local r = this.Math.rand(1, 5);
				local randStat = this.Math.rand(0, 7);
				local props = _event.m.HedgeKnight1.getBaseProperties();
				local statName = "";
				switch (randStat)
				{
					case 0:
						props.MeleeSkill += r;
						statName = "Melee Skill";
						break;
					case 1:
						props.RangedSkill += r;
						statName = "Ranged Skill";
						break;
					case 2:
						props.MeleeDefense += r;
						statName = "Melee Defense";
						break;
					case 3:
						props.RangedDefense += r;
						statName = "Ranged Defense";
						break;
					case 4:
						props.Hitpoints += r;
						statName = "Hitpoints";
						break;
					case 5:
						props.Stamina += r;
						statName = "Stamina";
						break;
					case 6:
						props.Initiative += r;
						statName = "Initiative";
						break;
					case 7:
						props.Bravery += r;
						statName = "Bravery";
						break;
				}
				_event.m.HedgeKnight1.getSkills().update();
				this.List.push({
					id = 11,
					icon = "ui/icons/special.png",
					text = _event.m.HedgeKnight1.getName() + "\'s " + statName + " increases by " + r
				});
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 50)
		{
			return;
		}
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local backList = [
			"background.beggar", "background.cripple", "background.deserter", "background.disowned_noble", "background.eunuch", "background.peddler",
			"background.pimp", "background.refugee", "background.servant", "background.slave", "background.tailor"
		];
		foreach( bro in brothers )
		{
			if (bro.getLevel() < 9)
			{
				continue;
			}
			if (backList.find(bro.getBackground().getID()) != null)
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() < 1)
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
		this.m.HedgeKnight1 = null;
	}

});

