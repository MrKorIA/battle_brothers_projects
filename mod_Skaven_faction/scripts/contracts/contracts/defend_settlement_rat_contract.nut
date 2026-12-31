this.defend_settlement_rat_contract <- this.inherit("scripts/contracts/contract", {
	m = {
		Reward = 0,
		Kidnapper = null,
		Militia = null
	},
	function create()
	{
		this.contract.create();
		this.m.Type = "contract.defend_settlement_rat";
		this.m.Name = "Защитить поселение от скавенов";
		this.m.TimeOut = this.Time.getVirtualTimeF() + this.World.getTime().SecondsPerDay * 5.0;
		this.m.MakeAllSpawnsResetOrdersOnContractEnd = false;
		this.m.MakeAllSpawnsAttackableByAIOnceDiscovered = true;
	}

	function onImportIntro()
	{
		this.importSettlementIntro();
	}

	function start()
	{
		this.m.Payment.Pool = 650 * this.getPaymentMult() * this.Math.pow(this.getDifficultyMult(), this.Const.World.Assets.ContractRewardPOW) * this.getReputationToPaymentMult();

		if (this.Math.rand(1, 100) <= 33)
		{
			this.m.Payment.Completion = 0.75;
			this.m.Payment.Advance = 0.25;
		}
		else
		{
			this.m.Payment.Completion = 1.0;
		}

		this.contract.start();
	}

	function createStates()
	{
		this.m.States.push({
			ID = "Offer",
			function start()
			{
				this.Contract.m.BulletpointsObjectives = [
					"Защитить %townname% и его окраины от полчищ скавенов"
				];

				if (this.Math.rand(1, 100) <= this.Const.Contracts.Settings.IntroChance)
				{
					this.Contract.setScreen("Intro");
				}
				else
				{
					this.Contract.setScreen("Task");
				}
			}

			function end()
			{
				this.World.Assets.addMoney(this.Contract.m.Payment.getInAdvance());
				local nearestRat = this.Contract.getNearestLocationTo(this.Contract.m.Home, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).getSettlements());
//				local nearestRatBeast = this.Contract.getNearestLocationTo(this.Contract.m.Home, this.World.FactionManager.getFactionOfType(this.Const.FactionType.RatBeast).getSettlements());

//				if (nearestRatBeast.getTile().getDistanceTo(this.Contract.m.Home.getTile()) <= 20 && nearestRat.getTile().getDistanceTo(this.Contract.m.Home.getTile()) > 20)
				if (nearestRat.getTile().getDistanceTo(this.Contract.m.Home.getTile()) > 20)
				{
					this.Flags.set("IsRatBeast", true);
				}
				else
				{
					local r = this.Math.rand(1, 100);

					if (r <= 20)
					{
						this.Flags.set("IsKidnapping", true);
					}
					else if (r <= 40)
					{
						if (this.Contract.getDifficultyMult() >= 0.95)
						{
							this.Flags.set("IsMilitia", true);
						}
					}
				}

				local number = 1;

				if (this.Contract.getDifficultyMult() >= 0.95)
				{
					number = number + this.Math.rand(0, 1);
				}

				if (this.Contract.getDifficultyMult() >= 1.1)
				{
					number = number + 1;
				}

				local locations = this.Contract.m.Home.getAttachedLocations();
				local targets = [];

				foreach( l in locations )
				{
					if (l.isActive() && !l.isMilitary() && l.isUsable())
					{
						targets.push(l);
					}
				}

				number = this.Math.min(number, targets.len());
				this.Flags.set("ActiveLocations", targets.len());
		        local myTile = this.World.State.getPlayer().getTile();
		        local enemyBase = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).getNearestSettlement(myTile);

				for( local i = 0; i != number; i = ++i )
				{
					local party;

					if (this.Flags.get("IsRatBeast"))
					{
			            party = this.World.FactionManager.getFactionOfType(this.Const.FactionType.RatBeast).spawnEntity(enemyBase.getTile(), "Стая волкокрысов", false, this.Const.World.Spawn.WolfRat, this.Math.rand(80, 110) * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
			            party.setDescription("Стая волкокрысов, рыскающая по окрестностям поселения.");
					}
					else
					{
			            party = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).spawnEntity(enemyBase.getTile(), "Мародёры скавенов", false, this.Const.World.Spawn.RatRaiders, this.Math.rand(80, 110) * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
			            party.setDescription("Отряд скавенов-мародёров, грабящий окраины поселения.");
					}

		            this.Contract.m.UnitsSpawned.push(party.getID());
					party.getLoot().ArmorParts = this.Math.rand(0, 25);
					party.getLoot().Ammo = this.Math.rand(0, 10);
					party.addToInventory("supplies/rat_soup_item");

					party.setAttackableByAI(false);
				    party.setFootprintType(this.Const.World.FootprintsType.Skavens);
					local c = party.getController();
					c.getBehavior(this.Const.World.AI.Behavior.ID.Attack).setEnabled(false);
					c.getBehavior(this.Const.World.AI.Behavior.ID.Flee).setEnabled(false);
					local t = this.Math.rand(0, targets.len() - 1);

					if (i > 0)
					{
						local wait = this.new("scripts/ai/world/orders/wait_order");
						wait.setTime(4.0 * i);
						c.addOrder(wait);
					}

					local move = this.new("scripts/ai/world/orders/move_order");
					move.setDestination(targets[t].getTile());
					c.addOrder(move);
					local raid = this.new("scripts/ai/world/orders/raid_order");
					raid.setTime(40.0);
					raid.setTargetTile(targets[t].getTile());
					c.addOrder(raid);
					targets.remove(t);
				}

				this.Contract.m.Home.setLastSpawnTimeToNow();
				this.Contract.setScreen("Overview");
				this.World.Contracts.setActiveContract(this.Contract);
			}

		});
		this.m.States.push({
			ID = "Running",
			function start()
			{
				this.Contract.m.Home.getSprite("selection").Visible = true;
				this.World.FactionManager.getFaction(this.Contract.getFaction()).setActive(false);
			}

			function update()
			{
				if (this.Contract.m.UnitsSpawned.len() == 0 || this.Flags.get("IsEnemyHereDialogShown"))
				{
					local isEnemyGone = true;

					foreach( id in this.Contract.m.UnitsSpawned )
					{
						local p = this.World.getEntityByID(id);

						if (p != null && p.isAlive() && p.getDistanceTo(this.Contract.m.Home) <= 1200.0)
						{
							isEnemyGone = false;
							break;
						}
					}

					if (isEnemyGone)
					{
						if (this.Flags.get("HadCombat"))
						{
							this.Contract.setScreen("ItsOver");
							this.World.Contracts.showActiveContract();
						}

						this.Contract.setState("Return");
						return;
					}
				}

				if (!this.Flags.get("IsEnemyHereDialogShown"))
				{
					local isEnemyHere = false;

					foreach( id in this.Contract.m.UnitsSpawned )
					{
						local p = this.World.getEntityByID(id);

						if (p != null && p.isAlive() && p.getDistanceTo(this.Contract.m.Home) <= 700.0)
						{
							isEnemyHere = true;
							break;
						}
					}

					if (isEnemyHere)
					{
						this.Flags.set("IsEnemyHereDialogShown", true);

						foreach( id in this.Contract.m.UnitsSpawned )
						{
							local p = this.World.getEntityByID(id);

							if (p != null && p.isAlive())
							{
							}
						}

						if (this.Flags.get("IsRatBeast"))
						{
							this.Contract.setScreen("RatBeastAttack");
						}
						else
						{
							this.Contract.setScreen("DefaultAttack");
						}

						this.World.Contracts.showActiveContract();
					}
				}
				else if (this.Flags.get("IsKidnapping") && !this.Flags.get("IsKidnappingInProgress") && this.Contract.m.UnitsSpawned.len() == 1)
				{
					local p = this.World.getEntityByID(this.Contract.m.UnitsSpawned[0]);

					if (p != null && p.isAlive() && !p.isHiddenToPlayer() && !p.getController().hasOrders())
					{
						local c = p.getController();
						c.getBehavior(this.Const.World.AI.Behavior.ID.Attack).setEnabled(true);
						c.getBehavior(this.Const.World.AI.Behavior.ID.Flee).setEnabled(true);
						this.Contract.m.Kidnapper = this.WeakTableRef(p);
						this.Flags.set("IsKidnappingInProgress", true);
						this.Flags.set("KidnappingTooLate", this.Time.getVirtualTimeF() + 60.0);
						this.Contract.setScreen("Kidnapping1");
						this.World.Contracts.showActiveContract();
						this.Contract.setState("Kidnapping");
					}
				}

				if (this.Flags.get("IsMilitia") && !this.Flags.get("IsMilitiaDialogShown"))
				{
					this.Flags.set("IsMilitiaDialogShown", true);
					this.Contract.setScreen("Militia1");
					this.World.Contracts.showActiveContract();
				}
			}

			function onRetreatedFromCombat( _combatID )
			{
				this.Flags.set("HadCombat", true);
			}

			function onCombatVictory( _combatID )
			{
				this.Flags.set("HadCombat", true);
			}

		});
		this.m.States.push({
			ID = "Kidnapping",
			function start()
			{
				this.Contract.m.BulletpointsObjectives = [
					"Спасти угнанных пленников",
					"Вернуться в " + this.Contract.m.Home.getName()
				];
				this.Contract.m.Home.getSprite("selection").Visible = false;
				this.World.FactionManager.getFaction(this.Contract.getFaction()).setActive(false);

				if (this.Contract.m.Kidnapper != null && !this.Contract.m.Kidnapper.isNull())
				{
					this.Contract.m.Kidnapper.getSprite("selection").Visible = true;
				}
			}

			function update()
			{
				if (this.Contract.m.Kidnapper == null || this.Contract.m.Kidnapper.isNull() || !this.Contract.m.Kidnapper.isAlive())
				{
					if (this.Time.getVirtualTimeF() - this.World.Events.getLastBattleTime() <= 5.0)
					{
						this.Flags.set("IsKidnapping", false);
						this.Contract.setScreen("Kidnapping2");
					}
					else
					{
						this.Contract.setScreen("Kidnapping3");
					}

					this.World.Contracts.showActiveContract();
					this.Contract.setState("Return");
				}
				else if (this.Contract.m.Kidnapper.isHiddenToPlayer() && this.Time.getVirtualTimeF() > this.Flags.get("KidnappingTooLate"))
				{
					this.Contract.setScreen("Kidnapping3");
					this.World.Contracts.showActiveContract();
					this.Contract.setState("Return");
				}
			}

			function onRetreatedFromCombat( _combatID )
			{
				this.Flags.set("HadCombat", true);
			}

			function onCombatVictory( _combatID )
			{
				this.Flags.set("HadCombat", true);
			}

		});
		this.m.States.push({
			ID = "Return",
			function start()
			{
				this.Contract.m.BulletpointsObjectives = [
					"Вернуться в " + this.Contract.m.Home.getName()
				];
				this.Contract.m.Home.getSprite("selection").Visible = true;
				this.World.FactionManager.getFaction(this.Contract.getFaction()).setActive(true);

				if (this.Contract.m.Kidnapper != null && !this.Contract.m.Kidnapper.isNull())
				{
					this.Contract.m.Kidnapper.getSprite("selection").Visible = false;
				}
			}

			function update()
			{
				if (this.Contract.isPlayerAt(this.Contract.m.Home))
				{
					local locations = this.Contract.m.Home.getAttachedLocations();
					local numLocations = 0;

					foreach( l in locations )
					{
						if (l.isActive() && !l.isMilitary() && l.isUsable())
						{
							numLocations = ++numLocations;
						}
					}

					if (numLocations == 0 || this.Flags.get("ActiveLocations") - numLocations >= 2)
					{
						if (this.Flags.get("IsKidnapping") && this.Flags.get("IsKidnappingInProgress"))
						{
							this.Contract.setScreen("Failure2");
						}
						else
						{
							this.Contract.setScreen("Failure1");
						}
					}
					else if (this.Flags.get("ActiveLocations") - numLocations >= 1)
					{
						if (this.Flags.get("IsKidnapping") && this.Flags.get("IsKidnappingInProgress"))
						{
							this.Contract.setScreen("Success4");
						}
						else
						{
							this.Contract.setScreen("Success2");
						}
					}
					else if (this.Flags.get("IsKidnapping") && this.Flags.get("IsKidnappingInProgress"))
					{
						this.Contract.setScreen("Success3");
					}
					else
					{
						this.Contract.setScreen("Success1");
					}

					this.World.Contracts.showActiveContract();
				}
			}

		});
	}

	function createScreens()
	{
		this.importScreens(this.Const.Contracts.NegotiationDefault);
		this.importScreens(this.Const.Contracts.Overview);
		this.m.Screens.push({
			ID = "Task",
			Title = "Переговоры",
			Text = "[img]gfx/ui/events/event_20.png[/img]{%employer% стоит над картой, разложенной на столе, и водит пальцем по едва заметным тропам. Услышав ваши шаги, он поднимает взгляд.%SPEECH_ON%Смотри сюда, наёмник.%SPEECH_OFF%Он тычет пальцем в южную окраину.%SPEECH_ON%Три дня назад здесь нашли крестьянина. Крови в нём почти не осталось, а вокруг — следы, каких не оставляет ни один зверь: глубокие царапины от когтей, тонкие борозды хвоста и мерзкий запах. Скавены прощупывают почву.%SPEECH_OFF%Он выпрямляется и скрещивает руки.%SPEECH_ON%В открытую эти твари не пойдут — вылезут из нор, старых погребов и канав, оттуда, где их никто не ждёт. Ты должен быть там, где они вылезут, и остановить их, пока они не сожрали весь урожай и половину жителей в придачу. Говори, берёшься?%SPEECH_OFF% | В комнате тяжело пахнет воском и потом. %employer% сидит у открытого окна, но не смотрит на улицу — он прислушивается.%SPEECH_ON%Слышишь?%SPEECH_OFF%Вы молчите, а он качает головой.%SPEECH_ON%Тишину, вот что я слышу. А должны быть ругань пьяниц, скрип колёс, детский плач. Скавены вырезали целый хутор в паре лиг отсюда. Никто не ушёл. Теперь они наверняка придут сюда.%SPEECH_OFF%Он поворачивается к вам — во взгляде не страх, а злая решимость.%SPEECH_ON%Мне нужно, чтобы ты встретил их раньше, чем они доберутся до нас. Убей каждого, кто сунет нос в мои поля. Заплачу сполна. Что скажешь?%SPEECH_OFF% | На столе давно остыл ужин — %employer% так и не притронулся к нему. Он отодвигает тарелку в сторону и кладёт перед вами тёмную от крови дощечку.%SPEECH_ON%Взял на столе мельника. Когда его нашли, он был ещё жив, но речи уже лишился — только резал это ножом.%SPEECH_OFF%Вы берёте дощечку — на ней выцарапан кривой знак, похожий на переломанный крысиный хвост.%SPEECH_ON%Я видел такой на сожжённых амбарах. Это их метка. Скавены собирают силы — уже не просто шайка, целый выводок. Нам нужен не сторож у ворот, а тот, кто выйдет в поля и перебьёт их всех.%SPEECH_OFF%Он протягивает руку с тяжёлым кошелём.%SPEECH_ON%Кроны есть. И люди, которые их заработают. Ты будешь этим человеком?%SPEECH_OFF% | Едва вы переступаете порог, как %employer% поднимает ладонь, призывая помолчать, и застывает в ожидании. Через мгновение из-под пола доносится слабый скребущий звук — кто-то копается под домом. Он смотрит на вас в упор.%SPEECH_ON%Каждую ночь. Сначала думали — крысы, обычные. Но крысы не утаскивают овец целиком и не оставляют таких царапин на камнях. Скавены уже под нами. Ждут сигнала. Или пока голод их не погонит.%SPEECH_OFF%Он кивает на люк в углу.%SPEECH_ON%Этот ход ведёт к старой канаве. Полезут из неё сразу в дом — мы и закричать не успеем. Перехвати их раньше, за это я и заплачу. Ну что, берёшься?%SPEECH_OFF% | %employer% стоит, прислонившись к столбу на крыльце. Вокруг суетятся горожане, но никто не подходит ближе, чем на десять шагов.%SPEECH_ON%Я не люблю говорить лишнего, наёмник. Скажу коротко.%SPEECH_OFF%Он кивает в сторону поля, где чернеют выжженные круги.%SPEECH_ON%Там были дома. Там были люди. Сейчас там только пепел и запах, от которого воротит. Скавены приходят не за едой — им нужна земля для нового логова, и этот город приглянулся им больше прочих. Докажи им, что это место уже занято.%SPEECH_OFF%Он взвешивает на ладони туго набитый мешочек, но в руки не отдаёт.%SPEECH_ON%Станет твоим, когда я увижу их черепа на кольях. Ты в деле?%SPEECH_OFF% | За окном слышны крики и гомон толпы. %employer% закрывает окно и задвигает засов.%SPEECH_ON%Не хочу, чтобы эти крики отвлекали тебя от сути.%SPEECH_OFF%Он подходит к столу, где лежат обрывки карт и окровавленный нож.%SPEECH_ON%Вчера скавены прорвали оборону на восточном пастбище. Два десятка голов скота и пастух — ни туш, ни тела. Угнали всё, до последней овцы. Они не грабят. Они собирают... материал.%SPEECH_OFF%Он смотрит вам прямо в глаза.%SPEECH_ON%Убить их всех я от тебя не потребую. Сделай так, чтобы они больше к нам не возвращались. За это заплачу больше обычного. Согласен?%SPEECH_OFF% | Огарок свечи на столе оплыл до самого основания — %employer% не спал всю ночь. Навалившись грудью на стол, он растирает виски.%SPEECH_ON%У меня было три дозорных. Два мертвы. Третий не говорит, а только смеётся и грызёт пальцы.%SPEECH_OFF%Он поднимает голову.%SPEECH_ON%Скавены уже здесь. Не в городе — вокруг. Они ждут, когда мы выдохнемся. Но я не собираюсь сидеть сложа руки, пока они придут. Отправляю тебя на охоту. Выйди в окрестности, найди их отряды и убей всех, кто носит шерсть и хвост.%SPEECH_OFF%Он открывает шкатулку с кронами.%SPEECH_ON%Мне есть чем заплатить. Только скажи \'да\' — и можешь начинать.%SPEECH_OFF% | В комнате тишина. %employer% стоит у стены, на которой углём начерчены какие-то руны. Он оборачивается и показывает перевязанную руку.%SPEECH_ON%В подвал вчера полез сам. Зря.%SPEECH_OFF%Он приподнимает край повязки, обнажая рваную рану.%SPEECH_ON%Скавен успел меня цапнуть. Но и я успел отрубить ему башку. Вопрос в том, сколько их ещё сидит в норах вокруг города.%SPEECH_OFF%Он подходит ближе, и в его голосе появляется сталь.%SPEECH_ON%Мне нужен тот, кто пойдёт не в мой подвал, а в поля — найдёт их норы и выкурит гадин оттуда огнём и железом. Ты умеешь делать это, наёмник? Ответь сейчас.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{Сколько же %townname% готов заплатить за свою безопасность? | Это должно стоить немало крон, верно?}",
					function getResult()
					{
						return "Negotiation";
					}

				},
				{
					Text = "{Боюсь, вам придётся справляться самим. | Сейчас у нас есть более важные дела. | Желаю вам удачи — мы не будем в этом участвовать.}",
					function getResult()
					{
						if (this.Math.rand(1, 100) <= 60)
						{
							this.World.Contracts.removeContract(this.Contract);
							return 0;
						}
						else
						{
							return "Plea";
						}
					}

				}
			],
			function start()
			{
			}

		});
		this.m.Screens.push({
			ID = "Plea",
			Title = "Переговоры",
			Text = "[img]gfx/ui/events/event_43.png[/img]{К чёрту этого нанимателя и его предложение. Но на улице вас встречает толпа крестьян. Каждый несёт какую-то свою \'ценность\': куриц, дешёвые ожерелья, изношенную одежду, ржавые кузнечные инструменты... Один из них, прижимая к груди пару куриц, выходит вперёд.%SPEECH_ON%Пожалуйста! Вы не можете уйти! Вы должны помочь нам!%SPEECH_OFF%%randombrother% смеётся, но вы вынуждены признать — бедняки умеют задеть за живое. Может, стоит остаться и помочь? | Выходя от несостоявшегося нанимателя, вы сталкиваетесь с женщиной, ожидающей вас. Её окружает толпа детей, носящихся вокруг, ползающих меж её ног. На руках она держит младенца, сосущего грудь.%SPEECH_ON%Наёмник, прошу, ты не можешь оставить нас! Этот город нуждается в тебе! Дети нуждаются в тебе!%SPEECH_OFF%Она на миг замолкает, затем откидывает вторую полу рубахи. Это и распутно, и соблазнительно одновременно.%SPEECH_ON%Я нуждаюсь в тебе...%SPEECH_OFF%Вы вскидываете руку, останавливая её, а заодно вытирая внезапно вспотевший лоб. Быть может, помочь этим... решительным людям — не такая уж плохая идея? | Вы уже собираетесь покидать %townname%, когда на вас несётся маленький щенок. Он лает и тут же начинает лизать ваши сапоги. За ним во весь дух бежит паренёк. Он догоняет вас, опускается на землю и крепко обнимает щенка.%SPEECH_ON%Ох, {Пушок | Черныш | Тузик}, я так тебя люблю!%SPEECH_OFF%Перед глазами встаёт картина: скавены убивают ребёнка и его питомца. У вас есть дела поважнее, чем изображать из себя городового, но щенок просто лижет лицо мальчишки, а тот смеётся.%SPEECH_ON%Ха-ха-ха! Мы ведь всегда будем вместе, правда? Всегда!%SPEECH_OFF%Проклятье. | Выходя из особняка несостоявшегося нанимателя, вы сталкиваетесь с незнакомцем.%SPEECH_ON%Господин, я слышал, что ты отклонил его предложение. Это позор, вот что я хочу сказать. Я думал, в этом мире хватает хороших людей, но, видимо, ошибался. Что ж, счастливого пути... хотя бы помолись за нас.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = false,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{Проклятье, мы не бросим этих людей на погибель. | Ладно, ладно, мы не бросим %townname%. По крайней мере, поговорим об оплате.}",
					function getResult()
					{
						return "Negotiation";
					}

				},
				{
					Text = "{Уверен, вы выкрутитесь. Прочь с дороги. | Я не собираюсь рисковать отрядом \'%companyname%\' ради каких-то недокормленных крестьян!}",
					function getResult()
					{
						this.World.Contracts.removeContract(this.Contract);
						return 0;
					}

				}
			],
			function start()
			{
			}

		});
		this.m.Screens.push({
			ID = "RatBeastAttack",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/rat_event_05.png[/img]{К вам подбегает крестьянин, запыхавшийся и с разорванными штанинами. Он путается в словах и указывает рукой себе за спину.%SPEECH_ON%Волки... нет, крысы! Огромные крысы на четырёх лапах!%SPEECH_OFF%Вы смотрите туда, откуда он бежал. Из высокой травы одна за другой выскакивают длинные тощие твари с рыжевато-бурыми мордами и круглыми ушами. Волкокрысы — стая целая, и бегут они куда быстрее человека. Уходить уже поздно — остаётся встретить их строем. | С окраин доносится визг скота и сухое щёлканье челюстей, которого не издаст ни одна собака. Следом слышится топот десятков лап. Волкокрысы уже близко: стая несётся к фермам, перемахивая через плетни и не задерживаясь в кустах. Похоже, скавены решили погнать вперёд зверей, а сами подождать в стороне. Тем лучше — начнём с зверей. | У края поля стоит местный охотник с луком. Стрела на тетиве, но плечи у него напряжены.%SPEECH_ON%Слышите? Это не волки. У волков такого тявканья не бывает.%SPEECH_OFF%Из кустов выдвигается длинная морда с рыжеватыми ушами и тонкими усами. За ней — вторая, третья, и скоро вся межевая полоса кишит длинными серыми телами. Охотник прищуривается и натягивает тетиву.%SPEECH_ON%Bроню проверь, командир. Без железа на теле их кровь заразна — чума в ней.%SPEECH_OFF%Он выпускает стрелу — одна тварь падает, но остальные уже срываются вперёд. Бегут быстро: до нашего строя им осталось пара вздохов. | У кромки леса раздаётся лязг железа и короткие хриплые команды. Скавены выгоняют на поле волкокрысов и гонят их копьями в вашу сторону. Звери рычат и кидаются назад, но под остриём копий всё равно бегут вперёд. Сами хозяева остаются у деревьев — смотрят и ждут. Пусть смотрят. Их звери сейчас перестанут бегать.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "К оружию!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "DefaultAttack",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/rat_event_07.png[/img]Скавены уже близко! Приготовьтесь к битве, защищайте город!",
			Image = "",
			List = [],
			Options = [
				{
					Text = "К оружию!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "ItsOver",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/event_22.png[/img]{Битва окончена, ваши люди отдыхают, воспользовавшись долгожданной передышкой. %employer% будет ждать вас в городе. | Вы осматриваете мертвецов, разбросанных по полю боя. Это жуткое зрелище, но почему-то придаёт вам бодрости. Ужасные холмы мёртвых тел напоминают о всех тех жизнях, которые вам ещё предстоит забрать в жертву этому жестокому миру. Таким, как %employer%, стоило бы посмотреть на это своими глазами — да только они никогда этого не сделают. А вам ещё предстоит вернуться к нему. | Поле усеяно плотью, костями и залито кровью... и трудно понять, где кончается одно тело и начинается другое. Вороны кружат над землёй, их тени скользят по мёртвым телам — птицы ждут своей трапезы. %randombrother% подходит и спрашивает, не пора ли возвращаться к нанимателю. %employer% ждёт. Вы отворачиваетесь от поля битвы и киваете. | Поле боя похоже на причудливые руины, сложенные из мёртвых тел. Будто это и есть их настоящая форма — окоченевшая и спокойная, — и вся жизнь чередой непрерывных ошибок вела их к этому уделу. %randombrother% подходит и спрашивает, всё ли с вами в порядке. Честно говоря, вы не уверены, но отвечаете, что пришла пора возвращаться. %employer% ждёт вас. | Земля усеяна искорёженными, окоченевшими телами — битва сама решила, чья очередь пришла. Отрубленные головы лежат почти умиротворённо. Вы надеетесь, что когда-нибудь и вы обретёте столь же быструю смерть... хотя другая половина вас надеется, что такая участь ждёт ваших врагов.\n\n%randombrother% подходит и спрашивает, какие будут приказы. Вы отводите взгляд от поля боя и говорите, что отряду \'%companyname%\' пора готовиться к возвращению. %employer% ждёт вас.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Мы возвращаемся в город!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "ItsOverDidNothing",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/event_30.png[/img]Воздух полон дыма и едкого запаха горящего дерева. %townname% вручил свою судьбу в руки отряда \'%companyname%\' — и это стало ужасной ошибкой.",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Всё пошло не по плану...",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Militia1",
			Title = "%townname%",
			Text = "[img]gfx/ui/events/event_80.png[/img]{Вы готовитесь оборонять поселение %townname% — под ваше начало переходит местное ополчение. Они готовы выполнять ваши приказы и спрашивают лишь, где им место в строю. | Местное ополчение присоединилось к битве! Это не бойцы, а сброд, но всё же и они могут пригодиться. Вопрос в том, куда их отправить? | Ополчение поселения %townname% присоединяется к вам! Правда, это лишь толпа плохо вооружённых неумёх, зато решимость защищать свои дома и лачуги у них большая. Они готовы выполнять ваши приказы — только укажите, где им встать. | Вы не одиноки в этой битве! Ополчение поселения %townname% присоединяется к вам. Они хотят драться и спрашивают, где более всего нужны.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "В строй! Слушать мою команду!",
					function getResult()
					{
						return "Militia2";
					}

				},
				{
					Text = "Защищайте сам город %townname%.",
					function getResult()
					{
						local home = this.Contract.m.Home;
						local party = this.World.FactionManager.getFaction(this.Contract.getFaction()).spawnEntity(home.getTile(), "Ополчение поселения " + home.getName(), false, this.Const.World.Spawn.Militia, home.getResources() * 0.7);
						party.getSprite("banner").setBrush(home.getBanner());
						party.setDescription("Храбрые люди, готовые отдать жизнь за свои дома. Крестьяне, ремесленники, мастеровые — но ни одного настоящего воина.");
						party.setFootprintType(this.Const.World.FootprintsType.Militia);
						this.Contract.m.Militia = this.WeakTableRef(party);
						local c = party.getController();
						local guard = this.new("scripts/ai/world/orders/guard_order");
						guard.setTarget(home.getTile());
						guard.setTime(300.0);
						local despawn = this.new("scripts/ai/world/orders/despawn_order");
						c.addOrder(guard);
						c.addOrder(despawn);
						return 0;
					}

				},
				{
					Text = "Защищайте окраины города %townname%.",
					function getResult()
					{
						local home = this.Contract.m.Home;
						local party = this.World.FactionManager.getFaction(this.Contract.getFaction()).spawnEntity(home.getTile(), "Ополчение поселения " + home.getName(), false, this.Const.World.Spawn.Militia, home.getResources() * 0.7);
						party.getSprite("banner").setBrush(home.getBanner());
						party.setDescription("Храбрые люди, готовые отдать жизнь за свои дома. Крестьяне, ремесленники, мастеровые — но ни одного настоящего воина.");
						party.setFootprintType(this.Const.World.FootprintsType.Militia);
						this.Contract.m.Militia = this.WeakTableRef(party);
						local c = party.getController();
						local locations = home.getAttachedLocations();
						local targets = [];

						foreach( l in locations )
						{
							if (l.isActive() && !l.isMilitary() && l.isUsable())
							{
								targets.push(l);
							}
						}

						local guard = this.new("scripts/ai/world/orders/guard_order");
						guard.setTarget(targets[this.Math.rand(0, targets.len() - 1)].getTile());
						guard.setTime(300.0);
						local despawn = this.new("scripts/ai/world/orders/despawn_order");
						c.addOrder(guard);
						c.addOrder(despawn);
						return 0;
					}

				},
				{
					Text = "Спрячьтесь где-нибудь и не мешайте нам.",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Militia2",
			Title = "В %townname%",
			Text = "[img]gfx/ui/events/event_80.png[/img]Раз уж вы берёте ополченцев под своё начало, они спрашивают, какое оружие им выбрать для предстоящего боя.",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Возьмите луки и стреляйте из-за наших спин.",
					function getResult()
					{
						for( local i = 0; i != 4; i = ++i )
						{
							local militia = this.World.getGuestRoster().create("scripts/entity/tactical/humans/militia_guest_ranged");
							militia.setFaction(1);
							militia.setPlaceInFormation(19 + i);
							militia.assignRandomEquipment();
						}

						return 0;
					}

				},
				{
					Text = "Возьмите мечи и щиты, вы будете сражаться в первых рядах.",
					function getResult()
					{
						for( local i = 0; i != 4; i = ++i )
						{
							local militia = this.World.getGuestRoster().create("scripts/entity/tactical/humans/militia_guest");
							militia.setFaction(1);
							militia.setPlaceInFormation(19 + i);
							militia.assignRandomEquipment();
						}

						return 0;
					}

				},
				{
					Text = "Берите что хотите.",
					function getResult()
					{
						for( local i = 0; i != 4; i = ++i )
						{
							local militia;

							if (this.Math.rand(0, 1) == 0)
							{
								militia = this.World.getGuestRoster().create("scripts/entity/tactical/humans/militia_guest");
							}
							else
							{
								militia = this.World.getGuestRoster().create("scripts/entity/tactical/humans/militia_guest_ranged");
							}

							militia.setFaction(1);
							militia.setPlaceInFormation(19 + i);
							militia.assignRandomEquipment();
						}

						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "MilitiaVolunteer",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/event_80.png[/img]{После сражения к вам подходит один из ополченцев и, кланяясь, просит принять его в отряд.%SPEECH_ON%Господин, мои дела в городе %townname% закончены. А доблесть отряда \'%companyname%\' воистину велика! Так что, если позволишь, я бы хотел сражаться рядом с тобой и твоими людьми.%SPEECH_OFF% | После битвы к вам подходит один из ополченцев поселения %townname% и заявляет, что с радостью останется в отряде \'%companyname%\'. Ему понравилось, как дерутся ваши бойцы; кроме того, в городском ополчении ему так и не заплатили как следует.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Добро пожаловать в \'%companyname%\'!",
					function getResult()
					{
						return 0;
					}

				},
				{
					Text = "В отряде нет места для тебя.",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Kidnapping1",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/event_30.png[/img]{Пока вы ищете скавенов, к вам подбегает крестьянин. Он рассказывает, что неподалёку грызуны напали на людей и увели нескольких человек в плен. Вы недоумённо качаете головой. Как им удалось проскочить мимо вас? Крестьянин беспомощно разводит руками.%SPEECH_ON%Я думал, вы должны нам помогать. Почему вы ничего не сделали?%SPEECH_OFF%На вопрос, куда они направились, он лишь пожимает плечами. Время уходит — если поторопиться, пленников ещё можно догнать. | Человек в лохмотьях с обломанными вилами в руках бежит к вашему отряду. Он падает и рыдает у ваших ног.%SPEECH_ON%Скавены напали! Где вы были? Они убивают людей... жгут дома... и... и взяли пленных! Пожалуйста, спасите их!%SPEECH_OFF%Вы и %randombrother% переглядываетесь, и вы киваете.%SPEECH_ON%Готовь людей. Догоним этих крыс, пока они не скрылись.%SPEECH_OFF% | Вы всматриваетесь в горизонт, выискивая хоть какой-то след скавенов. Внезапно %randombrother% подходит к вам, ведя за руку женщину. Она рассказывает, что крысы уже напали, перебили многих крестьян, а остальных погнали с собой. %randombrother% кивает в её сторону и смотрит на вас.%SPEECH_ON%Похоже, они проскользнули мимо нас, командир.%SPEECH_OFF%Выход остаётся один — догнать их и вернуть пленных. | Неподалёку от поселения под названием %townname% вы ожидаете нападения скавенов. Вы полагали, что справиться с ними будет несложно, но появление взъерошенного крестьянина говорит об обратном. Он рассказывает, что мародёры ударили по окраинам: перебили всех, кого смогли, а нескольких мужчин, женщин и детей забрали с собой. Крестьянин то ли пьян, то ли в шоке — он невнятно шепчет:%SPEECH_ON%Верни... верни их, а?%SPEECH_OFF% | Крестьяне подбегают к отряду, окружают и начинают кричать.%SPEECH_ON%Я думал, мы платим вам, чтобы вы нас защищали! Где вы были?%SPEECH_OFF%Они в крови, многие полураздеты. У одной женщины разорвана рубаха на груди, но ей сейчас не до приличий. Вы просите говорить по одному. Мужчина, опирающийся на костыль, объясняет, что скавены уже дошли до ближайшей деревушки. Они перебили всех, кого смогли, а потом, утолив жажду крови, увели остальных в плен. Вы киваете.%SPEECH_ON%Мы вернём их.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Вперёд, догоним их!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Kidnapping2",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_08.png[/img]{Вложив меч в ножны, вы велите освободить пленных. Ошеломлённые крестьяне одни за другими выбираются из собачьих клеток; ваши люди снимают с них цепи и кожаные петли. Они благодарят вас за своевременное прибытие и за возмездие, которое вы обрушили на скавенов. | Скавены перебиты все до единого. Вы посылаете людей обыскать окрестности и разыскать пленных. Невольники собираются в кучу, обнимаются и плачут, не веря, что выжили. | Убив последних крыс, вы велите отряду освободить угнанных скавенами невольников. Освобождённые подходят к вам по очереди: кто-то целует вам руки, кто-то падает к ногам. Вы просто велите им возвращаться в поселение %townname% — и сами собираетесь туда же.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Похоже, всё кончено.",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Kidnapping3",
			Title = "Неподалёку от поселения %townname%",
			Text = "[img]gfx/ui/events/event_53.png[/img]{К сожалению, скавены скрылись с пленниками. Пусть боги сжалятся над этими беднягами. | Вы не справились — не смогли спасти этих бедных крестьян. Теперь только боги ведают, какая судьба им уготована. | К сожалению, крысы-мародёры скрылись с пленными. Теперь этим беднягам придётся надеяться только на удачу — а от скавенов хорошего ждать не приходится. | Скавены ушли — и забрали пленников с собой. Вы понятия не имеете, где они теперь, но хорошего ждать нечего. Рабство. Пытки. Смерть. Сложно сказать, что хуже.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "{%townname% и его жители этого не оценят... | Быть может, их удастся выкупить...}",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Success1",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_04.png[/img]{Приветствуя вас, %employer% выглядит весьма самодовольно.%SPEECH_ON%Дело сделано.%SPEECH_OFF%Он кивает, опрокидывая в себя кубок вина, не считая нужным предложить его вам.%SPEECH_ON%Да. Город будет вечно благодарен тебе за помощь. Эта благодарность имеет и... денежное выражение.%SPEECH_OFF%Он показывает на угол комнаты, где стоит шкатулка с кронами.%SPEECH_ON%%reward% крон, как мы и договаривались. Ещё раз спасибо, наёмник.%SPEECH_OFF% | %employer% приветствует вас по возвращении, предлагая кубок вина.%SPEECH_ON%Выпей, наёмник, ты заслужил.%SPEECH_OFF%У вина особенный вкус... победный, если так можно сказать о вкусе. Ваш наниматель ходит вокруг своего стола, не находя себе места от радости.%SPEECH_ON%Ты смог защитить город, как и обещал! Я весьма впечатлён!%SPEECH_OFF%Он кивает и указывает кубком на деревянный сундучок.%SPEECH_ON%Более чем впечатлён.%SPEECH_OFF%Внутри сияет приятная горка золотых монет. | %employer% приглашает вас в свой кабинет.%SPEECH_ON%Знаешь, я смотрел из окна и видел всё, что происходило... ну, большую часть. Лучшую часть, я полагаю.%SPEECH_OFF%Вы поднимаете бровь.%SPEECH_ON%О, не смотри на меня так. Не думаю, что это плохо — наслаждаться подобным. Мы ведь живы, верно? Хорошие парни победили.%SPEECH_OFF%Вы поднимаете другую бровь.%SPEECH_ON%Ну... в любом случае, твоя плата, как и было обещано.%SPEECH_OFF%Он вручает вам сундучок. %reward% крон. | Возвратившись к нанимателю, вы обнаруживаете, что почти все его вещи собраны и всё готово к отъезду. Шутя, вы принимаете обеспокоенный вид.%SPEECH_ON%Куда-то торопишься?%SPEECH_OFF%%employer% опускается в своё кресло.%SPEECH_ON%У меня были... сомнения, наёмник. Осуждаешь меня? Дело твоё, но не стоит сомневаться в моей платёжеспособности.%SPEECH_OFF%Он проводит рукой по столу. На его краю лежит кошель, полный золота.%SPEECH_ON%%reward% крон, как и договаривались.%SPEECH_OFF% | %employer% поднимается со своего кресла, приветствуя вас. Он неловко, но искренне кланяется. Кивает головой на окно, из которого доносится восторженный гул крестьянских голосов.%SPEECH_ON%Слышишь? Ты заслужил это, наёмник. Люди полюбили тебя.%SPEECH_OFF%Вы киваете, но пришли вы сюда не ради любви простого народа.%SPEECH_ON%Кажется, я заслужил кое-что ещё?%SPEECH_OFF%%employer% улыбается.%SPEECH_ON%Человек дела. Готов поспорить, именно это обеспечивает тебе... превосходство. Разумеется, ты заслужил ещё и это.%SPEECH_OFF%Он поднимает деревянный сундучок, ставит на стол и открывает крышку. Сияние золотых монет наполняет ваше сердце радостью. | %employer% смотрит в окно, когда вы входите. Он витает в мечтах, подперев голову рукой. Вы прерываете его раздумья.%SPEECH_ON%Обо мне думаешь?%SPEECH_OFF%Он усмехается и игриво кладёт руку на сердце.%SPEECH_ON%Ты воистину мужчина моей мечты, наёмник.%SPEECH_OFF%Он пересекает комнату, берёт шкатулку с книжной полки, ставит её на стол и отпирает. Славная горка золотых монет предстаёт перед вашим взором. %employer% ухмыляется.%SPEECH_ON%А о чём мечтаешь ты?%SPEECH_OFF% | %employer% расположился за своим столом.%SPEECH_ON%Я видел многое. Смерть, убийства...%SPEECH_OFF%Вы присаживаетесь.%SPEECH_ON%Надеюсь, тебе понравилось представление. Просмотр платный, разумеется.%SPEECH_OFF%%employer% кивает, берёт увесистый кошель и передаёт его вам.%SPEECH_ON%Я бы заплатил чуть больше за выход на бис, но не уверен, что казна нашего городка выдержит это.%SPEECH_OFF%}",
			Image = "",
			Characters = [],
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Отряд \'%companyname%\' найдёт этому применение. | Оплата за трудную работу.}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion());
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractSuccess, "Защитил город от скавенов");
						this.World.Contracts.finishActiveContract();

					}

				}
			],
			function start()
			{
				this.Contract.m.Reward = this.Contract.m.Payment.getOnCompletion();
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Reward + "[/color] крон"
				});
			}

		});
		this.m.Screens.push({
			ID = "Success2",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_30.png[/img]{%employer% стоит у распахнутого окна. Увидев вас, он молча кивает и показывает куда-то за окраины.%SPEECH_ON%Видишь это?%SPEECH_OFF%Вы встаёте рядом и смотрите туда же. Горизонт затянут дымом. Об этом вы и говорите.%SPEECH_ON%Верно, дым. Я нанял тебя, чтобы скавены не смогли... дымить, верно? Впрочем... большая часть города всё ещё цела.%SPEECH_OFF%Он бросает вам кошель.%SPEECH_ON%Хорошая работа, наёмник. Просто... недостаточно качественная.%SPEECH_OFF% | Когда вы вернулись, %employer% выглядит одновременно счастливым и грустным, пьяным и трезвым. В общем, не таким, каким вы хотели бы его видеть.%SPEECH_ON%Хорошая работа, наёмник. Ты уложил этих крыс в землю. Но должен заметить, что они сожгли часть построек на окраине.%SPEECH_OFF%Вы киваете. Не стоит лгать о том, что вы не можете скрыть.%SPEECH_ON%Вот твоя плата, но ты должен понимать, что для восстановления поселения нужны деньги. И, очевидно, они будут взяты из твоего кошелька...%SPEECH_OFF% | Вернувшись, вы видите, что %employer% ссутулился в кресле.%SPEECH_ON%Большинство жителей славного города %townname% счастливы, но всё же не все. Думаю, ты и сам догадываешься, о ком я говорю — вопрос, разумеется, риторический. Скавенам удалось спалить часть построек на окраине.%SPEECH_OFF%Он тяжело вздыхает и проводит ладонью по лицу.%SPEECH_ON%Мне нужны деньги, чтобы отстроить то, что крысы разорили. Так что, уверен, ты поймёшь, почему в твоём кошельке будет меньше монет...%SPEECH_OFF%Вы пожимаете плечами. Ничего не поделаешь. | %employer% стоит у книжной полки, берёт оттуда книгу и раскрывает её на столе.%SPEECH_ON%Здесь подсчёты. Вряд ли ты в них разберёшься, но говорят они вот о чём: скавенам удалось уничтожить часть города, и теперь мне нужно золото, чтобы отстроить всё заново. У меня нет такого количества крон. Уверен, ты понимаешь, к чему я веду.%SPEECH_OFF%Вы киваете, соглашаясь с очевидным. %employer% продолжает:%SPEECH_ON%Я вычту их из твоей платы.%SPEECH_OFF%%employer% взмахом руки указывает на кошель на краю стола. Спорить об оплате нет смысла. Вы берёте его и уходите.}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Но это лишь половина того, о чём мы договаривались! | Ничего не поделаешь...}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion() / 2);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractPoor, "Защитил город от скавенов");
						this.World.Contracts.finishActiveContract();

					}

				}
			],
			function start()
			{
				this.Contract.m.Reward = this.Contract.m.Payment.getOnCompletion() / 2;
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Reward + "[/color] крон"
				});
				this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/rat_raided_situation"), 3, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Success3",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_04.png[/img]{Приветствуя вас, %employer% выглядит весьма самодовольно.%SPEECH_ON%Дело сделано.%SPEECH_OFF%Он кивает, опрокидывая в себя кубок вина, не считая нужным предложить его вам.%SPEECH_ON%Да. Город будет благодарен тебе за помощь — и благодарность эта имеет денежное выражение. Правда, не в полном размере.%SPEECH_OFF%Он кивает в угол комнаты, где стоит шкатулка с кронами.%SPEECH_ON%Здесь %reward% крон. Остальное пойдёт родным тех бедняг, что попали в плен. Как-то им тоже надо жить.%SPEECH_OFF% | %employer% приветствует вас по возвращении, предлагая кубок вина.%SPEECH_ON%Выпей, наёмник, ты заслужил.%SPEECH_OFF%У вина особенный вкус... победный, если так можно сказать о вкусе. Ваш наниматель ходит вокруг своего стола, не находя себе места от радости.%SPEECH_ON%Ты смог защитить город, как и обещал! Я весьма впечатлён!%SPEECH_OFF%Он кивает и указывает кубком на деревянный сундучок.%SPEECH_ON%Более чем впечатлён.%SPEECH_OFF%Внутри сияет приятная горка золотых монет.%SPEECH_ON%Какой позор, что эти крестьяне были пленены. Я вычел соответствующую сумму из твоей платы...%SPEECH_OFF% | %employer% приглашает вас в свой кабинет.%SPEECH_ON%Знаешь, я смотрел из окна и видел всё, что происходило... ну, большую часть. Лучшую часть, я полагаю.%SPEECH_OFF%Вы поднимаете бровь.%SPEECH_ON%О, не смотри на меня так. Не думаю, что это плохо — наслаждаться подобным. Мы ведь живы, верно? Хорошие парни победили.%SPEECH_OFF%Вы поднимаете другую бровь.%SPEECH_ON%Ну... в любом случае, твоя плата, как и было обещано. Да, я слышал, что несколько крестьян были пленены. Часть денег отойдёт семьям тех, кого увели.%SPEECH_OFF%Он вручает вам шкатулку. %reward% крон. | Возвратившись к нанимателю, вы обнаруживаете, что почти все его вещи собраны и всё готово к отъезду. Шутя, вы принимаете обеспокоенный вид.%SPEECH_ON%Куда-то торопишься?%SPEECH_OFF%%employer% опускается в своё кресло.%SPEECH_ON%У меня были... сомнения, наёмник. Осуждаешь меня? Дело твоё, но не стоит сомневаться в моей платёжеспособности.%SPEECH_OFF%Он проводит рукой по столу. На его краю лежит кошель, полный золота.%SPEECH_ON%Я урезал плату. Тебе известно, какая судьба ждёт крестьян, попавших в лапы скавенов? Не буду расписывать. Причины у меня веские.%SPEECH_OFF% | %employer% поднимается со своего кресла, приветствуя вас. Он неловко, но искренне кланяется. Кивает головой на окно, из которого доносится восторженный гул крестьянских голосов.%SPEECH_ON%Слышишь? Ты заслужил это, наёмник. Люди полюбили тебя.%SPEECH_OFF%Вы киваете, но пришли вы сюда не ради любви простого народа.%SPEECH_ON%Кажется, я заслужил кое-что ещё?%SPEECH_OFF%%employer% улыбается.%SPEECH_ON%Человек дела. Готов поспорить, именно это обеспечивает тебе... превосходство. Разумеется, ты заслужил и это. Вернее, сумму чуть поменьше. Часть пойдёт родным тех, кого увели скавены. Понимаешь?%SPEECH_OFF%Он поднимает деревянный сундук, ставит его на стол и открывает крышку. Сияние золотых монет наполняет ваше сердце радостью. | %employer% смотрит в окно, когда вы входите. Он витает в мечтах, подперев голову рукой. Вы прерываете его раздумья.%SPEECH_ON%Обо мне думаешь?%SPEECH_OFF%Он усмехается и игриво кладёт руку на сердце.%SPEECH_ON%Ты воистину мужчина моей мечты, наёмник.%SPEECH_OFF%Он пересекает комнату, берёт шкатулку с книжной полки, ставит её на стол и отпирает. Славная горка золотых монет предстаёт перед вашим взором. %employer% ухмыляется.%SPEECH_ON%Немного меньше, чем ты ожидал? Часть этих денег получат семьи тех крестьян, которых скавены увели по твоему попущению. Уверен, ты понимаешь.%SPEECH_OFF% | %employer% расположился за своим столом.%SPEECH_ON%Я видел почти всё. Смерть, убийства...%SPEECH_OFF%Вы садитесь.%SPEECH_ON%Надеюсь, тебе понравилось представление. Просмотр платный, разумеется.%SPEECH_OFF%%employer% кивает, берёт увесистый кошель и передаёт его вам.%SPEECH_ON%Я бы заплатил и за ещё одно, но не уверен, что казна нашего городка выдержит это. А уж те бедняги, что были захвачены скавенами, точно повторения не захотят.%SPEECH_OFF%Заглянув в кошель, вы замечаете, что в нём меньше денег, чем вы ожидали.}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Но это лишь половина того, о чём мы договаривались! | Ничего не поделаешь...}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion() / 2);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractPoor, "Защитил город от скавенов");
						this.World.Contracts.finishActiveContract();

					}

				}
			],
			function start()
			{
				this.Contract.m.Reward = this.Contract.m.Payment.getOnCompletion() / 2;
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Reward + "[/color] крон"
				});
				this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/rat_raided_situation"), 3, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Success4",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_30.png[/img]{%employer% стоит у распахнутого окна. Увидев вас, он молча кивает и показывает куда-то за окраины.%SPEECH_ON%Видишь дым? Окраины спалили, да ещё и людей увели. Хорошо хоть большая часть города цела.%SPEECH_OFF%Он бросает вам кошель.%SPEECH_ON%Хорошая работа, наёмник. Просто... недостаточно хорошая, чтобы отдать тебе всё.%SPEECH_OFF% | Когда вы вернулись, %employer% выглядит одновременно счастливым и грустным, пьяным и трезвым. В общем, не таким, каким вы хотели бы его видеть.%SPEECH_ON%Ты уложил этих крыс в землю, спасибо. Только постройки на окраине они сожгли, да и пленных не вернули.%SPEECH_OFF%Вы киваете. Спорить с этим трудно.%SPEECH_ON%Половина платы твоя. Остальное уйдёт на починку домов и помощь семьям тех бедолаг, что остались в плену у скавенов.%SPEECH_OFF% | Вернувшись, вы видите, что %employer% ссутулился в кресле.%SPEECH_ON%В городе %townname% ещё пахнет гарью, а на улицах плачут те, чьих родичей угнали крысы.%SPEECH_OFF%Он берёт со стола ведомость и молча пододвигает её к вам. Сумма внизу страницы вышла заметно меньше оговорённой.%SPEECH_ON%Деньги нужны и на восстановление окраин, и семьям пленных. Так что не удивляйся, что крон в твоём кошельке будет вдвое меньше.%SPEECH_OFF%Вы пожимаете плечами. Ничего не поделаешь. | %employer% стоит у книжной полки с раскрытой книгой в руках.%SPEECH_ON%Здесь подсчёты ущерба. Тут и сожжённые амбары, и родные пленников — все просят компенсацию. У меня нет лишних крон, чтобы покрыть всё это.%SPEECH_OFF%Он захлопывает книгу.%SPEECH_ON%Так что часть расходов ляжет на твою плату. Ровно половина — думаю, справедливо.%SPEECH_OFF%%employer% кивает на кошель на краю стола. Вы берёте его и уходите.}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Но это лишь половина того, о чём мы договаривались! | Ничего не поделаешь...}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion() / 2);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(0);
						this.World.Contracts.finishActiveContract();

					}

				}
			],
			function start()
			{
				this.Contract.m.Reward = this.Contract.m.Payment.getOnCompletion() / 2;
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Reward + "[/color] крон"
				});
				this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/rat_raided_situation"), 3, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Failure1",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_30.png[/img]{Когда вы входите в кабинет, %employer% просит закрыть за собой дверь. Со щелчком засова на вас обрушивается поток ругательств и непристойностей, которых вам не приходилось ещё слышать. Спустя некоторое время ругань, как и громкость голоса, стихает.%SPEECH_ON%Все окраины города уничтожены. За что, по-твоему, ты должен получить плату? Убирайся отсюда.%SPEECH_OFF% | Завидев вас, %employer% со стуком ставит на стол кубок вина. Из окна слышен гомон разъярённых крестьян.%SPEECH_ON%Слышишь? Они оторвут мне голову, если я заплачу тебе хоть крону, наёмник. У тебя была одна задача, одна! Защитить этот город. И ты её не сделал. Теперь ты можешь сделать лишь одну правильную вещь, причём бесплатно: убраться отсюда!%SPEECH_OFF% | %employer% опирается руками о стол.%SPEECH_ON%Что именно ты ожидал получить? Я удивлён, что ты вообще вернулся. Половина города горит, а вторая половина уже превратилась в золу. Я нанял тебя для защиты, а не для того, чтобы мой город сравнивали с землёй, наёмник. Убирайся отсюда.%SPEECH_OFF% | Когда вы возвращаетесь, %employer% держит в руках кружку эля. Его рука дрожит, а лицо раскраснелось.%SPEECH_ON%Ещё минута — и я швырну в тебя этой кружкой.%SPEECH_OFF%Он выпивает эль одним глотком и с грохотом ставит кружку на стол.%SPEECH_ON%Горожане думали, что наняли защитников. А крысы шныряют по окрестностям, будто на прогулке! Ты просто смотришь, как мародёры громят мой город? Убирайся отсюда!%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Проклятые деревенщины! | Надо было просить предоплату... | Чёрт возьми!}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractFail);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractFail, "Не удалось защитить город от скавенов");
						this.World.Contracts.finishActiveContract(true);
						return 0;
					}

				}
			],
			function start()
			{
				this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/rat_raided_situation"), 3, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Failure2",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_30.png[/img]{Когда вы входите в кабинет, %employer% просит закрыть за собой дверь. Со щелчком засова на вас обрушивается поток ругательств и непристойностей, которых вам не приходилось ещё слышать. Спустя некоторое время ругань, как и громкость голоса, стихает.%SPEECH_ON%Все окраины города уничтожены. За что, по-твоему, ты должен получить плату? Убирайся отсюда.%SPEECH_OFF% | Завидев вас, %employer% со стуком ставит на стол кубок вина. Из окна слышен гомон разъярённых крестьян.%SPEECH_ON%Слышишь? Они оторвут мне голову, если я заплачу тебе хоть крону, наёмник. У тебя была одна задача, одна! Защитить этот город. И ты её не сделал. Теперь ты можешь сделать лишь одну правильную вещь, причём бесплатно: убраться отсюда!%SPEECH_OFF% | %employer% опирается руками о стол.%SPEECH_ON%Что именно ты ожидал получить? Я удивлён, что ты вообще вернулся. Половина города горит, а вторая половина уже превратилась в золу. А выжившие говорят, что их родичей угнали в плен! Я нанял тебя для защиты, а не для того, чтобы мой город сравнивали с землёй, наёмник. Убирайся отсюда.%SPEECH_OFF% | Когда вы возвращаетесь, %employer% держит в руках кружку эля. Его рука дрожит, а лицо раскраснелось.%SPEECH_ON%Ещё минута — и я швырну в тебя этой кружкой.%SPEECH_OFF%Он выпивает эль одним глотком и с грохотом ставит кружку на стол.%SPEECH_ON%Горожане думали, что наняли защитников. А крысы шныряют по окрестностям, будто на прогулке! Ты просто смотришь, как мародёры громят мой город? Убирайся отсюда!%SPEECH_OFF% | %employer% смеётся, когда вы входите в его комнату — смех у него злой и хриплый.%SPEECH_ON%Окраины славного города %townname% разрушены, а жители ищут, на кого свалить беду... по крайней мере те из них, кто ещё жив. А теперь слушай самое худшее: эти чудовища увели в плен наших людей, и в этом твоя вина!%SPEECH_OFF%Он качает головой и указывает рукой на дверь.%SPEECH_ON%Не знаю, чего ты ждал от меня, но платить тебе я не намерен.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "{Проклятые деревенщины! | Надо было просить предоплату... | Чёрт возьми!}",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractFail);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractFail, "Не удалось защитить город от скавенов");
						this.World.Contracts.finishActiveContract(true);
						return 0;
					}

				}
			],
			function start()
			{
				this.Contract.addSituation(this.new("scripts/entity/world/settlements/situations/rat_raided_situation"), 3, this.Contract.m.Home, this.List);
			}

		});
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"reward",
			this.m.Reward
		]);
	}

	function onHomeSet()
	{
		if (this.m.SituationID == 0)
		{
			local s = this.new("scripts/entity/world/settlements/situations/rat_raided_situation");
			s.setValidForDays(4);
			this.m.SituationID = this.m.Home.addSituation(s);
		}
	}

	function onClear()
	{
		if (this.m.IsActive)
		{
			this.World.FactionManager.getFaction(this.getFaction()).setActive(true);
			this.m.Home.getSprite("selection").Visible = false;

			if (this.m.Kidnapper != null && !this.m.Kidnapper.isNull())
			{
				this.m.Kidnapper.getSprite("selection").Visible = false;
			}

			if (this.m.Militia != null && !this.m.Militia.isNull())
			{
				this.m.Militia.getController().clearOrders();
			}

			this.World.getGuestRoster().clear();
		}
	}

	function onIsValid()
	{
		local nearestRat = this.getNearestLocationTo(this.m.Home, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).getSettlements());
