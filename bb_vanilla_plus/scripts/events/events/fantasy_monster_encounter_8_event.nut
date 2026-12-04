this.fantasy_monster_encounter_8_event <- this.inherit("scripts/events/event", {
	m = {	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_8_event";
		this.m.Title = "Неожиданное событие...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_80.png[/img]{Едва отряд входит в деревню, к вам подбегает плачущая девушка.%SPEECH_ON%Помогите, господин! Меня похитили. Если они снова поймают меня, то убьют. Спасите, прошу!%SPEECH_OFF%Следом появляются вооружённые мужчины.%SPEECH_ON%{Эй, не слушай эту суку. Она всё врёт. Мы ведём законное дело, а эта девка — наша собственность. Убирайся! | Господин, не верьте её лжи! Она злая ведьма. Мы лишь исполняем волю деревенских старейшин. Идите своей дорогой!}%SPEECH_OFF%Девушка кричит сквозь слёзы:%SPEECH_ON%Эти ублюдки убили мою семью и сожгли дом! Лучше я умру здесь, чем позволю утащить себя!%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Спасти девушку. К бою!",
					function getResult( _event )
					{
						local pp = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						pp.Music = this.Const.Music.BanditTracks;
						if (this.Math.rand(1, 100) <= 50)
						{
							this.Const.World.Common.addUnitsToCombat(pp.Entities, this.Const.World.Spawn.BanditBoss, 200, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Bandits).getID());
						}
						else
						{
							this.Const.World.Common.addUnitsToCombat(pp.Entities, this.Const.World.Spawn.Mercenaries, 200, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Bandits).getID());
						}
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Это не наше дело.",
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
		this.m.Screens.push({
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_91.png[/img]{После ожесточённой схватки похитители лежат мёртвыми, а жители прячутся по домам. Спасённая девушка благодарит вас и просится в отряд «%companyname%»: ей больше некуда идти.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Добро пожаловать. (Нужно свободное место в отряде)",
					function getResult( _event )
					{
						if (this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax())
						{
							local roster = this.World.getPlayerRoster();
							local xxlonexx = roster.create("scripts/entity/tactical/player");
							xxlonexx.setStartValuesEx([
								"xxi_female_background"
							]);
							xxlonexx.m.HireTime = this.Time.getVirtualTimeF();
							xxlonexx.getBaseProperties().Initiative += this.Math.rand(0, 10);
							xxlonexx.getBaseProperties().Bravery += this.Math.rand(0, 10);
							xxlonexx.getBaseProperties().DailyWage -= xxlonexx.getDailyCost() - 1;
							xxlonexx.getSkills().update();
							return 0;
						}
						else
						{
							return 0;
						}
					}
				},
				{
					Text = "Нет, чужаки нам не нужны.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local xxmoney = this.Math.rand(1000, 2000);
				this.World.Assets.addMoney(xxmoney);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете " + xxmoney + " крон"
				});
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				_event.m.Title = "После битвы...";
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]{Ваша группа потерпела поражение и сумела сбежать. Это кровопролитие в деревне напугало людей.}",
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

		local currentTile = this.World.State.getPlayer().getTile();
		local nearTown = false;
		local towns = this.World.EntityManager.getSettlements();
		foreach( t in towns )
		{
			if (t.getTile().getDistanceTo(currentTile) <= 3)
			{
				nearTown = true;
				break;
			}
		}
		if (!nearTown)
		{
			return;
		}
		this.m.Score = 5;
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

