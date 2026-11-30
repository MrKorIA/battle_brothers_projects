this.xxbanditcamp_enter_event <- this.inherit("scripts/events/event", {
	m = {	},
	function create()
	{
		this.m.ID = "event.xxbanditcamp_enter_event";
		this.m.Title = "At the bandit hideout...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_54.png[/img]A sinister presence can be felt at the bandit hideout. It seems they have joined forces with exotic villains.",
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
						pp.Music = this.Const.Music.BanditTracks;
						pp.LocationTemplate = clone this.Const.Tactical.LocationTemplate;
						pp.LocationTemplate.Template[0] = "tactical.human_camp";
						pp.LocationTemplate.Fortification = this.Const.Tactical.FortificationType.Palisade;
						pp.LocationTemplate.CutDownTrees = true;
						pp.IsAutoAssigningBases = true;
						local mob;
						local r = this.Math.rand(1, 5);
						if (r == 1)
						{
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = this.Math.rand(1, 2), Script = "scripts/entity/tactical/enemies/xxmob_wokousamurai", Faction = ::Const.Faction.Enemy });
							mob = "xxmob_wokou";
						}
						else if (r == 2)
						{
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = this.Math.rand(1, 2), Script = "scripts/entity/tactical/enemies/xxmob_hunscaptain", Faction = ::Const.Faction.Enemy });
							mob = "xxmob_huns";
						}
						else
						{
							if (this.Math.rand(1, 4) == 3)
							{
								mob = [
									"xxmob_darkman",
									"xxmob_rogue",
									"xxmob_cultchamp",
									"xxmob_subzero",
									"xxmob_mage",
									"xxmob_shaolin",
									"xxmob_elfsword",
									"xxmob_battlemaster"
								];
								mob = mob[this.Math.rand(0, mob.len() - 1)];
								pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = this.Math.rand(1, 2), Script = "scripts/entity/tactical/enemies/" + mob, Faction = ::Const.Faction.Enemy });
							}
							mob = [
								"xxmob_amazon",
								"xxmob_execut",
								"xxmob_cultist",
								"xxmob_witchhunter",
								"xxmob_smasher",
								"xxmob_wokou",
								"xxmob_horseman_a",
								"xxmob_hwarang",
								"xxmob_huns",
								"xxmob_elf"
							];
							mob = mob[this.Math.rand(0, mob.len() - 1)];
						}
						for( local i = 0; i < this.Math.rand(6, 7); i = ++i )
						{
							pp.Entities.push({ ID = ::Const.EntityType.AlpShadow, Variant = 0, Row = this.Math.rand(1, 2), Script = "scripts/entity/tactical/enemies/" + mob, Faction = ::Const.Faction.Enemy });
						}
						this.Const.World.Common.addUnitsToCombat(pp.Entities, this.Const.World.Spawn.BanditBoss, 500, this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts).getID());
						_event.registerToShowAfterCombat("Victory", "Defeat");
						this.World.State.startScriptedCombat(pp, false, false, true);
						return 0;
					}
				},
				{
					Text = "Retreat!",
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
			ID = "Victory",
			Text = "[img]gfx/ui/events/event_112.png[/img]The fierce battle has ended. It\'s time to gather the loot.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "It was worth it.",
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
					this.World.State.getLastLocation().die();
				}
				this.World.Assets.addMoney(5000);
				this.List.push({
					id = 11,
					icon = "ui/items/supplies/money.png",
					text = "You gain 5000 crowns"
				});
				this.World.Assets.getStash().makeEmptySlots(1);
				local item = [
					"loot/growth_pearls_item",
					"loot/soul_splinter_item",
					"misc/snake_oil_item",
					"tools/acid_flask_item",
					"tools/holy_water_item",
					"accessory/cat_potion_item",
					"accessory/iron_will_potion_item",
					"accessory/lionheart_potion_item",
					"accessory/night_vision_elixir_item",
					"accessory/recovery_potion_item",
					"misc/happy_powder_item",
					"misc/potion_of_knowledge_item",
					"special/bodily_reward_item",
					"misc/xxrecallstone",
					"misc/xxchaospotion",
					"accessory/xx_potion_nice"
				];
				if ("LegendMod" in this.Const) {}	else
				{
					if (this.Math.rand(1, 100) <= 25)
					{
						item.extend([
					"helmets/xxhat_hairband",
					"helmets/xxhat_hunshat",
					"helmets/xxhat_hunshelm",
					"helmets/xxhat_hwaranghat",
					"helmets/xxhat_kasa",
					"helmets/xxhat_samurai",
					"helmets/xxknighthelm",
					"armor/xxdress",
					"armor/xxmonkrobe",
					"armor/xxsamuraiarmor",
					"armor/xxwokoulightarmor",
					"special/trade_jug_01_item",
					"special/trade_jug_02_item",
					"misc/potion_of_oblivion_item",
					"special/bodily_reward_item",
					"special/fountain_of_youth_item",
					"misc/xxrecallstone",
					"misc/xxchaospotion",
					"shields/xxwarboar_shield",
					"armor/xxsteelarmor",
					"misc/xxuscroll",
					"misc/xxpotion_of_oblivion",
					"misc/xxsbook_se",
					"misc/xx11_lvlpotion",
					"misc/xxmysteriouspotion",
					"accessory/xx_potion_nice",
					"misc/xxlimitpotion",
					"misc/xxreforged",
					"misc/xxreputation",
					"misc/xxnakedpotion"
						]);
					}
				}
				item = this.new("scripts/items/" + item[this.Math.rand(0, item.len() - 1)]);
				this.World.Assets.getStash().add(item);
				this.List.push({
					id = 12,
					icon = "ui/items/" + item.getIcon(),
					text = "You gain " + this.Const.Strings.getArticle(item.getName()) + item.getName()
				});
				_event.spawnTowns();
			}
		});
		this.m.Screens.push({
			ID = "Defeat",
			Text = "[img]gfx/ui/events/event_88.png[/img]Defeated in battle. Barely escaped with only life.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Shouldn\'t have come here...",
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

