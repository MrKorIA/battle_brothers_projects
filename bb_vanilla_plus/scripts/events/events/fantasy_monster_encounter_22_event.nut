this.fantasy_monster_encounter_22_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_22_event";
		this.m.Title = "Неожиданное событие...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_31.png[/img]{Заблудившись в деревенских переулках, вы заходите в дом на краю глухого проулка. Внутри стоит липкий смрад пота, а из темноты доносятся стоны. Приглядевшись, вы различаете сплетённые тела: толпа обнажённых людей в масках предаётся утехам прямо на полу.\n\nНе здесь ли, по рассказам пьяниц, знать утоляет свои тайные прихоти? Вы уже собираетесь уйти, но замечаете в центре круга странного идола. Его уродливый облик не похож ни на одну тварь в этом мире, и от одного взгляда на него по спине пробегает холодок.\n\nОдин из мужчин замечает вас. Он бросается навстречу, неуклюже размахивая руками.%SPEECH_ON%Ублюдок! Кто ты такой? Как сюда попал? Из какой сточной канавы выполз, крыса?%SPEECH_OFF%Вы не успеваете ответить: остальные один за другим хватаются за оружие. Живым вас отсюда явно не собираются выпускать.%SPEECH_ON%Босс, кто эти ублюдки? Что здесь, к чёрту, творится?%SPEECH_OFF%Вы ещё никогда вы не были так рады, что рядом %randombrother%.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "К оружию!",
					function getResult( _event )
					{
						local pp = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						pp.CombatID = "Event";
						pp.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						pp.LocationTemplate.Template[0] = "tactical.xxtactical_ruintown";
						pp.LocationTemplate.Fortification = this.Const.Tactical.FortificationType.Walls;
						pp.Music = this.Const.Music.CivilianTracks;
						pp.IsAutoAssigningBases = false;
						pp.Entities = [];
						local setNaked = function( _entity, _tag )
						{
							_entity.assignRandomEquipment = function() {};
							_entity.setName("Обнажённый мужчина");
							_entity.getItems().clear();
							_entity.getItems().equip(this.new("scripts/items/weapons/arming_sword"));
							_entity.getSprite("beard").setBrush("");
							_entity.getSprite("beard_top").setBrush("");
							_entity.getSprite("head").setBrush("bust_head_787" + this.Math.rand(4, 5));
						}
						for( local i = 0; i < 6; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 0,
								Script = "scripts/entity/tactical/humans/mercenary",
								Faction = this.Const.Faction.Enemy,
								Callback = setNaked.bindenv(this)
							});
						}
						setNaked = function( _entity, _tag )
						{
							_entity.assignRandomEquipment = function() {};
							_entity.setName("Обнажённая женщина");
							_entity.getItems().clear();
							_entity.getItems().equip(this.new("scripts/items/weapons/battle_whip"));
							_entity.m.Sound[this.Const.Sound.ActorEvent.DamageReceived] = ["sounds/enemies/ghost_death_01.wav"];
							_entity.m.Sound[this.Const.Sound.ActorEvent.Death] = ["sounds/enemies/ghost_death_02.wav"];
							_entity.m.Sound[this.Const.Sound.ActorEvent.Fatigue] = _entity.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
							_entity.m.Sound[this.Const.Sound.ActorEvent.Flee] = _entity.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
							_entity.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived] = _entity.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
							_entity.m.SoundVolume[this.Const.Sound.ActorEvent.NoDamageReceived] = 1.2;
							_entity.m.SoundVolume[this.Const.Sound.ActorEvent.DamageReceived] = 1.4;
							_entity.getSprite("body").setBrush("bust_naked_body_78" + this.Math.rand(69, 70));
							_entity.getSprite("hair").setBrush("hair_black_787" + this.Math.rand(0, 6));
							_entity.getSprite("beard").setBrush("");
							_entity.getSprite("beard_top").setBrush("");
							_entity.getSprite("head").setBrush("bust_head_787" + this.Math.rand(4, 5));
						}
						for( local i = 0; i < 5; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 0,
								Script = "scripts/entity/tactical/humans/peasant",
								Faction = this.Const.Faction.Enemy,
								Callback = setNaked.bindenv(this)
							});
						}
						setNaked = function( _entity, _tag )
						{
							_entity.assignRandomEquipment = function() {};
							_entity.setName("Обнажённый благородный рыцарь");
							_entity.getItems().clear();
							_entity.getItems().equip(this.new("scripts/items/weapons/greataxe"));
							_entity.getSkills().add(this.new("scripts/skills/racial/champion_racial"));
							_entity.getSkills().add(this.new("scripts/skills/perks/perk_nimble"));
							_entity.getSkills().add(this.new("scripts/skills/perks/perk_steel_brow"));
							_entity.getSprite("miniboss").setBrush("bust_miniboss");
							_entity.getSprite("beard").setBrush("");
							_entity.getSprite("beard_top").setBrush("");
							_entity.getSprite("head").setBrush("bust_head_787" + this.Math.rand(4, 5));
						}
						pp.Entities.push({
							ID = this.Const.EntityType.AlpShadow,
							Variant = 0,
							Row = 0,
							Script = "scripts/entity/tactical/humans/knight",
							Faction = this.Const.Faction.Enemy,
							Callback = setNaked.bindenv(this)
						});
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Бежим!",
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
			Text = "[img]gfx/ui/events/event_31.png[/img]{Все обнажённые враги мертвы. Обыскивая дом после боя, вы обнаруживаете, что мерзкий идол бесследно исчез. Что здесь происходило — вам остаётся только гадать.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Странное было место...",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
				this.World.Assets.addMoney(200);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете 200 крон"
				});
				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/misc/xxnakedpotion");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 11,
					icon = "ui/items/" + item.getIcon(),
					text = "Вы получаете "  + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				this.List.push({
					id = 11,
					icon = "ui/icons/mood_01.png",
					text = "Один из дворянских родов отныне считает вас врагом."
				});
				local nobles = this.World.FactionManager.getFactionsOfType(this.Const.FactionType.NobleHouse);
				nobles = nobles[this.Math.rand(0, nobles.len() - 1)];
				if (nobles != null)
				{
					nobles.addPlayerRelation(-100.0, "Вас считают предателями");
				}
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_31.png[/img]{Вы потерпели поражение и едва спаслись бегством.}",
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
		if (this.World.getTime().Days < 150)
		{
			return;
		}
		if (this.World.Assets.getMoney() < 15000)
		{
			return;
		}
		if (this.World.Flags.get("FantasyEventOn") != 1)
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

