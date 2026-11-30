this.fantasy_monster_encounter_2_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_2_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_60.png[/img]{Вдали вы видите людей, на которых нападают орды монстров. К сожалению, большинство из них уже погибли, и только несколько выживших умирают в агонии с криками боли. Спасти их уже слишком поздно, но, победив монстров, вы сможете спасти их багаж и ценные вещи. Или лучше убежать, пока монстры не обратили внимания на ваших наемников.}",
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
						pp.Music = [
						"music/noble_01.ogg",
						"music/noble_02.ogg",
						"music/undead_01.ogg",
						"music/undead_02.ogg",
						"music/undead_03.ogg",
						"music/orcs_01.ogg",
						"music/orcs_02.ogg",
						"music/orcs_03.ogg",
						"music/goblins_01.ogg",
						"music/goblins_02.ogg",
						"music/beasts_01.ogg",
						"music/beasts_02.ogg",
						"music/civilians_01.ogg"
						];
						pp.IsAutoAssigningBases = false;
						if (this.Math.rand(1, 100) <= 25)
						{
							pp.PlayerDeploymentType = this.Const.Tactical.DeploymentType.Center;
							pp.EnemyDeploymentType = this.Const.Tactical.DeploymentType.Circle;
						}
						pp.Entities = [];
						local vv = this.Math.rand(1, 3);
						local mtype1;
						local mtype2;
						local mnum1;
						local mnum2;
						if (vv == 1)
						{
							mnum1 = 4;
							mtype1 = "scripts/entity/tactical/enemies/xxmob_hwarang";
							mnum2 = 3;
							mtype2 = "scripts/entity/tactical/enemies/xxmob_hwarang";
						}
						else if (vv == 2)
						{
							mnum1 = 1;
							mtype1 = "scripts/entity/tactical/enemies/xxmob_wokousamurai";
							mnum2 = 4;
							mtype2 = "scripts/entity/tactical/enemies/xxmob_wokou";
						}
						else
						{
							mnum1 = 1;
							mtype1 = "scripts/entity/tactical/enemies/xxmob_hunscaptain";
							mnum2 = 4;
							mtype2 = "scripts/entity/tactical/enemies/xxmob_huns";
						}
						for( local i = 0; i < mnum1; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 0,
								Script = mtype1,
								Faction = this.Const.Faction.Enemy
							});
						}
						for( local i = 0; i < mnum2; i = ++i )
						{
							pp.Entities.push({
								ID = this.Const.EntityType.AlpShadow,
								Variant = 0,
								Row = 1,
								Script = mtype2,
								Faction = this.Const.Faction.Enemy
							});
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
			}
		});
		this.m.Screens.push({
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_112.png[/img]{После ожесточенного сражения ваш отряд одержал победу. Все люди погибли, но их багаж и ценности остались невредимыми.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Давайте возьмем деньги и уйдем отсюда.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				_event.m.Title = "После битвы...";
				local xxmoney = this.Math.rand(500, 1000);
				this.World.Assets.addMoney(xxmoney);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "Вы получаете " + xxmoney + " золота"
				});
				this.List.push({
					id = 12,
					icon = "ui/icons/difficulty_easy.png",
					text = "A hideout of exotic villains will now appear"
				});
				_event.spawnTowns();
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]{Ваша группа потерпела поражение и сумела сбежать.}",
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
			c = ::World.spawnLocation("scripts/entity/world/locations/xxbanditcamp_location", t.Coords);
		}
		if (c != null)
		{
			c.setBanner("banner_bandits_08");
			c.onSpawned();
			bss.addSettlement(c, false);
		}
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 50)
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

