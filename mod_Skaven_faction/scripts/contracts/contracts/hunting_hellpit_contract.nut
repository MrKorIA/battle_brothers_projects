this.hunting_hellpit_contract <- this.inherit("scripts/contracts/contract", {
	m = {
		Target = null,
		Dude = null,
		IsPlayerAttacking = true
	},
	function create()
	{
		this.contract.create();
		this.m.Type = "contract.hunting_hellpit";
		this.m.Name = "Охота на Мерзость Адской Ямы";
		this.m.TimeOut = this.Time.getVirtualTimeF() + this.World.getTime().SecondsPerDay * 7.0;
		this.m.DifficultyMult = this.Math.rand(95, 135) * 0.01;
	}

	function onImportIntro()
	{
		this.importSettlementIntro();
	}

	function start()
	{
		this.m.Payment.Pool = 800 * this.getPaymentMult() * this.Math.pow(this.getDifficultyMult(), this.Const.World.Assets.ContractRewardPOW) * this.getReputationToPaymentMult();

		if (this.Math.rand(1, 100) <= 33)
		{
			this.m.Payment.Completion = 0.75;
			this.m.Payment.Advance = 0.25;
		}
		else
		{
			this.m.Payment.Completion = 1.0;
		}

		this.m.Flags.set("Bribe", this.Math.rand(300, 600));
		this.m.Flags.set("MerchantsDead", 0);
		this.contract.start();
	}

	function createStates()
	{
		this.m.States.push({
			ID = "Offer",
			function start()
			{
				this.Contract.m.BulletpointsObjectives = [
					"Выследить Мерзость Адской Ямы в окрестностях " + this.Contract.m.Home.getName()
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
				local r = this.Math.rand(1, 100);

				if (r <= 10)
				{
					this.Flags.set("IsAnimalActivist", true);
				}
				else if (r <= 25)
				{
					this.Flags.set("IsBeastFight", true);
				}
				else if (r <= 35)
				{
					this.Flags.set("IsMerchantInDistress", true);
				}

				this.Flags.set("StartTime", this.Time.getVirtualTimeF());
				local playerTile = this.World.State.getPlayer().getTile();
				local tile = this.Contract.getTileToSpawnLocation(playerTile, 6, 12, [
					this.Const.World.TerrainType.Mountains
				]);
				local nearTile = this.Contract.getTileToSpawnLocation(playerTile, 4, 7);
				local party = this.World.FactionManager.getFactionOfType(this.Const.FactionType.RatBeast).spawnEntity(tile, "Мерзость Адской Ямы", false, this.Const.World.Spawn.HellPit, 100 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult());
				party.getSprite("banner").setBrush("banner_beasts_01");
				party.setDescription("Мерзость Адской Ямы — гора уродливой плоти с рогатыми головами на кривых шеях и толстым членистым хвостом. Ползёт рывками, дёргая лапами и хвостом, и оставляет за собой гнилой смрад.");
				party.setFootprintType(this.Const.World.FootprintsType.Skavens);
				party.setAttackableByAI(false);
				party.setFootprintSizeOverride(0.75);
				this.Const.World.Common.addFootprintsFromTo(nearTile, party.getTile(), this.Const.SkavenFootprints, this.Const.World.FootprintsType.Skavens, 0.75);
				this.Contract.m.Target = this.WeakTableRef(party);
				party.getSprite("banner").setBrush("banner_beasts_01");
				local c = party.getController();
				c.getBehavior(this.Const.World.AI.Behavior.ID.Flee).setEnabled(false);
				c.getBehavior(this.Const.World.AI.Behavior.ID.Attack).setEnabled(false);
				local roam = this.new("scripts/ai/world/orders/roam_order");
				roam.setPivot(this.Contract.m.Home);
				roam.setMinRange(2);
				roam.setMaxRange(8);
				roam.setAllTerrainAvailable();
				roam.setTerrain(this.Const.World.TerrainType.Ocean, false);
				roam.setTerrain(this.Const.World.TerrainType.Shore, false);
				roam.setTerrain(this.Const.World.TerrainType.Mountains, false);
				c.addOrder(roam);
				this.Contract.m.Home.setLastSpawnTimeToNow();
				this.Contract.setScreen("Overview");
				this.World.Contracts.setActiveContract(this.Contract);
			}

		});
		this.m.States.push({
			ID = "Running",
			function start()
			{
				if (this.Contract.m.Target != null && !this.Contract.m.Target.isNull())
				{
					this.Contract.m.Target.getSprite("selection").Visible = true;
					this.Contract.m.Target.setOnCombatWithPlayerCallback(this.onTargetAttacked.bindenv(this));
				}
			}

			function update()
			{
				if (this.Contract.m.Target == null || this.Contract.m.Target.isNull() || !this.Contract.m.Target.isAlive())
				{
					if (this.Flags.get("IsMerchantInDistress"))
					{
						if (this.Flags.get("MerchantsDead") < 5)
						{
							this.Contract.setScreen("MerchantDistressSuccess");
						}
						else
						{
							this.Contract.setScreen("MerchantDistressFailure");
						}
					}
					else
					{
						this.Contract.setScreen("Victory");
					}

					this.World.Contracts.showActiveContract();
					this.Contract.setState("Return");
				}
				else if (!this.Flags.get("IsBanterShown") && this.Contract.m.Target.isHiddenToPlayer() && this.Math.rand(1, 1000) <= 1 && this.Flags.get("StartTime") + 15.0 <= this.Time.getVirtualTimeF())
				{
					this.Flags.set("IsBanterShown", true);
					this.Contract.setScreen("Banter");
					this.World.Contracts.showActiveContract();
				}
			}

			function onTargetAttacked( _dest, _isPlayerAttacking )
			{
				this.Contract.m.IsPlayerAttacking = _isPlayerAttacking;

				if (this.Flags.get("IsBeastFight"))
				{
					this.Contract.setScreen("BeastFight");
					this.World.Contracts.showActiveContract();
				}
				else if (this.Flags.get("IsMerchantInDistress"))
				{
					this.Contract.setScreen("MerchantDistress");
					this.World.Contracts.showActiveContract();
				}
				else if (this.Flags.get("IsAnimalActivist"))
				{
					this.Contract.setScreen("AnimalActivist");
					this.World.Contracts.showActiveContract();
				}
				else if (!this.Flags.get("IsEncounterShown"))
				{
					this.Flags.set("IsEncounterShown", true);
					this.Contract.setScreen("Encounter");
					this.World.Contracts.showActiveContract();
				}
				else
				{
					this.World.Contracts.showCombatDialog(_isPlayerAttacking);
				}
			}

			function onActorKilled( _actor, _killer, _combatID )
			{
				if (_combatID != "HellPit")
				{
					return;
				}

				if (_actor.getType() == this.Const.EntityType.CaravanDonkey || _actor.getType() == this.Const.EntityType.CaravanHand)
				{
					this.Flags.increment("MerchantsDead");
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
					if (this.Flags.get("BribeAccepted") && this.Math.rand(1, 100) <= 40)
					{
						this.Contract.setScreen("Failure");
					}
					else
					{
						this.Contract.setScreen("Success");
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
			Text = "[img]gfx/ui/events/event_77.png[/img]{Вы входите в тёмную комнату. %employer% стоит у стены и рассматривает лист бумаги: там грубо выведено месиво из мышц, конечностей и зубов. Он оборачивается, и улыбка у него выходит натянутой.%SPEECH_ON%Ты слышал про \'Мерзость Адской Ямы\'? Говорят, скавены вывели её в своих подземных ямах. А кто-то клянётся, что она сама вылезла из преисподней. Мне плевать, откуда она взялась. Она рыщет по нашей округе и жрёт людей.%SPEECH_OFF%Он подходит к столу и пододвигает лист к вам.%SPEECH_ON%Я хочу, чтобы ты нашёл её и убил. Только принеси доказательство — без него платить не за что. Что скажешь?%SPEECH_OFF% | Вы входите в тесную каморку, где пахнет сыростью и перегаром. %employer% сидит, уставившись в пустоту, и не замечает вашего прихода, пока вы не кашляете. Он вздрагивает и поворачивается к вам.%SPEECH_ON%Прости, задумался. Слыхал про \'Мерзость Адской Ямы\'? Это когда кошмар выползает из земли и начинает жрать людей. Одна такая уже бродит по нашим полям — сожрала трёх фермеров и целое стадо овец.%SPEECH_OFF%Он встаёт и нервно пересчитывает кроны в кошеле.%SPEECH_ON%Иди, найди её и убей. И принеси доказательство — шкуру или ещё что-нибудь с этой твари. Плату получишь всю до кроны. Что скажешь?%SPEECH_OFF% | Вы заходите в просторную комнату. %employer% сидит на полу, опёршись спиной о стену. Рядом с ним лежат пустая миска и разбитая кружка. Подняв голову, он смотрит на вас воспалёнными глазами — видно, что он не спал уже несколько ночей.%SPEECH_ON%Я видел её. Своими глазами. Она выползла из норы на холме — огромная, с рогатыми черепами вместо лиц и пастями, которые щёлкали все разом. \'Мерзость Адской Ямы\' смотрела на меня... и я понял, что она голодна.%SPEECH_OFF%Он встаёт на ноги, и голос его становится твёрже.%SPEECH_ON%Иди на тот холм. Найди эту тварь и убей её. Я больше не могу видеть её в своих снах. Заплачу столько, сколько договоримся.%SPEECH_OFF%}",
			Image = "",
			List = [],
			ShowEmployer = true,
			ShowDifficulty = true,
			Options = [
				{
					Text = "{О каком вознаграждении идёт речь? | Это не такая уж простая просьба. | Я готов согласиться — за добрую плату. | Подобная работа и стоит немало. | Сколько ты готов заплатить за спокойные дороги?}",
					function getResult()
					{
						return "Negotiation";
					}

				},
				{
					Text = "{Похоже, вам нужны герои и дураки. | Риск не оправдан. | Нам это не подходит.}",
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
			ID = "Banter",
			Title = "По пути...",
			Text = "[img]gfx/ui/events/event_66.png[/img]{Вы идёте по следу, и ветер приносит запах гнили и кислой слизи — у некоторых из ваших людей слезятся глаза. След странный: широкая борозда в земле, будто тварь ползла не на лапах, а на брюхе. Борозда при этом мелкая, словно тварь весит куда меньше, чем кажется. Или умеет распределять свой вес. Вы сжимаете рукоять меча. Цель уже недалеко. | Вы находите место, где кормилась \'Мерзость Адской Ямы\'. Овечья туша разорвана на части, клочья шерсти и кости раскиданы по всей поляне, будто тварь отрывала куски и швыряла их куда попало. Кости обглоданы до белизны — ни жилы, ни мяса. Ни один обычный зверь так не ест. Вы поднимаете голову и видите вдалеке чёрную, маслянистую тень. Она движется. | Ваши люди шепчутся между собой. Один говорит, что \'Мерзость Адской Ямы\' умеет принимать чужой облик. Другой — что у неё нет глаз и она чует жертву по запаху страха. Вы приказываете замолчать.%SPEECH_ON%Заткнулись. На охоте уши нужны, а не языки.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Будьте начеку!",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Encounter",
			Title = "Когда вы приближаетесь...",
			Text = "[img]gfx/ui/events/rat_event_01.png[/img]{Вы выходите на поляну и видите её. Это месиво из плоти, которое кто-то слепил из десятка разных тварей и бросил как есть. Из серой вздутой кожи торчат рогатые головы на кривых шеях — пасти клацают вразнобой. Позади твари тянется толстый членистый хвост, и на его конце тоже зубы. Она движется не как живое существо — она течёт вперёд, как грязевой поток, дёргая лапами и хвостом. \'Мерзость Адской Ямы\' замечает вас, и все её головы разом поворачиваются в вашу сторону. По спине бежит холодок, но вы стоите на месте и поднимаете меч. | Вы обходите скалу и замираете. Тварь лежит на холме и почти не шевелится — только кожа на её боках мерно вздрагивает. Стоит вам сделать ещё шаг, как её шеи дёргаются, и \'Мерзость Адской Ямы\' медленно разворачивается к вам. Из складок мяса выворачивается огромная пасть, усеянная длинными клыками. Она издаёт не рык, а высокий, скрежучий визг, от которого закладывает уши. Вы обнажаете меч и приказываете отряду сомкнуть ряды. | Вы выходите на равнину и видите её. Трудно сказать, где у неё перед, а где зад: с одной стороны торчат лапы с кривыми когтями, с другой волочится толстый хвост, а пасти открываются по всему телу. \'Мерзость Адской Ямы\' похожа на спрута, которого вывернули наизнанку и бросили здесь умирать. Её кожа серая, мокрая, покрытая наростами. Кто-то из ваших людей делает шаг назад, но вы приказываете стоять на месте. Вы поднимаете меч и идёте вперёд — отряд шаг за шагом тянется следом.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "В атаку!",
					function getResult()
					{
						this.Contract.getActiveState().onTargetAttacked(this.Contract.m.Target, this.Contract.m.IsPlayerAttacking);
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "AnimalActivist",
			Title = "Когда вы приближаетесь...",
			Text = "[img]gfx/ui/events/event_17.png[/img]{Вы подходите к месту, где, по слухам, обитает \'Мерзость Адской Ямы\', но вместо твари у пещеры находите человека. Он сидит на корточках, записывая что-то в потёртую книгу. Заметив людей, он поднимает голову и удивлённо приподнимает брови.%SPEECH_ON%Ты здесь, чтобы убить её?%SPEECH_OFF%Вы киваете. Он вздыхает и закрывает книгу.%SPEECH_ON%Зря. Эта тварь — последняя в своём роде. Убьёшь её — и таких больше не будет нигде. Она не нападает на людей без причины: только защищает логово. Люди сами лезут к ней под зубы, а потом нанимают охотников.%SPEECH_OFF%Он протягивает вам кошель.%SPEECH_ON%Возьми %bribe% крон и просто уйди. Скажи нанимателю, что тварь мертва. Я дам тебе и старую шкуру, которую нашёл у норы, — сгодится как доказательство. Ну что, по рукам?%SPEECH_OFF% | У входа в логово сидит странный человек: одет в лохмотья, но держится и говорит как книжник. Он толкует про природу, про порядок вещей и о том, что у каждой твари есть своё место в этом мире. Вы слушаете его с полминуты, потом перебиваете.%SPEECH_ON%Про мир можешь не толковать. Мне за голову этой твари платят, а не за речи.%SPEECH_OFF%Он вздыхает и достаёт из-за пазухи тугой мешок.%SPEECH_ON%Тогда слушай дело. Вот тебе %bribe% крон, и шкуру старую у норы нашёл — заберёшь вместе с монетами. Просто уйдёшь, а своему нанимателю скажешь, что тварь мертва. По рукам?%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Прочь с дороги, глупец. Нам нужно убить зверя.",
					function getResult()
					{
						this.Contract.getActiveState().onTargetAttacked(this.Contract.m.Target, this.Contract.m.IsPlayerAttacking);
						return 0;
					}

				},
				{
					Text = "Хорошо. Я принимаю твоё предложение.",
					function getResult()
					{
						return "AnimalActivistAccept";
					}

				}
			],
			function start()
			{
				this.Flags.set("IsAnimalActivist", false);
			}

		});
		this.m.Screens.push({
			ID = "AnimalActivistAccept",
			Title = "Сделка...",
			Text = "[img]gfx/ui/events/event_17.png[/img]{Вы смотрите на кошель, потом на пещеру, потом снова на человека. Пожимаете плечами и забираете деньги.%SPEECH_ON%Нанимателю скажу, что убил её.%SPEECH_OFF%Он радостно кивает и протягивает вам старую, потёртую шкуру \'Мерзости Адской Ямы\'.%SPEECH_ON%Вот, это должно сойти за доказательство. Твой хозяин вряд ли отличит. Спасибо тебе, наёмник. Ты спас не просто зверя — ты сохранил частичку этого мира.%SPEECH_OFF%Вы прячете шкуру в мешок и уходите, стараясь не смотреть в сторону пещеры.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Праведник. Ага.",
					function getResult()
					{
						local bribe = this.Flags.get("Bribe");
						this.World.Assets.addMoney(bribe);

						if (this.Contract.m.Target != null && !this.Contract.m.Target.isNull())
						{
							this.Contract.m.Target.getSprite("selection").Visible = false;
							this.Contract.m.Target.setOnCombatWithPlayerCallback(null);
							this.Contract.m.Target.die();
							this.Contract.m.Target = null;
						}

						this.Flags.set("BribeAccepted", true);
						this.Contract.setState("Return");
						return 0;
					}

				}
			],
			function start()
			{
				local bribe = this.Flags.get("Bribe");
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + bribe + "[/color] крон"
				});
			}

		});
		this.m.Screens.push({
			ID = "BeastFight",
			Title = "Когда вы приближаетесь...",
			Text = "[img]gfx/ui/events/event_129.png[/img]{Вы подходите к месту, где должна быть тварь, и замираете. Она не одна. Вокруг \'Мерзости Адской Ямы\' кружат несколько волкокрысов — и это явно не дружеский хоровод. Один волкокрыс вцепился зубами в её толстый хвост, другой уже висит на боку. \'Мерзость Адской Ямы\' мечется и пытается сбросить их, над поляной стоит визг. Ваши люди смотрят на это в немом удивлении.%SPEECH_ON%Они что, дерутся между собой?%SPEECH_OFF%Вы киваете и медленно обнажаете меч.%SPEECH_ON%Пусть порвут друг друга. А нам достанется лёгкая часть.%SPEECH_OFF%}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Пока они заняты друг другом — в атаку!",
					function getResult()
					{
						local p = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						p.CombatID = "HellPit";
						p.Music = this.Const.Music.RatTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Edge;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Random;
						this.Const.World.Common.addUnitsToCombat(p.Entities, this.Const.World.Spawn.WolfRat, 100 * this.Contract.getDifficultyMult() * this.Contract.getScaledDifficultyMult(), this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts).getID());
						this.World.Contracts.startScriptedCombat(p, false, true, true);
						return 0;
					}

				}
			],
			function start()
			{
				this.Flags.set("IsBeastFight", false);
			}

		});
		this.m.Screens.push({
			ID = "MerchantDistress",
			Title = "Когда вы приближаетесь...",
			Text = "[img]gfx/ui/events/event_41.png[/img]{Вы выходите на дорогу и видите караван. Телеги спешно разворачиваются, погонщики кричат — а им в ответ из леса несётся визг, похожий на скрежет ржавой пилы. Из-под деревьев выползает \'Мерзость Адской Ямы\', и за телегами мелькает её толстый хвост. Вы видите, как когтистая лапа цепляет возницу и выдирает его из телеги. Крик обрывается на полуслове. Вы обнажаете меч и приказываете отряду ускориться — ещё минута, и спасать будет уже некого. | Караван уже разгромлен, но \'Мерзость Адской Ямы\' всё ещё кружит вокруг телег, выбирая, кого съесть следующим. Из-под одной телеги торчат сапоги — под ней сжался на земле погонщик и зажимает рот обеими руками. Вы кричите ему, чтобы он бежал, но крик тонет в визге твари и грохоте ломающихся телег. Вздохнув, вы поднимаете меч и бросаетесь вперёд.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Атакуйте!",
					function getResult()
					{
						local p = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						p.CombatID = "HellPit";
						p.Music = this.Const.Music.RatTracks;
						p.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Edge;
						p.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Random;
						p.Entities.push({
							ID = this.Const.EntityType.CaravanDonkey,
							Variant = 0,
							Row = -1,
							Script = "scripts/entity/tactical/objective/donkey",
							Faction = this.Const.Faction.PlayerAnimals,
							Callback = null
						});
						p.Entities.push({
							ID = this.Const.EntityType.CaravanDonkey,
							Variant = 0,
							Row = -1,
							Script = "scripts/entity/tactical/objective/donkey",
							Faction = this.Const.Faction.PlayerAnimals,
							Callback = null
						});
						p.Entities.push({
							ID = this.Const.EntityType.CaravanHand,
							Variant = 0,
							Row = -1,
							Script = "scripts/entity/tactical/humans/caravan_hand",
							Faction = this.Const.Faction.PlayerAnimals,
							Callback = null
						});
						p.Entities.push({
							ID = this.Const.EntityType.CaravanHand,
							Variant = 0,
							Row = -1,
							Script = "scripts/entity/tactical/humans/caravan_hand",
							Faction = this.Const.Faction.PlayerAnimals,
							Callback = null
						});
						p.Entities.push({
							ID = this.Const.EntityType.CaravanHand,
							Variant = 0,
							Row = -1,
							Script = "scripts/entity/tactical/humans/caravan_hand",
							Faction = this.Const.Faction.PlayerAnimals,
							Callback = null
						});
						this.World.Contracts.startScriptedCombat(p, false, true, true);
						return 0;
					}

				},
				{
					Text = "Отступайте!",
					function getResult()
					{
						this.Flags.set("IsMerchantInDistress", false);
						return 0;
					}

				}
			],
			function start()
			{
			}

		});
		this.m.Screens.push({
			ID = "MerchantDistressSuccess",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/event_41.png[/img]{Вы вытираете клинок о траву и подходите к уцелевшему купцу. Он сидит на земле, обхватив голову руками, и трясётся. Вы кладёте руку ему на плечо.%SPEECH_ON%Всё кончено. Вы живы.%SPEECH_OFF%Он поднимает голову и смотрит на вас с благодарностью.%SPEECH_ON%Спасибо... спасибо, что пришли. Я думал, это конец.%SPEECH_OFF%Он осматривает разбитые телеги и тяжело вздыхает.%SPEECH_ON%Отблагодарить вас деньгами не могу — всё моё добро разгромлено и растащено. Но дайте-ка вашу карту.%SPEECH_OFF%Он раскладывает лист на колене и неумело выводит метку на краю. Потом отдаёт его вам.%SPEECH_ON%Мне про это место купец один рассказывал — старое захоронение, говорят, там и припасы, и золото. Сам я ещё туда не ходил. Возьмите. Это лучшее, что я могу вам дать.%SPEECH_OFF%Вы киваете и прячете карту в седельную сумку.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Надо будет заглянуть в это место.",
					function getResult()
					{
						this.Contract.setState("Return");
						local bases = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Undead).getSettlements();
						local candidates_location = [];

						foreach( b in bases )
						{
							if (!b.getLoot().isEmpty() && !b.isLocationType(this.Const.World.LocationType.Unique) && !b.getFlags().get("IsEventLocation"))
							{
								candidates_location.push(b);
							}
						}

						if (candidates_location.len() == 0)
						{
							return 0;
						}

						local location = candidates_location[this.Math.rand(0, candidates_location.len() - 1)];
						this.World.uncoverFogOfWar(location.getTile().Pos, 700.0);
						location.getFlags().set("IsEventLocation", true);
						location.setDiscovered(true);
						this.World.getCamera().moveTo(location);
						return 0;
					}

				}
			],
			function start()
			{
			}

		});
		this.m.Screens.push({
			ID = "MerchantDistressFailure",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/event_60.png[/img]{Битва окончена, но спасать уже никого. Караван разгромлен, купец мёртв, а его товары разбросаны по полю. Вы обходите тела — ни одного выжившего. Остаётся приказать отряду собрать всё, что ещё представляет хоть какую-то ценность. Вы не спасли их, но и твари больше никого не убьют. На этих землях такое тоже считается удачей.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "По крайней мере, кончено с этой тварью.",
					function getResult()
					{
						this.Contract.setState("Return");
						return 0;
					}

				}
			],
			function start()
			{
			}

		});
		this.m.Screens.push({
			ID = "Victory",
			Title = "После битвы...",
			Text = "[img]gfx/ui/events/rat_event_02.png[/img]{\'Мерзость Адской Ямы\' падает, пронзённая клинками ваших людей. Вы стоите над её телом — оно всё ещё подёргивается. Вы отрезаете кусок толстой шкуры и прячете его в мешок: доказательство для нанимателя. Ваши люди перевязывают раны и собираются. Пора возвращаться. | Вы проходите по полю боя, проверяя, не шевелится ли что-нибудь ещё. \'Мерзость Адской Ямы\' лежит, распластанная на земле, и её тело медленно теряет форму. Вы наклоняетесь над её боком и отрезаете кусок шкуры — он ещё тёплый. Затем бросаете его в мешок и приказываете отряду собираться. %employer% ждёт. | Битва окончена. Вы стоите над телом твари и чувствуете странную пустоту — не от усталости, а оттого, что только что убили то, чего быть на свете не должно. Вы поднимаете меч и отрезаете кусок шкуры. Ваши люди уже собрались. Пора уходить.}",
			Image = "",
			List = [],
			Options = [
				{
					Text = "Мы сделали это.",
					function getResult()
					{
						return 0;
					}

				}
			]
		});
		this.m.Screens.push({
			ID = "Success",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_77.png[/img]{Вы входите в кабинет нанимателя, заваленный бумагами и картами, и без лишних слов бросаете на стол кусок шкуры \'Мерзости Адской Ямы\'. %employer% смотрит на шкуру, потом на вас.%SPEECH_ON%Это... от неё?%SPEECH_OFF%Вы киваете. Он медленно поднимает шкуру и рассматривает её на свету.%SPEECH_ON%Значит, она действительно мертва. Ну и пусть гниёт в земле. Надеюсь, больше никогда о таких не услышу.%SPEECH_OFF%Он кладёт шкуру на стол и протягивает вам кошель.%SPEECH_ON%Плата, как договаривались. Ты заслужил каждую крону. Спасибо, наёмник.%SPEECH_OFF%Вы забираете кошель и выходите из комнаты. | %employer% стоит у окна, когда вы входите. Он поворачивается и видит шкуру в вашей руке.%SPEECH_ON%Ты сделал это. Визги в полях уже стихли — мне доложили. Ты избавил мою землю от этого кошмара.%SPEECH_OFF%Он подходит к столу и достаёт кошель.%SPEECH_ON%Возьми это. Ровно столько, сколько обещал.%SPEECH_OFF%Вы забираете кошель и взвешиваете его на ладони. Хорошая тяжесть.}",
			Image = "",
			Characters = [],
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "Удачная охота.",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractSuccess);
						this.World.Assets.addMoney(this.Contract.m.Payment.getOnCompletion());
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractSuccess, "Избавил город от \'Мерзости Адской Ямы\'");
						this.World.Contracts.finishActiveContract();
						return 0;
					}

				}
			],
			function start()
			{
				this.List.push({
					id = 10,
					icon = "ui/icons/asset_money.png",
					text = "Вы получаете [color=" + this.Const.UI.Color.PositiveEventValue + "]" + this.Contract.m.Payment.getOnCompletion() + "[/color] крон"
				});
				this.Contract.m.SituationID = this.Contract.resolveSituation(this.Contract.m.SituationID, this.Contract.m.Home, this.List);
			}

		});
		this.m.Screens.push({
			ID = "Failure",
			Title = "По возвращении...",
			Text = "[img]gfx/ui/events/event_43.png[/img]{Вы входите в тесный кабинет нанимателя, пропахший воском и чернилами, и бросаете на стол шкуру, которую вам дал странный человек. %employer% поднимает её двумя пальцами и принюхивается.%SPEECH_ON%Сухая. Выдубленная. Пахнет не кровью, а старым сундуком. Ей лет пять, не меньше — где тварь?%SPEECH_OFF%Вы открываете рот, чтобы ответить, но он поднимает руку.%SPEECH_ON%Не надо. Я уже всё понял. Пытаешься всучить мне старьё вместо трофея — и ещё плату просишь.%SPEECH_OFF%Он качает головой и кивает в сторону двери.%SPEECH_ON%Убирайся отсюда, наёмник. И не возвращайся.%SPEECH_OFF%Вы выходите. Дверь за вами захлопывается.}",
			Image = "",
			List = [],
			ShowEmployer = true,
			Options = [
				{
					Text = "Неудивительно.",
					function getResult()
					{
						this.World.Assets.addBusinessReputation(this.Const.World.Assets.ReputationOnContractFail * 2);
						this.World.FactionManager.getFaction(this.Contract.getFaction()).addPlayerRelation(this.Const.World.Assets.RelationCivilianContractFail * 2, "Пытался выдать старую шкуру за трофей");
						this.World.Contracts.finishActiveContract(true);
						return 0;
					}

				}
			]
		});
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"bribe",
			this.m.Flags.get("Bribe")
		]);
		_vars.push([
			"direction",
			this.m.Target == null || this.m.Target.isNull() ? "" : this.Const.Strings.Direction8[this.World.State.getPlayer().getTile().getDirection8To(this.m.Target.getTile())]
		]);
	}

	function onHomeSet()
	{
		if (this.m.SituationID == 0)
		{
			this.m.SituationID = this.m.Home.addSituation(this.new("scripts/entity/world/settlements/situations/ambushed_trade_routes_situation"));
		}
	}

	function onClear()
	{
		if (this.m.IsActive)
		{
			if (this.m.Target != null && !this.m.Target.isNull())
			{
				this.m.Target.setAttackableByAI(true);
				this.m.Target.getSprite("selection").Visible = false;
				this.m.Target.setOnCombatWithPlayerCallback(null);
				this.m.Target.getController().getBehavior(this.Const.World.AI.Behavior.ID.Flee).setEnabled(true);
				this.m.Target.getController().getBehavior(this.Const.World.AI.Behavior.ID.Attack).setEnabled(true);
			}

			this.m.Home.getSprite("selection").Visible = false;
		}

		if (this.m.Home != null && !this.m.Home.isNull() && this.m.SituationID != 0)
		{
			local s = this.m.Home.getSituationByInstance(this.m.SituationID);

			if (s != null)
			{
				s.setValidForDays(3);
			}
		}
	}

	function onIsValid()
	{
		return true;
	}

	function onSerialize( _out )
	{
		if (this.m.Target != null && !this.m.Target.isNull())
		{
			_out.writeU32(this.m.Target.getID());
		}
		else
		{
			_out.writeU32(0);
		}

		this.contract.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		local target = _in.readU32();

		if (target != 0)
		{
			this.m.Target = this.WeakTableRef(this.World.getEntityByID(target));
		}

		this.contract.onDeserialize(_in);
	}

});

