this.xxdarkstartown_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.xxdarkstartown_enter_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_154.png[/img]{Здесь веками процветал великий город, пока упавшая с небес Тёмная Звезда не обратила его в руины. Долгое время место пустовало, а теперь среди развалин поселились фанатики, поклоняющиеся погубившему его светилу.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Готовьтесь к битве!",
					function getResult( _event )
					{
						local pp = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						pp.CombatID = "Event";
						pp.Music = this.Const.Music.NobleTracks;
						pp.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						pp.LocationTemplate.Template[0] = "tactical.xxtactical_knighttown";
						pp.TerrainTemplate = "tactical.quarry";
						pp.IsAutoAssigningBases = false;
						pp.IsLootingProhibited = true;
						pp.IsWithoutAmbience = true;
						pp.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Line;
						pp.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Line;
						pp.BeforeDeploymentCallback = function ()
						{
							local size = this.Tactical.getMapSize();
							for( local x = 0; x < size.X; x = ++x )
							{
								for( local y = 0; y < size.Y; y = ++y )
								{
									local tile = this.Tactical.getTileSquare(x, y);
									tile.Level = this.Math.min(1, tile.Level);
								}
							}
						};
						pp.Entities = [];
						pp.Entities.push({
							ID = this.Const.EntityType.AlpShadow,
							Variant = 0,
							Row = 0,
							Script = "scripts/entity/tactical/enemies/xxmob_cosmicsummoner",
							Faction = this.Const.Faction.Enemy
						});
						for( local i = 0; i < 8; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = this.Math.rand(2, 4),
								Script = "scripts/entity/tactical/enemies/xxmob_bandit",
								Faction = this.Const.Faction.Enemy
							});
						}
						_event.registerToShowAfterCombat("VictoryA", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Отступить!",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().setVisited(false);
				}
			}
		});
		this.m.Screens.push({
			ID = "VictoryA",
			Text = "[img]gfx/ui/events/event_28.png[/img]{Воплощение Тёмной Звезды повержено. Вы с облегчением переводите дух и оглядываете развалины. Фанатики похитили множество людей для своих ритуалов. Можно поискать уцелевших или заняться сборами тел погибших.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Поиск выживших.",
					function getResult( _event )
					{
						if (!this.World.Flags.has("xxepicM"))
						{
							this.World.Flags.set("xxepicM", 0);
						}
						if (this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax() && this.World.Flags.get("xxepicM") < 1)
						{
							this.World.Flags.set("xxepicM", 1);
							return "VictoryB";
						}
						else
						{
							return "VictoryC";
						}
					}
				},
				{
					Text = "Собрать погибших.",
					function getResult( _event )
					{
						return "VictoryC";
					}
				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().die();
				}
			}
		});
		this.m.Screens.push({
			ID = "VictoryB",
			Text = "[img]gfx/ui/events/event_28.png[/img]{Вы находите связанного пленника: у него птичье лицо и длинная борода. Поначалу он насторожен, но, поняв, что вы не из фанатиков, облегчённо вздыхает. Он принадлежит к забытому роду долгоживущих эльфов, которых называют боевыми мудрецами. Когда вы шутите, что настоящему мудрецу не пристало валяться связанным в такой дыре, он от души смеётся и отвечает, что лишь хотел сделать ваше знакомство более запоминающимся. Летописи описывают боевых мудрецов как вольных воинов, веками сражавшихся за великие дела. Вы разрезаете путы и предлагаете ему присоединиться к отряду. Он соглашается, но сперва требует сытный обед в качестве аванса.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Сначала поешь как следует, брат.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local roster = this.World.getPlayerRoster();
				local xxlonexx = roster.create("scripts/entity/tactical/player");
				xxlonexx.setStartValuesEx([
					"xxherocrimson_background",
					"xxherodslayer_background",
					"xxherohighelf_background",
					"xxheroroc_background"
				]);
				xxlonexx.m.HireTime = this.Time.getVirtualTimeF();
				xxlonexx.m.PerkPoints = 1;
				xxlonexx.m.LevelUps = 1;
				xxlonexx.m.Level = 2;
				xxlonexx.m.Talents = [];
				xxlonexx.m.Attributes = [];
				local talents = xxlonexx.getTalents();
				talents.resize(this.Const.Attributes.COUNT, 0);
				talents[this.Const.Attributes.Hitpoints] = 3;
				talents[this.Const.Attributes.Bravery] = 3;
				talents[this.Const.Attributes.Fatigue] = 3;
				talents[this.Const.Attributes.MeleeSkill] = 3;
				talents[this.Const.Attributes.RangedSkill] = 3;
				talents[this.Const.Attributes.MeleeDefense] = 3;
				talents[this.Const.Attributes.RangedDefense] = 3;
				talents[this.Const.Attributes.Initiative] = 3;
				xxlonexx.fillAttributeLevelUpValues(this.Const.XP.MaxLevelWithPerkpoints - 1);
				this.List.push({
					id = 10,
					icon = "ui/perks/perk_28_active.png",
					text = "В отряд вступает новый брат"
				});
			}
		});
		this.m.Screens.push({
			ID = "VictoryC",
			Text = "[img]gfx/ui/events/event_154.png[/img]{Вы собираете полезные вещи, среди которых попадаются невиданные редкости. Набрав достаточно добычи, отряд готовится к отходу.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Это того стоило.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.World.Assets.getStash().makeEmptySlots(2);
				local item = this.new("scripts/items/misc/xxmysteriouspotion");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 11,
					icon = "ui/items/" + item.getIcon(),
					text = "Вы получаете "  + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				item = this.new("scripts/items/special/fountain_of_youth_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 12,
					icon = "ui/items/" + item.getIcon(),
					text = "Вы получаете "  + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				this.World.Assets.addMoney(10000);
				this.List.push({
					id = 14,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете 10000 крон"
				});
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]{Вы покидаете это проклятое место, радуясь, что ещё можете идти своими ногами.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Не стоило сюда приходить...",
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
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onClear()
	{
	}

});

