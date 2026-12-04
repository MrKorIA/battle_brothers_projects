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
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Зверолюд",
					function getResult( _event )
					{
						_event.m.Bought = 1;
						return "GG";
					}
				},
				{
					Text = "Эльф",
					function getResult( _event )
					{
						_event.m.Bought = 2;
						return "GG";
					}
				},
				{
					Text = "Гоблин",
					function getResult( _event )
					{
						_event.m.Bought = 3;
						return "GG";
					}
				},
				{
					Text = "Ящер",
					function getResult( _event )
					{
						_event.m.Bought = 4;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage6";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage2";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 1";
			}
		});
		this.m.Screens.push({
			ID = "apage2",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Орк",
					function getResult( _event )
					{
						_event.m.Bought = 5;
						return "GG";
					}
				},
				{
					Text = "Скелет",
					function getResult( _event )
					{
						_event.m.Bought = 6;
						return "GG";
					}
				},
				{
					Text = "Вурдалак",
					function getResult( _event )
					{
						_event.m.Bought = 7;
						return "GG";
					}
				},
				{
					Text = "Вампир",
					function getResult( _event )
					{
						_event.m.Bought = 8;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage1";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage3";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 2";
			}
		});
		this.m.Screens.push({
			ID = "apage3",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Друид",
					function getResult( _event )
					{
						_event.m.Bought = 100;
						return "GG";
					}
				},
				{
					Text = "Тёмный эльф",
					function getResult( _event )
					{
						_event.m.Bought = 101;
						return "GG";
					}
				},
				{
					Text = "Ётун",
					function getResult( _event )
					{
						_event.m.Bought = 102;
						return "GG";
					}
				},
				{
					Text = "Серый клан",
					function getResult( _event )
					{
						_event.m.Bought = 103;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage2";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage4";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 3";
			}
		});
		this.m.Screens.push({
			ID = "apage4",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Умбра",
					function getResult( _event )
					{
						_event.m.Bought = 104;
						return "GG";
					}
				},
				{
					Text = "Железная маска",
					function getResult( _event )
					{
						_event.m.Bought = 105;
						return "GG";
					}
				},
				{
					Text = "Улинь",
					function getResult( _event )
					{
						_event.m.Bought = 106;
						return "GG";
					}
				},
				{
					Text = "Дворф",
					function getResult( _event )
					{
						_event.m.Bought = 107;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage3";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage5";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 4";
			}
		});
		this.m.Screens.push({
			ID = "apage5",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Человек, мужчина",
					function getResult( _event )
					{
						_event.m.Bought = 108;
						return "GG";
					}
				},
				{
					Text = "Человек, женщина",
					function getResult( _event )
					{
						_event.m.Bought = 12;
						return "GG";
					}
				},
				{
					Text = "Багровая эльфийка",
					function getResult( _event )
					{
						_event.m.Bought = 9;
						return "GG";
					}
				},
				{
					Text = "Женщина умбры",
					function getResult( _event )
					{
						_event.m.Bought = 10;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage4";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage6";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 5";
			}
		});
		this.m.Screens.push({
			ID = "apage6",
			Text = "[img]gfx/ui/events/event_63.png[/img]{Выберите новую внешность}",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Эльфийка",
					function getResult( _event )
					{
						_event.m.Bought = 11;
						return "GG";
					}
				},
				{
					Text = "Случайный облик",
					function getResult( _event )
					{
						_event.m.Bought = 0;
						return "GG";
					}
				},
				{
					Text = "[color=#04c949]Предыдущая страница[/color]",
					function getResult( _event )
					{
						return "apage5";
					}
				},
				{
					Text = "[color=#04c949]Следующая страница[/color]",
					function getResult( _event )
					{
						return "apage1";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "Страница 6";
			}
		});

		this.m.Screens.push({
			ID = "GG",
			Text = "[img]gfx/ui/events/event_74.png[/img]{Ваша внешность изменилась.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Хорошо",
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

