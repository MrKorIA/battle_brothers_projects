this.fantasy_monster_encounter_18_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_18_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_05.png[/img]{К вам приближается {мужчина | женщина} в рубище.%SPEECH_ON%Здравствуйте, наёмники. Не нужна ли девчонка? Я продам свою дочь, если заплатите хорошо. Она умная и сделает всё, что прикажете. Совсем всё.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Торговать родной дочерью! Убирайся к чёрту.",
					function getResult( _event )
					{
						return 0;
					}
				},
				{
					Text = "Прикончить торговца.",
					function getResult( _event )
					{
						if (this.Math.rand(1, 100) <= 50)
						{
							this.World.Assets.addMoralReputation(-2);
						}
						else
						{
							this.World.Assets.addMoralReputation(2);
						}
						if (this.Math.rand(1, 100) <= 50)
						{
							return "B1";
						}
						else
						{
							return "B2";
						}
					}
				},
				{
					Text = "Купить её за 10 крон.",
					function getResult( _event )
					{
						this.World.Assets.addMoney(-10);
						return "C";
					}
				}
			],
			function start( _event )
			{
			}
		});
		this.m.Screens.push({
			ID = "B1",
			Text = "[img]gfx/ui/events/event_05.png[/img]{Вы казните человека, пытавшегося продать собственную дочь. Оставив плачущую девочку у тела, вы велите отряду идти дальше. Спасение это для неё или новое проклятие — покажет время.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Мы продолжим идти вперед.",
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
			ID = "B2",
			Text = "[img]gfx/ui/events/event_05.png[/img]{Вы казните человека, пытавшегося продать собственную дочь. Девочка молча смотрит, как вы вытираете окровавленный клинок. Когда отряд трогается в путь, она окликает вас.%SPEECH_ON%Пожалуйста, возьмите меня с собой. Мне больше некуда идти. Я сделаю всё, что прикажете.%SPEECH_OFF%Вы не отвечаете, но и не прогоняете её. Что у неё на уме — неизвестно, зато лишние руки для стряпни и стирки всегда пригодятся.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Тебе придётся научиться готовить, стирать и держать меч.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax())
				{
					local roster = this.World.getPlayerRoster();
					local xxlonexx = roster.create("scripts/entity/tactical/player");
					xxlonexx.setStartValuesEx([
						"xxi_female_background"
					]);
					xxlonexx.m.HireTime = this.Time.getVirtualTimeF();
					xxlonexx.getItems().unequip(xxlonexx.getItems().getItemAtSlot(this.Const.ItemSlot.Body));
					xxlonexx.getItems().equip(this.new("scripts/items/armor/tattered_sackcloth"));
					this.Characters.push(xxlonexx.getImagePath());
					xxlonexx.getBaseProperties().Bravery += this.Math.rand(0, 10);
					xxlonexx.getBaseProperties().DailyWage -= xxlonexx.getDailyCost() - 1;
					xxlonexx.getSkills().update();
				}
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_05.png[/img]{Девушка плачет от отчаяния. Вы объясняете, чем ей придётся заниматься в отряде.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Тебе придётся научиться готовить, стирать и держать меч.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				if (this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax())
				{
					local roster = this.World.getPlayerRoster();
					local xxlonexx = roster.create("scripts/entity/tactical/player");
					xxlonexx.setStartValuesEx([
						"xxi_female_background"
					]);
					xxlonexx.m.HireTime = this.Time.getVirtualTimeF();
					xxlonexx.getItems().unequip(xxlonexx.getItems().getItemAtSlot(this.Const.ItemSlot.Body));
					xxlonexx.getItems().equip(this.new("scripts/items/armor/tattered_sackcloth"));
					this.Characters.push(xxlonexx.getImagePath());
					xxlonexx.getBaseProperties().DailyWage -= xxlonexx.getDailyCost();
					xxlonexx.getSkills().update();
				}
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 50)
		{
			return;
		}
		if (this.World.Assets.getMoney() < 100)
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

