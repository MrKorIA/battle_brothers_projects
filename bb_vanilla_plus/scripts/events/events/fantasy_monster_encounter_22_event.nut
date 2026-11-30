this.fantasy_monster_encounter_22_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_22_event";
		this.m.Title = "Sudden Events...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_31.png[/img]{You have lost your way in the village and stepped into a building at the end of a secluded alley. The place is filled with the sticky, pungent smell of sweat and the sounds of moaning. What you find is a group of masked, naked people tangled together, indulging in their secret pleasures.\n\nCould this be the very place the drunkards whispered about, where the high and mighty come to indulge in their secret vices? With a bitter smile, you are about to turn away when you notice a strange idol standing at the center of the gathering. The hideous and repulsive idol resembles no creature of this world. Simply looking at it sends a chill down your spine.\n\nSuddenly, one of the men notices your presence. He comes charging toward you, his grotesque member dangling as he shouts.%SPEECH_ON%You bastard! Who the hell are you? How did you get in here? What sewer did you crawl out of, you rat?%SPEECH_OFF%Before you can even offer an explanation, the mood turns hostile in an instant. One by one, the others begin drawing their weapons. It seems they have no intention of letting you leave alive. %SPEECH_ON%What the hell are these bastards, Boss? What\'s going on here?%SPEECH_OFF%You have never been so glad to hear %randombrother%'s voice.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Attack!",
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
							_entity.setName("Naked Man");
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
							_entity.setName("Naked Woman");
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
							_entity.setName("Naked Noble Knight");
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
					Text = "Run!",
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
			Text = "[img]gfx/ui/events/event_31.png[/img]{You have slain all of the Naked. After the battle, while searching the area, you discover that the hideous idol you saw earlier has mysteriously vanished without a trace. What on earth could have been going on here?}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "It was a strange place...",
					function getResult( _event )
					{
						return 0;
					}

				}
			],
			function start( _event )
			{
				_event.m.Title = "After the battle...";
				this.World.Assets.addMoney(200);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "You gain 200 crown"
				});
				this.World.Assets.getStash().makeEmptySlots(1);
				local item = this.new("scripts/items/misc/xxnakedpotion");
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 11,
					icon = "ui/items/" + item.getIcon(),
					text = "You gain "  + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				this.List.push({
					id = 11,
					icon = "ui/icons/mood_01.png",
					text = "A noble house has turned hostile against you."
				});
				local nobles = this.World.FactionManager.getFactionsOfType(this.Const.FactionType.NobleHouse);
				nobles = nobles[this.Math.rand(0, nobles.len() - 1)];
				if (nobles != null)
				{
					nobles.addPlayerRelation(-100.0, "You are considered traitors");
				}
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_31.png[/img]{You were defeated in battle and barely managed to escape with your life.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Damn it!",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				_event.m.Title = "After the battle...";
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

