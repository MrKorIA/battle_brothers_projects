this.drive_away_rat_contract <- this.inherit("scripts/contracts/contract", {
	m = {
		Destination = null,
		Dude = null,
		Reward = 0,
		OriginalReward = 0
	},
	function create()
	{
		this.contract.create();
		this.m.Type = "contract.drive_away_rat";
		this.m.Name = "Изгнать скавенов";
		this.m.TimeOut = this.Time.getVirtualTimeF() + this.World.getTime().SecondsPerDay * 7.0;
	}

	function generateName()
	{
		local vars = [
			[
				"randomname",
				this.Const.Strings.CharacterNames[this.Math.rand(0, this.Const.Strings.CharacterNames.len() - 1)]
			],
			[
				"randomtown",
				this.Const.World.LocationNames.VillageWestern[this.Math.rand(0, this.Const.World.LocationNames.VillageWestern.len() - 1)]
			]
		];
		return this.buildTextFromTemplate(this.Const.Strings.RatGreyseerNames[this.Math.rand(0, this.Const.Strings.RatGreyseerNames.len() - 1)], vars);
	}

	function onImportIntro()
	{
		this.importSettlementIntro();
	}

	function start()
	{
		local ratcamp = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).getNearestSettlement(this.m.Home.getTile());
		this.m.Destination = this.WeakTableRef(ratcamp);
		this.m.Flags.set("DestinationName", ratcamp.getName());
		this.m.Flags.set("RatGreyseerName", this.generateName());
		this.m.Payment.Pool = 550 * this.getPaymentMult() * this.Math.pow(this.getDifficultyMult(), this.Const.World.Assets.ContractRewardPOW) * this.getReputationToPaymentMult();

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
					"Изгнать скавенов из местечка " + this.Flags.get("DestinationName") + " к %direction% от поселения %origin%"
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
				this.Contract.m.Destination.clearTroops();
				this.Contract.m.Destination.setLastSpawnTimeToNow();

				if (this.Contract.getDifficultyMult() <= 1.15 && !this.Contract.m.Destination.getFlags().get("IsEventLocation"))
				{
					this.Contract.m.Destination.getLoot().clear();
				}

				this.Contract.addUnitsToEntity(this.Contract.m.Destination, this.Const.World.Spawn.RatDefenders, 110 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
				this.Contract.m.Destination.setLootScaleBasedOnResources(110 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
				this.Contract.m.Destination.setResources(this.Math.min(this.Contract.m.Destination.getResources(), 70 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult()));
				this.Contract.m.Destination.setDiscovered(true);
				this.World.uncoverFogOfWar(this.Contract.m.Destination.getTile().Pos, 500.0);

				if (this.World.Assets.getBusinessReputation() >= 500 && this.Contract.getDifficultyMult() >= 0.95 && this.Math.rand(1, 100) <= 20)
				{
					this.Flags.set("IsRatGreyseerPresent", true);

					if (this.World.Assets.getBusinessReputation() > 600 && this.Math.rand(1, 100) <= 50)
					{
						this.Flags.set("IsBountyHunterPresent", true);
					}
				}

				this.Contract.setScreen("Overview");
				this.World.Contracts.setActiveContract(this.Contract);
			}

		});
		this.m.States.push({
			ID = "Running",
			function start()
			{
				if (this.Contract.m.Destination != null && !this.Contract.m.Destination.isNull())
				{
					this.Contract.m.Destination.getSprite("selection").Visible = true;
					this.Contract.m.Destination.setOnCombatWithPlayerCallback(this.onDestinationAttacked.bindenv(this));
				}
			}

			function update()
			{
				if (this.Contract.m.Destination == null || this.Contract.m.Destination.isNull())
				{
					if (this.Flags.get("IsRatGreyseerDead"))
					{
						this.Contract.setScreen("RatGreyseerDead");
						this.World.Contracts.showActiveContract();
					}
					else if (this.Math.rand(1, 100) <= 10 && this.World.getPlayerRoster().getSize() < this.World.Assets.getBrothersMax())
					{
						this.Contract.setScreen("Volunteer1");
						this.World.Contracts.showActiveContract();
					}

					this.Contract.setState("Return");
				}
			}

			function onDestinationAttacked( _dest, _isPlayerAttacking = true )
			{
				if (this.Flags.get("IsRatGreyseerPresent"))
				{
					if (!this.Flags.get("IsAttackDialogTriggered"))
					{
						this.Flags.set("IsAttackDialogTriggered", true);
						this.Contract.setScreen("AttackRatGreyseer");
						this.World.Contracts.showActiveContract();
					}
					else
					{
						local properties = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						properties.Music = this.Const.Music.RatTracks;
						properties.Entities.push({
							ID = this.Const.EntityType.RatGreyseer,
							Variant = 0,
							Row = 2,
							Script = "scripts/entity/tactical/enemies/rat_greyseer",
							Faction = _dest.getFaction(),
							Callback = this.onRatGreyseerPlaced.bindenv(this)
						});
						properties.EnemyBanners.push(this.Contract.m.Destination.getBanner());
						this.World.Contracts.startScriptedCombat(properties, true, true, true);
					}
				}
				else
				{
					this.World.Contracts.showCombatDialog();
				}
			}

			function onRatGreyseerPlaced( _entity, _tag )
			{
				_entity.getFlags().set("IsRatGreyseer", true);
				_entity.setName(this.Flags.get("RatGreyseerName"));
			}

			function onActorKilled( _actor, _killer, _combatID )
			{
				if (_actor.getFlags().get("IsRatGreyseer") == true)
				{
					this.Flags.set("IsRatGreyseerDead", true);
				}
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
			}

			function update()
			{
				if (this.Contract.isPlayerAt(this.Contract.m.Home))
				{
					if (this.Flags.get("IsRatGreyseerDead"))
					{
						this.Contract.setScreen("Success2");
					}
					else
					{
						this.Contract.setScreen("Success1");
					}

					this.World.Contracts.showActiveContract();
				}

				if (this.Flags.get("IsRatGreyseerDead") && this.Flags.get("IsBountyHunterPresent") && !this.TempFlags.get("IsBountyHunterTriggered") && this.World.Events.getLastBattleTime() + 7.0 < this.Time.getVirtualTimeF() && this.Math.rand(1, 1000) <= 2)
				{
					this.Contract.setScreen("BountyHunters1");
					this.World.Contracts.showActiveContract();
				}
				else if (this.Flags.get("IsBountyHunterRetreat"))
				{
					this.Contract.setScreen("BountyHunters3");
					this.World.Contracts.showActiveContract();
				}
			}

			function onCombatVictory( _combatID )
			{
				if (_combatID == "BountyHunters")
				{
					this.Flags.set("IsBountyHunterPresent", false);
				}
			}

			function onRetreatedFromCombat( _combatID )
			{
				if (_combatID == "BountyHunters")
				{
					this.Flags.set("IsBountyHunterPresent", false);
					this.Flags.set("IsBountyHunterRetreat", true);
					this.Flags.set("IsRatGreyseerDead", false);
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
			Text = "[img]gfx/ui/events/event_20.png[/img]{Стол завален трофеями недавней вылазки — обломками костей и ржавым железом. %employer% сидит на краю стола и крутит в пальцах обломок зубчатого клинка. По ржавчине и зеленоватому налёту видно — оружие не человеческое.%SPEECH_ON%Мы нашли их лагерь. Не просто стоянку — целое укреплённое логово. Там навесы из кож, клетки, кострища и запах, от которого у людей кружится голова.%SPEECH_OFF%Он бросает клинок на стол, и тот глухо звенит.%SPEECH_ON%Они явно замышляют что-то крупное. Мои лазутчики видели подобие осадной башни из обломков телег и человеческих костей. Я хочу, чтобы ты пошёл в этот лагерь и вырезал там всех. Что скажешь, наёмник, задушишь эту проблему на корню или же мне поискать более крутых ребят?%SPEECH_OFF% | %employer% стоит у карты, на которой обведена большая территория. Он тычет пальцем в центр.%SPEECH_ON%Здесь. Мы нашли их лагерь. Это не просто нора, а целый скавенский форпост. Они притащили туда ящики с неизвестным грузом, и каждую ночь оттуда доносятся лязг металла и писк.%SPEECH_OFF%Он поднимает на вас глаза.%SPEECH_ON%Я не знаю, что они замышляют, но одно ясно: если они что-то строят, нам это не понравится. Иди туда, разрушь всё, убей всех. Я заплачу тебе столько, сколько скажешь.%SPEECH_OFF% | Вы входите в тёмную комнату. %employer% прислонился к стене и разглядывает обрывок пергамента. На нём — грубый набросок лагеря, окружённого рвами и частоколами.%SPEECH_ON%Мы нашли их логово. Оно далеко от города, но не настолько, чтобы мы могли спать спокойно. Мои люди видели там не просто скавенов — среди них были инженеры. Они что-то строят, наёмник. Что-то на колёсах с острыми краями.%SPEECH_OFF%Он отдаёт вам пергамент.%SPEECH_ON%Я не хочу знать, что это. Я хочу, чтобы ты пошёл туда и уничтожил всё, что увидишь. Ты справишься?%SPEECH_OFF% | %employer% сидит за столом, заваленным осколками керамики, ржавыми гвоздями и обломком зубчатого клинка.%SPEECH_ON%Мои люди наткнулись на их лагерь случайно. Они шли через лес и вышли на поляну, где стояли палатки из шкур и клетки с чем-то живым. Скавены не просто прячутся — они собираются.%SPEECH_OFF%Он поднимает обломок клинка и протягивает вам.%SPEECH_ON%Скоро их станет столько, что они пойдут на нас войной. Придут сюда и начнут кромсать нас этими штуками. Я хочу, чтобы ты пошёл в их лагерь и не дал им шанса. Убей всех. Я заплачу тебе столько, сколько попросишь.%SPEECH_OFF% | Вы заходите в комнату и видите %employer% на коленях перед раскрытым сундуком. Он достаёт оттуда карту, свёрнутую в трубку, и разворачивает её на столе.%SPEECH_ON%Мы нашли их лагерь. Он расположен так, что оттуда можно держать под ударом все дороги к городу. Это не случайность — место они выбрали специально.%SPEECH_OFF%Он ведёт пальцем чуть выше карты, не касаясь её, словно брезгует даже притронуться.%SPEECH_ON%Что они планируют, не знаю. Но сидят в этой норе не от страха — готовятся. Я хочу, чтобы ты пошёл туда и уничтожил этот лагерь. Всех, кто там есть. До последнего. Ты согласен?%SPEECH_OFF% | %employer% сидит на корточках у камина, вертя в пальцах кусок зеленоватого кристалла, который слабо пульсирует изнутри, и смотрит на огонь. Он не оборачивается, когда вы входите.%SPEECH_ON%Мы нашли их. Лагерь в старой каменоломне. Там что-то вроде алтаря из варп-камня и клетки с тварями, которых даже мои лазутчики не смогли толком описать. А сами скавены не просто живут в этой норе — они поклоняются этому камню.%SPEECH_OFF%Он встаёт и поворачивается к вам, по-прежнему сжимая кристалл в ладони.%SPEECH_ON%Я хочу, чтобы ты пошёл туда, разрушил их капище и перебил всех. Что скажешь, наёмник? Сделаешь это? Назови цену — уверен, договоримся.%SPEECH_OFF% | %employer% стоит у раскрытого окна, и ветер играет с бумагами на его столе. Он не обращает на них внимания.%SPEECH_ON%Лазутчики вернулись. Лагерь скавенов найден. Там не просто стая — там собирается армия. Небольшая, но организованная. Крысы явно замышляют что-то крупное.%SPEECH_OFF%Он смотрит на вас в упор.%SPEECH_ON%Я хочу, чтобы ты пошёл туда и нарушил их планы. Разрушь их склады, убей их вожаков. Вырежи всех, кого успеешь, — остальные пусть разбегаются, меня это устроит. Не волнуйся, наёмник, за эту работу я заплачу честно.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{О какой сумме мы говорим? | Сколько же %townname% готов заплатить за свою безопасность? | Поговорим об оплате.}",
					function getResult()
					{
						return "Negotiation";
					}

				},
				{
					Text = "{Не интересует. | У нас есть более важные дела. | Желаю удачи, но мы не будем в этом участвовать.}",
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
			ID = "AttackRatGreyseer",
			Title = "Перед атакой...",
			Text = "[img]gfx/ui/events/rat_event_13.png[/img]{Вы разглядываете скавенский лагерь и замираете. В центре, окружённый штурмокрысами, стоит серый провидец. Горбатый, покрытый шрамами, в плаще из варп-шёлка. Такого не спутать ни с кем. %ratgreyseer%. Тот самый, о котором шепчутся в трактирах и на рынках. Его голова стоит целого состояния — и она уже почти в руках вашего отряда. Вы поворачиваетесь к своим людям.%SPEECH_ON%Видели? Это наша надбавка. Готовьте оружие.%SPEECH_OFF% | Лагерь кишит крысами, но среди них выделяется одна фигура — движется она не так, как остальные. %ratgreyseer%. Он ходит между лежанками, тычет когтем в сторону наваленных тюков, что-то шипит одному из подручных. Несколько телохранителей следуют за ним по пятам. Вы считаете врагов — около %totalenemy% крыс. Поднимаете руку и жестом велите отряду готовиться. Действовать придётся быстро и без пощады. | Лагерь залит зеленоватым светом варп-камня. Именно сейчас вы меньше всего ожидали здесь увидеть его. %ratgreyseer% стоит у одной из жаровен, и его посох пульсирует тем же болезненным светом. Похоже, он просто осматривает лагерь. Телохранителей рядом с ним не больше трёх — внезапная атака застанет их врасплох. Вы сжимаете рукоять меча и шепчете.%SPEECH_ON%Сегодня удача на нашей стороне.%SPEECH_OFF% | В лагере суета — скавены таскают тюки, чинят оружие, грызут кости. Но среди всей этой серой массы выделяется одна фигура. %ratgreyseer%. Он стоит на возвышении из ящиков и смотрит на горизонт, словно ждёт кого-то. Вы всматриваетесь в его морду — узкую, с длинными усами и горящими красными глазами. Затем обнажаете меч.%SPEECH_ON%Мы идём за ним!%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Готовьтесь к атаке!",
					function getResult()
					{
						this.Contract.getActiveState().onDestinationAttacked(this.Contract.m.Destination);
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "RatGreyseerDead",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_08.png[/img]{После битвы вы подходите к тому, кто при жизни носил имя %ratgreyseer%, и двумя быстрыми ударами меча отрубаете ему голову: первый рассекает плоть, второй — кость. Вонзив крюк в челюсть и продев сквозь него верёвку, вы привязываете голову к поясу. | Когда битва заканчивается, вы находите серого провидца среди груды мёртвых крыс. Да, это %ratgreyseer%. Жизнь уже покинула его тело, но морда застыла в таком оскале, будто он до последнего рычал на вас. Вы отделяете голову и швыряете её в мешок из-под муки. Внутри темно, но вы почти слышите, как он там скрежещет зубами. | %ratgreyseer% лежит мёртвым у ваших ног. Вы переворачиваете тело на спину и выпрямляете шею. Два хороших удара — и голова уже в мешке. | %ratgreyseer% оказывается крепче, чем хотелось бы: шея обросла костяными наростами и вросшим под шерсть зелёным камнем. Первый удар бессилен, со второго — тоже. Лишь с третьего голова отделяется от туловища, и вы тут же прячете её в мешок. | Вы опускаетесь на колено рядом с телом серого провидца и отсекаете голову одним движением. Она оказывается тяжелее, чем выглядит. %ratgreyseer% смотрит на вас пустыми глазами, в которых, кажется, застыл укор. %randombrother% указывает на неё, когда вы встаёте.%SPEECH_ON%Это кто? %ratgreyseer%, что ли?%SPEECH_OFF%Вы поднимаете голову за шерсть и усмехаетесь.%SPEECH_ON%Был им, пока был жив. Теперь это просто надбавка к нашей плате.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Выступаем!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "BountyHunters1",
			Title = "По пути...",
			Text = "[img]gfx/ui/events/event_07.png[/img]{На обратном пути несколько человек перегораживают вам дорогу. Один из них указывает на голову того, кто раньше был известен под именем %ratgreyseer%.%SPEECH_ON%Мы — лучшие охотники за головами в этих краях и, как я понимаю, вы сейчас занялись не своим делом. Отдайте голову нам, и сможете сегодня спокойно спать в своих кроватках.%SPEECH_OFF%Вы смеётесь.%SPEECH_ON%Тебе придётся придумать историю получше. За эту голову дают немало крон, друг мой.%SPEECH_OFF%Командир этих \'охотников за головами\' тоже смеётся. Он поднимает мешок с чем-то круглым внутри.%SPEECH_ON%Это — %randomname%, один из самых разыскиваемых парней в этих краях. А это...%SPEECH_OFF%Он поднимает другой мешок.%SPEECH_ON%А это голова человека, который его убил. Понимаете, к чему я веду? Отдайте голову — и мы все продолжим путь.%SPEECH_OFF% | Незнакомец выходит на дорогу, расправляет плечи и выставляет руку вперёд, останавливая вас.%SPEECH_ON%Здравствуйте, господа хорошие. Похоже, %ratgreyseer% отдал вам свою голову.%SPEECH_OFF%Вы киваете. Он улыбается.%SPEECH_ON%Не будете ли вы столь любезны передать её мне?%SPEECH_OFF%Вы смеётесь и качаете головой. Незнакомец больше не улыбается: вместо этого он поднимает руку и щёлкает пальцами. Тотчас из близлежащих зарослей под тяжёлый металлический лязг выходит отряд вооружённых людей. У каждого вид человека, которому нечего терять. Их лидер улыбается вам золотозубой усмешкой.%SPEECH_ON%Повторять не буду. Голову сюда.%SPEECH_OFF% | Громкий крик обрывает вашу беседу с бойцами отряда. Вы оборачиваетесь на крик: на дороге стоит группа вооружённых людей, перегораживающих вам путь. Их главарь выходит вперёд и объявляет, что они — знаменитые охотники за головами.%SPEECH_ON%Нам нужна только одна вещь — голова скавена по имени %ratgreyseer%.%SPEECH_OFF%Вы пожимаете плечами.%SPEECH_ON%Мы его убили, и трофей принадлежит нам. Убирайся с нашей дороги.%SPEECH_OFF%Вы делаете шаг вперёд — и они тут же поднимают оружие. Их командир выступает навстречу.%SPEECH_ON%Один неверный шаг — и здесь поляжет много хороших людей. Не торопись, наёмник. Обдумай ещё раз.%SPEECH_OFF% | Резкий свист заставляет вас обернуться. На обочине из кустов выходят люди с обнажённым оружием и замирают в паре шагов от дороги. Вперёд выступает их главарь. На груди у него ожерелье из засушенных ушей.%SPEECH_ON%Привет, ребята. Мы — охотники за головами, и, похоже, наша добыча уже у вас.%SPEECH_OFF%Вы поднимаете за шерсть голову скавена. %ratgreyseer% безжизненно смотрит на главаря.%SPEECH_ON%Не его ли имеешь в виду?%SPEECH_OFF%Главарь тепло улыбается.%SPEECH_ON%Конечно. Вы очень порадуете меня и моих друзей, если отдадите то, что нам так нужно.%SPEECH_OFF%Он опускает руку на рукоять меча и усмехается.%SPEECH_ON%Просто работа, ничего личного. Уверен, вы понимаете.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Забирай эту проклятую голову и убирайся.",
					function getResult()
					{
						this.Flags.set("IsRatGreyseerDead", false);
						this.Flags.set("IsBountyHunterPresent", false);
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractPoor);
						return "BountyHunters2";
					}

				},
				{
					Text = "{Хочешь забрать её — заплати кровью! | Хочешь, чтобы твоя голова легла рядом с этой, — попробуй!}",
					function getResult()
					{
						this.TempFlags.set("IsBountyHunterTriggered", true);
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						local tile = this.World.State.getPlayer().getTile();
						local p = this.Const.Tactical.CombatInfo.getClone();
						p.Music = this.Const.Music.RatTracks;
						p.TerrainTemplate = this.Const.World.TerrainTacticalTemplate[tile.TacticalType];
						p.Tile = tile;
						p.CombatID = "BountyHunters";
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Line;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Line;
						this.Const.World.Common.addUnitsToCombat(p.Entities, this.Const.World.Spawn.BountyHunters, 130 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), this.World.FactionManager.getFactionOfType(this.Const.FactionType.Rat).getID());
						this.World.Contracts.startScriptedCombat(p, false, true, true);
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "BountyHunters2",
			Title = "По пути...",
			Text = "[img]gfx/ui/events/event_07.png[/img]Крови на сегодня уже хватит. Вы молча отдаёте голову и отходите в сторону. Охотники тут же подбирают трофей и исчезают за ближайшим поворотом.",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Пойдём дальше. Нас ещё ждут кроны.",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "BountyHunters3",
			Title = "По пути...",
			Text = "[img]gfx/ui/events/event_07.png[/img]Отряд \'%companyname%\' оказался не по зубам охотникам за головами. Не желая, чтобы ваши люди гибли зря, вы приказываете отступить. Голова скавена под именем %ratgreyseer% остаётся в руках врагов.",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Ну и ладно. Нас ещё ждёт плата.",
					function getResult()
					{
						this.Flags.set("IsBountyHunterRetreat", false);
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Volunteer1",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_08.png[/img]{Бой стихает, и отряд начинает собирать трофеи. Вдруг из груды тел доносится стон. Вы подходите ближе и оттаскиваете в сторону мёртвого скавена — под ним лежит человек. Он в грязи и крови, руки стянуты верёвкой, но живой. Вы разрезаете верёвку и помогаете ему сесть. Затем спрашиваете, кто он такой. Человек кашляет и вытирает кровь с губ.%SPEECH_ON%Я из поселения %randomtown%. Скавены схватили меня три дня назад. Хотели сделать меня рабом... или съесть — я не понял. Спасибо, что освободил.%SPEECH_OFF%Он поднимает на вас глаза и с надеждой спрашивает.%SPEECH_ON%У вас есть место для ещё одного меча?%SPEECH_OFF% | Отряд обыскивает лагерь и находит запертую клетку. Внутри — человек. Он смотрит на вас с надеждой и страхом. Вы взламываете замок и помогаете ему выбраться. Затем спрашиваете, кто он такой. Человек сжимается и оглядывается по сторонам.%SPEECH_ON%Я был в караване. Скавены напали, всех убили, а меня оставили — для забавы. Спасибо, что пришли.%SPEECH_OFF%Он выпрямляется и расправляет плечи.%SPEECH_ON%Я умею драться. Возьмите меня с собой.%SPEECH_OFF% | После боя вы слышите шорох из-под кучи мешков. Подходите, отбрасываете верхние и видите человека — оборванного, исхудавшего, но живого. Он смотрит на вас и начинает медленно улыбаться.%SPEECH_ON%Я думал, это скавены вернулись, и полез под мешки. Спасибо, что перебили эту мерзость.%SPEECH_OFF%Вы протягиваете ему руку. Он хватается за неё и с трудом поднимается на ноги.}",
			Image = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "Можешь присоединиться к нам.",
					function getResult()
					{
						return "Volunteer2";
					}

				},
				{
					Text = "Иди домой.",
					function getResult()
					{
						return "Volunteer3";
					}

				}
			],
			function start()
			{
				local roster = this.World.getTemporaryRoster();
				this.Contract.m.Dude = roster.create("scripts/entity/tactical/player");
				this.Contract.m.Dude.setStartValuesEx(this.Const.CharacterLaborerBackgrounds);

				if (this.Contract.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand) != null)
				{
					this.Contract.m.Dude.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand).removeSelf();
				}

				this.Characters.push(this.Contract.m.Dude.getImagePath());
			}

		});
		this.m.Screens.push({
			ID = "Volunteer2",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_08.png[/img]{Он вливается в ваши ряды, и братья встречают его достаточно тепло для группы наёмных убийц. Новичок хвастается, что хорош со всеми видами оружия, но чем ему владеть, решите вы сами. | Пленник сияет от счастья, когда вы берёте его в отряд. Несколько братьев спрашивают, какое оружие ему дать. Вы пожимаете плечами: разберётесь позже.}",
			Image = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "Давай-ка подберём тебе оружие.",
					function getResult()
					{
						return 0;
					}

				}
			],
			function start()
			{
				this.Characters.push(this.Contract.m.Dude.getImagePath());
				this.World.getPlayerRoster().add(this.Contract.m.Dude);
				this.World.getTemporaryRoster().clear();
				this.Contract.m.Dude.onHired();
				this.Contract.m.Dude = null;
			}

		});
		this.m.Screens.push({
			ID = "Volunteer3",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_08.png[/img]{Вы качаете головой. Мужчина хмурится.%SPEECH_ON%Вы уверены? Я неплохо владею...%SPEECH_OFF%Вы перебиваете его.%SPEECH_ON%Уверен. А теперь наслаждайся своей свободой, незнакомец.%SPEECH_OFF% | Вы присматриваетесь к мужчине и решаете, что для наёмной службы он не годится.%SPEECH_ON%Нет, приятель. Жизнь наёмника коротка и зла. Возвращайся домой, к семье, к работе.%SPEECH_OFF% | Новички вам не нужны — людей и так хватает. Правда, мысль погнать кого-то из своих под замену забавляет. Интересно, как скривится %randombrother%? Без причины портить человеку день вы не станете: жмёте пленнику руку и велите идти домой. Тот разочарован, но благодарит за освобождение.}",
			Image = "",
			Characters = [],
			List = [],
			Options = [
				{
					Text = "Иди.",
					function getResult()
					{
						return 0;
					}

				}
			],
			function start()
			{
				this.Characters.push(this.Contract.m.Dude.getImagePath());
				this.World.getTemporaryRoster().clear();
				this.Contract.m.Dude = null;
			}

		});
		this.m.Screens.push({
			ID = "Success1",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_04.png[/img]{Вы возвращаетесь в поселение %townname%. %employer% слушает ваш краткий доклад: скавены мертвы. Он кивает, сдержанно улыбается и передаёт плату.%SPEECH_ON%Хорошая работа, наёмник. Эти скавены доставляли нам много хлопот.%SPEECH_OFF% | %employer% открывает дверь, когда вы подходите к его дому. В руке у него мешок, и он подбрасывает его на ладони.%SPEECH_ON%Судя по твоему возвращению, скавены мертвы?%SPEECH_OFF%Вы киваете. Он бросает мешок вам в руки. Вы ловите его на лету и замечаете, что могли бы солгать. %employer% пожимает плечами.%SPEECH_ON%Может быть, но слухи быстро расходятся о тех, кто кусает руку, которая их кормит. Хорошая работа, наёмник. Если не врёшь, конечно. Если врёшь — я сам тебя найду.%SPEECH_OFF% | Вы находите %employer% в его кабинете, заваленном бумагами, и коротко докладываете: лагерь уничтожен. Когда заканчиваете, он вытирает лоб платком.%SPEECH_ON%Значит, все мертвы? Наёмник... ты понятия не имеешь, какой груз снял с моих плеч. Даже близко не представляешь! Твои кроны, как обещал.%SPEECH_OFF%Он ставит на стол мешок. Вы развязываете горловину и пересчитываете кроны — всё до последней монеты на месте. | Вы застаёте нанимателя в его кабинете, за столом, заставленным пустыми бутылками. %employer% отпивает из кубка и кивает.%SPEECH_ON%Знаешь, я не очень жалую вашего брата, но ты хорошо поработал. %randomname% доложил мне ещё до твоего прихода, что все скавены перебиты. Это была чертовски хорошая работа. И, ну...%SPEECH_OFF%Он со стуком ставит мешок на стол.%SPEECH_ON%Вот чертовски хорошая плата, как и обещал.%SPEECH_OFF% | Старый стул жалобно скрипит, когда %employer% откидывается на его спинку и складывает руки на коленях.%SPEECH_ON%Многие недолюбливают наёмников: жжёте деревни и режете людей по прихоти. Но тут, признаю, ты сделал доброе дело.%SPEECH_OFF%Он кивает в угол, где стоит закрытый деревянный сундук.%SPEECH_ON%Там всё. Не обижусь, если захочешь пересчитать.%SPEECH_OFF%Вы открываете сундук и пересчитываете кроны — всё сходится. | %employer% сидит за столом, заваленным развёрнутыми свитками, и тепло улыбается им, будто перед ним лежит не стопка бумаги, а груда золота.%SPEECH_ON%Барыш! Торговля пошла! Счастливые фермеры! Счастливые семьи! Все счастливы! Ах, как хорошо быть мной. И, конечно, хорошо быть тобой, наёмник, потому что твои карманы станут тяжелее!%SPEECH_OFF%Он бросает вам небольшой кошелёк, затем другой и третий.%SPEECH_ON%Мог бы отдать всё одним мешком, но мне просто нравится так делать.%SPEECH_OFF%Он с ухмылкой подкидывает ещё один, а вы небрежно ловите его с видом человека, на мече которого ещё не засохла кровь.}",
			Image = "",
			Characters = [],
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "Заслуженная награда.",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion());
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractSuccess, "Уничтожен лагерь скавенов");
						this.World.Contracts.finishActiveContract();
						return 0;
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
				this.Contract.m.SituationID = this.Contract.resolveSituation(this.Contract.m.SituationID, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Success2",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_04.png[/img]{%employer% поднимает взгляд от бумаг, когда вы входите в его кабинет. Вы бросаете на стол мешок с головой скавена и, усмехнувшись, указываете на него.%SPEECH_ON%Это — %ratgreyseer%.%SPEECH_OFF%%employer% встаёт и раскрывает горловину мешка. Он заглядывает внутрь и кивает.%SPEECH_ON%Ага, это и правда он. Полагаю, ты рассчитываешь на прибавку.%SPEECH_OFF%Он отсчитывает %reward% крон — обычную плату за лагерь и щедрую надбавку за голову провидца — и пересыпает монеты в кошель, который передаёт вам. | Когда вы входите в комнату с головой серого провидца в руках, %employer% откидывается назад в кресле.%SPEECH_ON%Тут у нас %ratgreyseer%. Или уже \'был\'?%SPEECH_OFF%Медленно поднимаясь, %employer% окидывает вас беглым взглядом.%SPEECH_ON%Да, определённо \'был\'... Ты не только уничтожил ту дыру, что служила убежищем скавенам, но и принёс мне голову их провидца. Отличная работа, наёмник — плата будет увеличена вдвое.%SPEECH_OFF%Он протягивает вам шкатулку, набитую кронами. %original_reward% крон — обычная плата. Затем достаёт ещё один кошель и бросает его вам. | Вы поднимаете за окровавленную шерсть голову провидца. Её пустые глаза безучастно обводят комнату. %employer% улыбается.%SPEECH_ON%Ты понимаешь, что сделал, наёмник? Какой гнёт снял с плеч местных жителей, снеся голову этой крысе? Тебе положено %original_reward% крон за первоначальную задачу и...%SPEECH_OFF%Он выкладывает на стол увесистый кошелёк.%SPEECH_ON%Немного сверху, за тот... лишний вес, что пришлось тащить.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "Заслуженная награда.",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion() * 2);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractSuccess, "Уничтожен лагерь скавенов");
						this.World.Contracts.finishActiveContract();
						return 0;
					}

				}
			],
			function start()
			{
				this.Contract.m.Reward = this.Contract.m.Payment.getOnCompletion() * 2;
				this.Contract.m.OriginalReward = this.Contract.m.Payment.getOnCompletion();
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Reward + "[/color] крон"
				});
				this.Contract.m.SituationID = this.Contract.resolveSituation(this.Contract.m.SituationID, this.Contract.m.Home, this.List);
			}

		});
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"reward",
			this.m.Reward
		]);
		_vars.push([
			"original_reward",
			this.m.OriginalReward
		]);
		_vars.push([
			"ratgreyseer",
			this.m.Flags.get("RatGreyseerName")
		]);
		_vars.push([
			"totalenemy",
			this.m.Destination != null && !this.m.Destination.isNull() ? this.beautifyNumber(this.m.Destination.getTroops().len()) : 0
		]);
		_vars.push([
			"direction",
			this.m.Destination == null || this.m.Destination.isNull() || !this.m.Destination.isAlive() ? "" : this.Const.Strings.Direction8[this.m.Home.getTile().getDirection8To(this.m.Destination.getTile())]
		]);
	}

	function onHomeSet()
	{
		if (this.m.SituationID == 0)
		{
			this.m.SituationID = this.m.Home.addSituation(this.new("scripts/entity/world/settlements/situations/rat_plague_outbreak_situation"));
		}
	}

	function onClear()
	{
		if (this.m.IsActive)
		{
			if (this.m.Destination != null && !this.m.Destination.isNull())
			{
				this.m.Destination.getSprite("selection").Visible = false;
				this.m.Destination.setOnCombatWithPlayerCallback(null);
			}

			this.m.Home.getSprite("selection").Visible = false;
		}

		if (this.m.Home != null && !this.m.Home.isNull() && this.m.SituationID != 0)
		{
			local s = this.m.Home.getSituationByInstance(this.m.SituationID);

			if (s != null)
			{
				s.setValidForDays(4);
			}
		}
	}

	function onIsValid()
	{
		if (this.m.IsStarted)
		{
			if (this.m.Destination == null || this.m.Destination.isNull() || !this.m.Destination.isAlive())
			{
				return false;
			}

			return true;
		}
		else
		{
			return true;
		}
	}

	function onSerialize( _out )
	{
		_out.writeI32(0);

		if (this.m.Destination != null && !this.m.Destination.isNull())
		{
			_out.writeU32(this.m.Destination.getID());
		}
		else
		{
			_out.writeU32(0);
		}

		this.contract.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		_in.readI32();
		local destination = _in.readU32();

		if (destination != 0)
		{
			this.m.Destination = this.WeakTableRef(this.World.getEntityByID(destination));
		}

		this.contract.onDeserialize(_in);
	}

});

