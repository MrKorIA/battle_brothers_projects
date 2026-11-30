this.xxruinedtown_enter_event <- this.inherit("scripts/events/event", {
	m = {	},
	function create()
	{
		this.m.ID = "event.xxruinedtown_enter_event";
		this.m.Title = "По мере приближения...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_71.png[/img]{Город разрушен, превращен в пепел. Ни одного жителя не видно. Вы чувствуете, что что-то не так. Бесконечная злоба медленно приближается. Это ни что иное, как...}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Бандиты!",
					function getResult( _event )
					{
						local pp = this.World.State.getLocalCombatProperties(this.World.State.getPlayer().getPos());
						pp.CombatID = "Event";
						pp.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						pp.LocationTemplate.Template[0] = "tactical.xxtactical_ruintown";
						pp.LocationTemplate.Fortification = this.Const.Tactical.FortificationType.Walls;
						pp.LocationTemplate.ForceLineBattle = false;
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
						local unit;
						if (!::World.Flags.has("ruintownL"))
						{
							::World.Flags.set("ruintownL", 1);
						}
						local vv = ::World.Flags.get("ruintownL");
						if (vv == 1)
						{
							pp.Music = ::Const.Music.BanditTracks;
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 2, Script = "scripts/entity/tactical/enemies/xxmob_unknown", Faction = ::Const.Faction.Enemy });
							for( local i = 0; i < 4; i = ++i )
							{
								unit = clone ::Const.World.Spawn.Troops.Mercenary; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.MercenaryRanged; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							}
							for( local i = 0; i < 2; i = ++i )
							{
								unit = clone ::Const.World.Spawn.Troops.BountyHunter; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.BountyHunterRanged; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.BanditRaider; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.BanditMarksman; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							}
							unit = clone ::Const.World.Spawn.Troops.MercenaryLOW; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.BanditRaiderWolf; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.MasterArcher; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.HedgeKnight; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.BanditLeader; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
						}
						else if (vv == 2)
						{
							pp.Music = ::Const.Music.UndeadTracks;
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 4, Script = "scripts/entity/tactical/enemies/xxmob_archlich", Faction = ::Const.Faction.Enemy });
							for( local i = 0; i < 4; i = ++i )
							{
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 0, Script = "scripts/entity/tactical/enemies/zombie_treasure_hunter", Faction = ::Const.Faction.Enemy });
								unit = clone ::Const.World.Spawn.Troops.ZombieBetrayer; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.ZombieKnight; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.SkeletonHeavyPolearm; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							}
							unit = clone ::Const.World.Spawn.Troops.SkeletonLight; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.SkeletonMedium; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
							unit = clone ::Const.World.Spawn.Troops.SkeletonMediumPolearm; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
						}
						else if (vv == 3)
						{
							pp.Music = ::Const.Music.OrcsTracks;
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 4, Script = "scripts/entity/tactical/enemies/xxmob_orcking", Faction = ::Const.Faction.Enemy });
							for( local i = 0; i < 4; i = ++i ) { unit = clone ::Const.World.Spawn.Troops.OrcWarrior; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit); }
							for( local i = 0; i < 3; i = ++i ) { unit = clone ::Const.World.Spawn.Troops.OrcBerserker; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit); }
							for( local i = 0; i < 2; i = ++i )
							{
								unit = clone ::Const.World.Spawn.Troops.OrcYoung; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.OrcYoungLOW; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								unit = clone ::Const.World.Spawn.Troops.OrcWarriorLOW; unit.Faction <- ::Const.Faction.Enemy; pp.Entities.push(unit);
								pp.Entities.push({ ID = ::Const.EntityType.OrcWarlord, Variant = 0, Row = 3, Script = "scripts/entity/tactical/enemies/orc_warlord", Faction = ::Const.Faction.Enemy });
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 2, Script = "scripts/entity/tactical/enemies/xxmob_orclong", Faction = ::Const.Faction.Enemy });
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 2, Script = "scripts/entity/tactical/enemies/xxmob_orchunter", Faction = ::Const.Faction.Enemy });
							}
						}
						else if (vv == 4)
						{
							pp.Music = ::Const.Music.BeastsTracks;
							for( local i = 0; i < 3; i = ++i ) { pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 0, Script = "scripts/entity/tactical/enemies/xxmob_minderking", Faction = ::Const.Faction.Enemy }); }
							for( local i = 0; i < 7; i = ++i )
							{
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 1, Script = "scripts/entity/tactical/enemies/xxmob_minder", Faction = ::Const.Faction.Enemy });
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 2, Script = "scripts/entity/tactical/enemies/xxmob_minder", Faction = ::Const.Faction.Enemy });
							}
						}
						else
						{
							pp.Music = ::Const.Music.BeastsTracks;
							if (this.Math.rand(1, 2) == 1)
							{
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 0 Script = "scripts/entity/tactical/enemies/xxmob_demon", Faction = ::Const.Faction.Enemy });
							}
							else
							{
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 3 Script = "scripts/entity/tactical/enemies/xxmob_demonking", Faction = ::Const.Faction.Enemy });
							}
							for( local i = 0; i < 6; i = ++i )
							{
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 1, Script = "scripts/entity/tactical/enemies/xxmob_abomi", Faction = ::Const.Faction.Enemy });
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = 2, Script = "scripts/entity/tactical/enemies/xxmob_hellranger", Faction = ::Const.Faction.Enemy });
							}
						}
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Отступаем!",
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
				if (!::World.Flags.has("ruintownL"))
				{
					::World.Flags.set("ruintownL", 1);
				}
				local vv = ::World.Flags.get("ruintownL");
				if (vv == 1)
				{
					this.Options[0].Text = "Bandits!";
				}
				else if (vv == 2)
				{
					this.Options[0].Text = "Undead!";
				}
				else if (vv == 3)
				{
					this.Options[0].Text = "Orcs!";
				}
				else if (vv == 4)
				{
					this.Options[0].Text = "Infected!";
				}
				else
				{
					this.Options[0].Text = "Demons!";
				}
			}
		});
		this.m.Screens.push({
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_68.png[/img]{Кровавая битва закончилась. Лучше всего собрать полезные предметы и покинуть это место.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Готово",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
				this.World.Assets.getStash().makeEmptySlots(2);
				local vv = ::World.Flags.get("ruintownL");
				local item1 = this.new("scripts/items/misc/xxchaospotion");
				local item2;
				local money = 10000;
				if (vv == 1)
				{
					item2 = this.new("scripts/items/accessory/xx_potion_nice");
					money = 5000;
				}
				else if (vv == 2)
				{
					item2 = this.new("scripts/items/shields/xxbigbird_shield");
					money = 7000;
				}
				else if (vv == 3)
				{
					item2 = this.new("scripts/items/weapons/named/xxorc_flail_two_handed");
				}
				else if (vv == 4)
				{
					item2 = this.new("scripts/items/weapons/named/xxorc_axe_two_handed");
				}
				else
				{
					if ("LegendMod" in this.Const)
					{
						item2 = this.new("scripts/items/misc/xx11_lvlpotion");
					}
					else
					{
						item2 = this.new("scripts/items/armor/xxsteelarmor");
					}
				}
				this.World.Assets.getStash().add(item1);
				this.List.push({
					id = 10,
					icon = "ui/items/" + item1.getIcon(),
					text = "Вы получаете "  + this.Const.Strings.getArticle(item1.getName()) + item1.getName()
				});
				this.World.Assets.getStash().add(item2);
				this.List.push({
					id = 11,
					icon = "ui/items/" + item2.getIcon(),
					text = "Вы получаете "  + this.Const.Strings.getArticle(item2.getName()) + item2.getName()
				});
				this.World.Assets.addMoney(money);
				this.List.push({
					id = 12,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете " + money + " крон"
				});
				if (this.World.State.getLastLocation() != null)
				{
					this.World.State.getLastLocation().die();
				}
				if (vv < 5)
				{
					this.List.push({
						id = 12,
						icon = "ui/icons/contract_scroll.png",
						text = "The Guild has placed a bounty on another location."
					});
					::World.Flags.set("ruintownL", vv + 1);
					_event.spawnTowns();
				}
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]{Что это за место? Увидев возможность сбежать, вы решаете убежать отсюда.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Не стоило сюда приходить....",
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

	function spawnTowns()
	{
		local dss = [
			::Const.World.TerrainType.Impassable,
			::Const.World.TerrainType.Ocean,
			::Const.World.TerrainType.Swamp,
			::Const.World.TerrainType.Mountains
		];
		local bss = ::World.FactionManager.getFactionOfType(::Const.FactionType.Beasts);
		if (bss == null) return;
		local t = null; local c = null; local tr = 0;
		while (t == null && tr < 227)
		{
			tr = ++tr;
			t = bss.m.Deck[0].getTileToSpawnLocation(::Const.Factions.BuildCampTries * 1, dss, 1, 1000);
		}
		if (t != null)
		{
			c = ::World.spawnLocation("scripts/entity/world/locations/xxruinedtown_location", t.Coords);
		}
		if (c != null)
		{
			c.setBanner("banner_goblins_08");
			c.setVisibilityMult(1.0);
			c.setDiscovered(true);
			this.World.uncoverFogOfWar(c.getTile().Pos, 700.0);
			this.World.getCamera().moveTo(c);
			c.onSpawned();
			bss.addSettlement(c, false);
			this.logInfo("Ruined6 Town Next");
		}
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

