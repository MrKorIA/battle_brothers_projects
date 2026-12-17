this.con_artist_scams_townsfolk_event <- this.inherit("scripts/events/event", {
	m = {
		ConArtist = null,
		Town = null
	},
	function create()
	{
		this.m.ID = "event.hackflows_con_artist_scams_townsfolk";
		this.m.Title = "В поселении %townname%";
		this.m.Cooldown = 25.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_92.png[/img][M] Пока отряд отдыхает в поселении %townname%, %conartist% подходит к вам с ухмылкой, которой вы давно не доверяете. %SPEECH_ON%Капитан, здешний люд созрел для обмана. Три кубка, одна горошина и толпа, у которой денег больше, чем ума. Дайте мне время до вечера, и я наполню казну нашего отряда.%SPEECH_OFF%Он побрякивает тремя потёртыми деревянными кубками. Вы видели его за этой игрой у костра: горошина никогда не оказывается там, где её ждёшь.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Давай, обирай их.",
					function getResult( _event )
					{
						return this.Math.rand(1, 100) <= 60 ? "B" : "C";
					}

				},
				{
					Text = "Только не здесь. Эти люди нам нужны.",
					function getResult( _event )
					{
						return "D";
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.ConArtist.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_92.png[/img][M] К вечеру %conartist% возвращается: кошелёк отяжелел, а ухмылка стала шире прежнего. %SPEECH_ON%Я обул купца на половину недельной выручки, а пару стражников — на всё жалованье. Никто и не понял, что его облапошили.%SPEECH_OFF%Он бросает вам в ладони звенящий кошель.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Лёгкие деньги.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.ConArtist.getImagePath());
				local money = this.Math.rand(150, 300);
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + money + "[/color] крон"
				});
				_event.m.ConArtist.improveMood(1.0, "Обобрал местных жителей");

				if (_event.m.ConArtist.getMoodState() >= this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.ConArtist.getMoodState()],
						text = _event.m.ConArtist.getName() + this.Const.MoodStateEvent[_event.m.ConArtist.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_92.png[/img][M] Вскоре слышатся крики. %conartist% прижат к стене здоровенным мельником. За спиной мельника собралась разгневанная толпа, а кубки втоптаны в грязь. Из рукава мошенника на глазах у всех выкатывается горошина. Вы платите самым крикливым из обманутых, чтобы утихомирить толпу, но %townname% ещё долго не забудет отряд \'%companyname%\'.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Вот чёрт.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.ConArtist.getImagePath());
				local money = this.Math.min(this.World.Assets.getMoney(), this.Math.rand(50, 100));
				this.World.Assets.addMoney(-money);
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы теряете [color=" + this.Const.UI.Color.NegativeEventValue + "]" + money + "[/color] крон"
				});

				if (_event.m.Town.isSouthern())
				{
					_event.m.Town.getOwner().addPlayerRelation(this.Const.World.Assets.RelationMinorOffense, "Один из ваших людей обманул местных жителей");
				}
				else
				{
					_event.m.Town.getFactionOfType(this.Const.FactionType.Settlement).addPlayerRelation(this.Const.World.Assets.RelationMinorOffense, "Один из ваших людей обманул местных жителей");
				}

				_event.m.ConArtist.worsenMood(1.0, "Попался на мошенничестве");

				if (_event.m.ConArtist.getMoodState() < this.Const.MoodState.Neutral)
				{
					this.List.push({
						id = 10,
						icon = this.Const.MoodStateIcon[_event.m.ConArtist.getMoodState()],
						text = _event.m.ConArtist.getName() + this.Const.MoodStateEvent[_event.m.ConArtist.getMoodState()]
					});
				}
			}

		});
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_92.png[/img][M] %conartist% вздыхает и убирает кубки. %SPEECH_ON%Вам же хуже, капитан. Честные деньги медленно копятся.%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "За работу.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.ConArtist.getImagePath());
			}

		});
	}

	function onUpdateScore()
	{
		if (!this.World.getTime().IsDaytime)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();

		if (brothers.len() < 2)
		{
			return;
		}

		local candidates = [];

		foreach( bro in brothers )
		{
			if (bro.getBackground().getID() == "background.hackflows_con_artist" && !bro.getSkills().hasSkill("trait.player"))
			{
				candidates.push(bro);
			}
		}

		if (candidates.len() == 0)
		{
			return;
		}

		local town;
		local playerTile = this.World.State.getPlayer().getTile();

		foreach( t in this.World.EntityManager.getSettlements() )
		{
			if (!t.isMilitary() && t.getTile().getDistanceTo(playerTile) <= 3 && t.isAlliedWithPlayer())
			{
				town = t;
				break;
			}
		}

		if (town == null)
		{
			return;
		}

		this.m.ConArtist = candidates[this.Math.rand(0, candidates.len() - 1)];
		this.m.Town = town;
		this.m.Score = candidates.len() * 10;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"conartist",
			this.m.ConArtist.getNameOnly()
		]);
		_vars.push([
			"townname",
			this.m.Town.getNameOnly()
		]);
	}

	function onClear()
	{
		this.m.ConArtist = null;
		this.m.Town = null;
	}

});

