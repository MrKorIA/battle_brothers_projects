this.fantasy_monster_encounter_17_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_17_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_43.png[/img]{Дорогу преграждает отряд вооружённых людей. По их скудному снаряжению и неуверенному строю видно, что бывалых бойцов среди них мало. Их предводитель выходит вперёд.%SPEECH_ON%Мы восстали за справедливость и равенство. Дворяне грабят народ, так что пусть теперь ваши деньги послужат доброму делу. Отдайте нам тысячу крон. Откажетесь — и мы осудим вас как слуг угнетателей.%SPEECH_OFF%Жёлтые знамёна выдают крестьянских повстанцев. Молва рассказывает, будто они отбирают богатства у знати и раздают их бедным. На деле же эти бедняки готовы для начала ограбить вас.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "К оружию!",
					function getResult( _event )
					{
						this.World.Assets.addMoralReputation(-5);
						local pp = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						pp.CombatID = "Event";
						pp.Music = this.Const.Music.CivilianTracks;
						pp.IsAutoAssigningBases = false;
						pp.Entities = [];
						local moba;
						moba = [
							"scripts/entity/tactical/humans/peasant",
							"scripts/entity/tactical/humans/peasant",
							"scripts/entity/tactical/humans/peasant_armed",
							"scripts/entity/tactical/humans/peasant_armed",
							"scripts/entity/tactical/humans/peasant_armed",
							"scripts/entity/tactical/humans/slave_northern",
							"scripts/entity/tactical/humans/slave",
							"scripts/entity/tactical/humans/peasant_southern"
						];
						for( local i = 0; i < 5; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 0,
								Script = moba[this.Math.rand(0, moba.len() - 1)],
								Faction = this.Const.Faction.Enemy
							});
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 1,
								Script = moba[this.Math.rand(0, moba.len() - 1)],
								Faction = this.Const.Faction.Enemy
							});
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 2,
								Script = moba[this.Math.rand(0, moba.len() - 1)],
								Faction = this.Const.Faction.Enemy
							});
						}
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Ладно, забирайте тысячу крон.",
					function getResult( _event )
					{
						this.World.Assets.addMoney(-1000);
						this.World.Assets.addMoralReputation(5);
						return 0;
					}

				}
			],
			function start( _event )
			{
			}
		});
		this.m.Screens.push({
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_22.png[/img]{Вы побеждаете. Умирающий повстанец хрипит, что его братья непременно отомстят. %randombrother% обрывает его последний вздох ударом клинка.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Стоило выбрать противника по силам.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
				local xxmoney = this.Math.rand(100, 500);
				this.World.Assets.addMoney(xxmoney);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете " + xxmoney + " крон"
				});
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]{Вы потерпели поражение в битве и едва успели спастись бегством.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Проклятье!",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 50)
		{
			return;
		}
		if (this.World.Assets.getMoney() < 1000)
		{
			return;
		}

		this.m.Score = 3;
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

