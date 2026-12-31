this.shourenjingjichang_enter_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.shourenjingjichang_enter_event";
		this.m.Title = "Когда вы приближаетесь...";
		this.m.Cooldown = 0.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_74.png[/img]{Вы подходите к огромной крепости. Из-за стен доносятся орочьи вопли, но вместо нападения навстречу выходит орк и на ломаном человеческом языке приветствует вас. \'Приветствую, великие воины. Я построил эту арену. Меня называют наставником орков. В молодости я был вождём, а теперь обучаю здесь молодых бойцов. Хотите испытать себя? Выбирайте противника и выходите на песок. Таких врагов вы не встретите за этими стенами!\'}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Мы принимаем вызов!",
					function getResult( _event )
					{
						return "B";
					}

				},
				{
					Text = "Не будем тревожить это гнездо.",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						return 0;
					}

				}
			],
			function start( _event )
			{
				local location = this.World.State.getLastLocation();

				if (location != null && location.getFlags().has("OrcArenaClosed"))
				{
					this.Text = "[img]gfx/ui/events/event_74.png[/img]{Арена затихла. Наставник орков мёртв, и без владельца некому проводить бои. Пустые трибуны больше не зовут вас на песок.}";
					this.Options = [
						{
							Text = "Покинуть безмолвную арену.",
							function getResult( _event )
							{
								return 0;
							}

						}
					];
				}
				else if (location != null && location.getFlags().has("OrcArenaVisited"))
				{
					this.Text = "[img]gfx/ui/events/event_74.png[/img]{Вы снова подходите к арене. Наставник орков узнаёт вас и приветственно поднимает руку. \'Рад видеть вас снова, воины. Вы уже знаете, что здесь всегда найдётся достойный противник. Проходите, трибуны вас ждут. Кого выберете на этот раз?\'}";
				}
				else if (location != null)
				{
					location.getFlags().set("OrcArenaVisited", true);
				}
			}

		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_67.png[/img]{Наставник орков проводит вас на арену. \'Бой начнётся, когда вы выберете противника. Бежать уже поздно. Я и сам могу стать вашим противником\'. Он ухмыляется.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "/Кровожадный/ Гаргарус",
					function getResult( _event )
					{
						return "C";
					}

				},
				{
					Text = "/Великий вождь/ Блэйк Эндрю",
					function getResult( _event )
					{
						return "D";
					}

				},
				{
					Text = "/Похититель золота/ Калуарес",
					function getResult( _event )
					{
						return "E";
					}

				},
				{
					Text = "Глен",
					function getResult( _event )
					{
						return "F";
					}

				},
				
				{
					Text = "/Голос джунглей/ Трудитруди",
					function getResult( _event )
					{
						return "G";
					}

				},
				
				{
					Text = "Есть противники посильнее?",
					function getResult( _event )
					{
						return "H";
					}

				}
				
				
				
				
			],
			function start( _event )
			{
				_event.removeDefeatedOptions(this);
			}

		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_49.png[/img]{Услышав ваш выбор, наставник орков расхохотался, но так и не объяснил причину. На арену вышел высокий орк, и толпа взревела: похоже, здесь его знают. Вблизи вы замечаете пустоту в его глазах. Ни страха, ни ярости — словно его душа давно покинула это тело.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Лишь бы нам пережить эту встречу.",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Fengzi);
						}

                        for( local i = 0; i < 9; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcBerserker);
						}


						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "D",
			Text = "[img]gfx/ui/events/event_49.png[/img]{Ворота открываются, и из темноты выступает огромный орк. Такого громилу вы ещё не видели. \'Великий вождь\' Блэйк Эндрю. Теперь остаётся лишь одно — убить его прежде, чем он убьёт вас.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Покончим с ним!",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Daqiuzhang);
						}

                        for( local i = 0; i < 2; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarlord);
						}

                        for( local i = 0; i < 2; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcBerserker);
						}

                        for( local i = 0; i < 6; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}

						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "E",
			Text = "[img]gfx/ui/events/event_93.png[/img]{На противоположной стороне арены появляется орк в сверкающих доспехах человеческой работы. Он осклабился и окинул взглядом ваше снаряжение. Похоже, он уже примеряет его на себя. Судя по его богатому убору, с этой встречи можно унести куда больше, чем шрамы.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ходячий клад. Забираем его!",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Shourenlueduozhe);
						}
						
						
						for( local i = 0; i < 21; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarlord);
						}

						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "F",
			Text = "[img]gfx/ui/events/event_93.png[/img]{Навстречу вам выходит молодой орк. Вы спрашиваете наставника, не ошибка ли это. Тот медленно качает головой. \'Этот юнец одолел трёх вождей. Среди всех, кто выступал здесь, он самый молодой. И, пожалуй, самый одарённый\'.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Что ж, проучим этого юнца!",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];


                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Pochengzhe);
						}
 
                        for( local i = 0; i < 5; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

                        for( local i = 0; i < 8; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}


						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "G",
			Text = "[img]gfx/ui/events/event_25.png[/img]{Над ареной разносится волчий вой. Затем на песок выходит высокий орк, а за ним — целая стая. Звери водят носами и рычат, едва завидев вас. Трудитруди. Голос бесплодных земель и его зубастый хор.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Орки, волки... Кто следующий?",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Xiongshou);
						}

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Qiuzhang);
						}

                        for( local i = 0; i < 5; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcBerserker);
						}

                        for( local i = 0; i < 10; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Direwolf);
						}



						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "H",
			Text = "[img]gfx/ui/events/event_67.png[/img]{Наставник орков разводит руками. \'Если этих бойцов вам мало, выберите кого-нибудь познатнее. Или меня. Я не откажусь от хорошего боя\'.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Орк-мечник",
					function getResult( _event )
					{
						return "I";
					}

				},
				
				{
					Text = "Наставник орков",
					function getResult( _event )
					{
						return "J";
					}

				},
				  
				{
					Text = "Орк-колдун",
					function getResult( _event )
					{
						return "K";
					}

				},
				
				
				{
					Text = "/Ужас орков/ Андре Вуг",
					function getResult( _event )
					{
						return "L";
					}

				},
				  
				  
				{
					Text = "Бешеный бык",
					function getResult( _event )
					{
						return "M";
					}

				}, 
				
				{
					Text = "Вернёмся к прежним бойцам.",
					function getResult( _event )
					{
						return "B";
					}

				},
				
				
			],
			function start( _event )
			{
				_event.removeDefeatedOptions(this);
			}

		});
		
		this.m.Screens.push({
			ID = "I",
			Text = "[img]gfx/ui/events/event_49.png[/img]{На первый взгляд этот орк ничем не примечателен, но огромный меч в его руке будто не имеет веса. Он ступает по песку легко и плавно. Такого обращения с клинком не ждёшь от орка.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Среди орков есть фехтовальщики?",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Balian);
						}


                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarlord);
						}
 
                        for( local i = 0; i < 5; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

                        for( local i = 0; i < 8; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}

                        for( local i = 0; i < 3; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcBerserker);
						}
						
						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});

		this.m.Screens.push({
			ID = "J",
			Text = "[img]gfx/ui/events/event_49.png[/img]{Наставник орков молча поднимает топор и выходит на арену под рёв толпы. \'Я жду того, кто одолеет хозяина этой арены. Жду давно. Победите меня — и мой шлем ваш. Я сам его выковал. С ним вы будете лучше бить моих сородичей\'. Он стукает себя по шлему. \'Как видите, отдавать придётся прямо с головой. Ну что, готовы?\'}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Посмотрим, кто здесь хозяин.",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Shourendashi);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Pochengzhe);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Daqiuzhang);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Fengzi);
						}

                        for( local i = 0; i < 3; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

                        for( local i = 0; i < 8; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}


						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "K",
			Text = "[img]gfx/ui/events/event_29.png[/img]{Вы спрашиваете наставника орков о колдуне. Он пожимает плечами. Тот появился недавно и уже снискал немало почитателей, хотя на арене выступает впервые. Никто не знает, на что он способен, но даже вожди и бывалые воины разговаривают с ним с непривычным почтением.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Посмотрим, чем он их всех сразил.",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];



						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Guerdan);
						}

                        for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Shourenbusiren);
						}

                        for( local i = 0; i < 5; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Shourenbusiren04);
						}

                        for( local i = 0; i < 5; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcYoung);
						}

                        for( local i = 0; i < 3; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcBerserker);
						}

                        for( local i = 0; i < 3; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		
		this.m.Screens.push({
			ID = "L",
			Text = "[img]gfx/ui/events/event_93.png[/img]{Ваш противник выходит на арену один. Голова и тело орка испещрены странными узорами. Зрители один за другим покидают места. Похоже, они знают, что будет дальше.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Нехороший знак.",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Zuie02);
						}

						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
						return 0;
					}

				}
			],
		function start( _event )
		{
		}

		});
		
		this.m.Screens.push({
			ID = "M",
			Text = "[img]gfx/ui/events/event_146.png[/img]{Наставник орков улыбается. \'Это дитя не из нашего племени. Я нашёл его в диких землях и привёл сюда. Обучил сражаться. Приручить — так и не сумел. Попробуйте свои силы, наёмники. Возможно, он даже сильнее меня\'.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "У него бычья голова!",
					function getResult( _event )
					{
						if (this.World.State.getLastLocation() != null)
						{
							this.World.State.getLastLocation().setVisited(false);
						}

						local p = this.Const.Tactical.CombatInfo.getClone();
						p.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						p.CombatID = "Arena";
						p.TerrainTemplate = "tactical.arena";
						p.LocationTemplate.Template[0] = "tactical.shourenjingjichang_floor";
						p.Music = this.Const.Music.OrcsTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Arena;
						p.IsFleeingProhibited = true;
						p.IsLootingProhibited = false;
						p.IsWithoutAmbience = true;
						p.IsFogOfWarVisible = false;
						p.IsArenaMode = false;
						p.IsAutoAssigningBases = false;
						p.Entities = [];

						for( local i = 0; i < 1; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.Niutoukuangzhanshi);
						}

                        for( local i = 0; i < 10; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarrior);
						}

                        for( local i = 0; i < 2; i = ++i )
						{
							p.Entities.push(clone this.Const.World.Spawn.Troops.OrcWarlord);
						}



						local f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Orcs).getID();

						for( local i = 0; i < p.Entities.len(); i = ++i )
						{
							p.Entities[i].Faction <- f;
						}


						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(p, false, false, false);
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
			Text = "[img]gfx/ui/events/event_65.png[/img]{Последний враг падает на окровавленный песок. Вы переводите дыхание и оглядываете живых братьев. Трибуны ревут, требуя ещё крови, но на сегодня её хватит. Вы всегда можете вернуться сюда вновь.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Хорошая работа, парни.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы";
				local location = this.World.State.getLastLocation();

				if (location != null && location.getFlags().has("OrcArenaCurrentFight"))
				{
					local currentFight = location.getFlags().get("OrcArenaCurrentFight");
					location.getFlags().set("OrcArenaWon" + currentFight, true);
					location.getFlags().remove("OrcArenaCurrentFight");

					if (currentFight == "J")
					{
						location.getFlags().set("OrcArenaClosed", true);
						location.setVisited(true);
						location.die();
						this.Text = "[img]gfx/ui/events/event_65.png[/img]{Наставник орков падает на окровавленный песок, и трибуны стихают. Владелец арены мёртв. Без него некому проводить бои — с этого дня арена закрыта.}";
					}
				}

				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/loot/ancient_gold_coins_item");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item.getIcon(),
					text = "Вы получаете " + item.getName()
				});
				this.World.Flags.set("IsLorekeeperDefeated", true);
				this.updateAchievement("Lorekeeper", 1, 1);
			}

		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]Ваш отряд разбит. Выжившие перевязывают раны и спешат покинуть арену, пока орки не передумали выпускать их. Вслед раздаётся голос наставника: \'Возвращайтесь, когда станете сильнее\'.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Уходим отсюда.",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы";

				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().getFlags().remove("OrcArenaCurrentFight");
					this.World.State.getLastLocation().setVisited(false);
				}
			}

		});
	}

	function removeDefeatedOptions( _screen )
	{
		local location = this.World.State.getLastLocation();

		if (location == null)
		{
			return;
		}

		for( local i = _screen.Options.len() - 1; i >= 0; i = --i )
		{
			local result = _screen.Options[i].getResult(this);

			if (typeof result == "string" && location.getFlags().has("OrcArenaWon" + result))
			{
				_screen.Options.remove(i);
			}
		}
	}

	function registerToShowAfterCombat( _victoryScreen, _defeatScreen )
	{
		local location = this.World.State.getLastLocation();

		if (location != null)
		{
			location.getFlags().set("OrcArenaCurrentFight", this.m.ActiveScreen.ID);
		}

		this.World.Events.registerToShowAfterCombat(_victoryScreen, _defeatScreen);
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

	function onClear()
	{
	}

});
