this.xxzzchangepotion_event <- this.inherit("scripts/events/event", {
	m = {
		Bought = 0,
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.xxzzchangepotion_event";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "apage1",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Beastkin",
					function getResult( _event )
					{
						_event.m.Bought = 1;
						return "GG";
					}
				},
				{
					Text = "Elf",
					function getResult( _event )
					{
						_event.m.Bought = 2;
						return "GG";
					}
				},
				{
					Text = "Goblin",
					function getResult( _event )
					{
						_event.m.Bought = 3;
						return "GG";
					}
				},
				{
					Text = "Lizardman",
					function getResult( _event )
					{
						_event.m.Bought = 4;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage6";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage2";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 1";
			}
		});
		this.m.Screens.push({
			ID = "apage2",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Orc",
					function getResult( _event )
					{
						_event.m.Bought = 5;
						return "GG";
					}
				},
				{
					Text = "Skeleton",
					function getResult( _event )
					{
						_event.m.Bought = 6;
						return "GG";
					}
				},
				{
					Text = "Ghoul",
					function getResult( _event )
					{
						_event.m.Bought = 7;
						return "GG";
					}
				},
				{
					Text = "Vampire",
					function getResult( _event )
					{
						_event.m.Bought = 8;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage1";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage3";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 2";
			}
		});
		this.m.Screens.push({
			ID = "apage3",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Druid",
					function getResult( _event )
					{
						_event.m.Bought = 100;
						return "GG";
					}
				},
				{
					Text = "Dark Elf",
					function getResult( _event )
					{
						_event.m.Bought = 101;
						return "GG";
					}
				},
				{
					Text = "Jotun",
					function getResult( _event )
					{
						_event.m.Bought = 102;
						return "GG";
					}
				},
				{
					Text = "Gray Clan",
					function getResult( _event )
					{
						_event.m.Bought = 103;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage2";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage4";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 3";
			}
		});
		this.m.Screens.push({
			ID = "apage4",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Umbra",
					function getResult( _event )
					{
						_event.m.Bought = 104;
						return "GG";
					}
				},
				{
					Text = "Iron Mask",
					function getResult( _event )
					{
						_event.m.Bought = 105;
						return "GG";
					}
				},
				{
					Text = "Wulin",
					function getResult( _event )
					{
						_event.m.Bought = 106;
						return "GG";
					}
				},
				{
					Text = "Dwarf",
					function getResult( _event )
					{
						_event.m.Bought = 107;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage3";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage5";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 4";
			}
		});
		this.m.Screens.push({
			ID = "apage5",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Human Male",
					function getResult( _event )
					{
						_event.m.Bought = 108;
						return "GG";
					}
				},
				{
					Text = "Human Female",
					function getResult( _event )
					{
						_event.m.Bought = 12;
						return "GG";
					}
				},
				{
					Text = "Crimson Elf Female",
					function getResult( _event )
					{
						_event.m.Bought = 9;
						return "GG";
					}
				},
				{
					Text = "Umbra Female",
					function getResult( _event )
					{
						_event.m.Bought = 10;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage4";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage6";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 5";
			}
		});
		this.m.Screens.push({
			ID = "apage6",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Choose your new look}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Elf Female",
					function getResult( _event )
					{
						_event.m.Bought = 11;
						return "GG";
					}
				},
				{
					Text = "Random",
					function getResult( _event )
					{
						_event.m.Bought = 0;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Previous Page[/color]",
					function getResult( _event )
					{
						return "apage5";
					}
				},
				{
					Text = "[color=#04c949]Next Page[/color]",
					function getResult( _event )
					{
						return "apage1";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Page 6";
			}
		});

		this.m.Screens.push({
			ID = "GG",
			Text = "[img]gfx/ui/events/event_74.png[/img]{Your look has changed.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Good",
					function getResult( _event )
					{
						this.endS();
						return 0;
					}

				}
			],
			function start( _event )
			{
				local actor = _event.m.HedgeKnight1;
				this.FantasyBody(actor, _event.m.Bought, 1);
				actor.getSkills().removeByID("effects.xxzzcheck_skill");
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
			}
		});
	}

	function onDetermineStartScreen()
	{
		return "apage1";
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		foreach (bro in brothers)
		{
			if (bro.getSkills().hasSkill("effects.xxzzcheck_skill"))
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() == 0)
		{
			candidates = brothers;
		}
		local rr = this.Math.rand(0, candidates.len() - 1);
		this.m.HedgeKnight1 = candidates[rr];
	}

	function onPrepare()
	{
	}

	function onPrepareVariables(_vars)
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