//		local nearestRatBeast = this.getNearestLocationTo(this.m.Home, this.World.FactionManager.getFactionOfType(this.Const.FactionType.RatBeast).getSettlements());

//		if (nearestRatBeast.getTile().getDistanceTo(this.m.Home.getTile()) > 20 && nearestRat.getTile().getDistanceTo(this.m.Home.getTile()) > 20)
		if (nearestRat.getTile().getDistanceTo(this.m.Home.getTile()) > 20)
		{
			return false;
		}

		local locations = this.m.Home.getAttachedLocations();

		foreach( l in locations )
		{
			if (l.isUsable() && l.isActive() && !l.isMilitary())
			{
				return true;
			}
		}

		return false;
	}

	function onSerialize( _out )
	{
		this.m.Flags.set("KidnapperID", this.m.Kidnapper != null && !this.m.Kidnapper.isNull() ? this.m.Kidnapper.getID() : 0);
		this.m.Flags.set("MilitiaID", this.m.Militia != null && !this.m.Militia.isNull() ? this.m.Militia.getID() : 0);
		this.contract.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.contract.onDeserialize(_in);
		this.m.Kidnapper = this.WeakTableRef(this.World.getEntityByID(this.m.Flags.get("KidnapperID")));
		this.m.Militia = this.WeakTableRef(this.World.getEntityByID(this.m.Flags.get("MilitiaID")));
	}

});

