this.xxfantasytown <- this.inherit("scripts/entity/world/settlement", {
	m = {},
	function create()
	{
		this.settlement.create();
		this.m.Name = this.Const.Strings.FT.FantasyTownName;
		this.m.DraftList = [
	"adventurous_noble_background",
	"apprentice_background",
	"brawler_background",
	"caravan_hand_background",
	"daytaler_background",
	"farmhand_background",
	"fisherman_background",
	"gambler_background",
	"graverobber_background",
	"hedge_knight_background",
	"houndmaster_background",
	"hunter_background",
	"juggler_background",
	"killer_on_the_run_background",
	"messenger_background",
	"militia_background",
	"peddler_background",
	"poacher_background",
	"raider_background",
	"retired_soldier_background",
	"sellsword_background",
	"slave_background",
	"slave_barbarian_background",
	"swordmaster_background",
	"thief_background",
	"squire_background",
	"vagabond_background",
	"wildman_background",
	"witchhunter_background",
	"xxhero_background",
	"xxhero_background",
	"xxhero_background",
	"xxhero_background",
	"xxhero_background",
	"xxi_female_background",
	"hunter_background",
	"poacher_background",
	"poacher_background"
		];
		this.m.UIDescription = "Нейтральный крупный город, в котором сосуществуют различные расы и нелюди.";
		this.m.Description = "Нейтральный крупный город, в котором сосуществуют различные расы и нелюди. Это место, которым не правят дворяне, является местом, где собираются таинственные и опасные люди для достижения своих целей.";
		this.m.UIBackgroundCenter = "ui/settlements/stronghold_03";
		this.m.UIBackgroundLeft = "ui/settlements/bg_houses_03_left";
		this.m.UIBackgroundRight = "ui/settlements/bg_houses_03_right";
		this.m.UIRampPathway = "ui/settlements/desert_ramp_01_cobblestone";
		this.m.UISprite = "ui/settlement_sprites/stronghold_03.png";
		this.m.Lighting = "world_stronghold_03_light";
		this.m.Rumors = this.Const.Strings.RumorsFarmingSettlement;
		this.m.Culture = this.Const.World.Culture.Neutral;
		this.m.Size = 3;
		this.m.LocationType = this.Const.World.LocationType.Unique;
		this.m.ShopSeed = this.Time.getRealTime() + this.Math.rand();
		this.m.RosterSeed = this.Time.getRealTime() + this.Math.rand();
		this.m.VisibilityMult = 1.5;
		this.m.Banner = this.World.Assets.getBannerID();
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/crowd_building"), 5);
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/tavern_building"), 4);
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/temple_building"), 3);
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/xxmarketplace_building"), 2);
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/xxarena_building"), 1);
		this.addBuilding(this.new("scripts/entity/world/settlements/buildings/xxmage_building"), 0);
		this.m.IsVisited = true;
		this.m.IsAttackable = false;
		this.m.IsDestructible = false;
		this.m.IsAttackableByAI = false;
		this.m.IsShowingStrength = false;
		this.m.IsScalingDefenders = false;
		this.m.IsShowingLabel = true;
		this.m.IsShowingBanner = true;
	}

	function onInit()
	{
        	this.settlement.onInit();
		::World.EntityManager.removeSettlement(this);
		this.addSprite("bodydummy").setBrush("world_stronghold_03");
        }

	function onAfterInit()
	{
        	this.settlement.onAfterInit();
		this.getSprite("location_banner").setBrush(::World.Assets.getBanner());
	}
	
	function onEnter()
	{
		if (!this.World.Flags.has("FantasyEventOn"))
		{
			this.World.Flags.set("FantasyEventOn", 1);
			this.spawnTowns();
			this.Time.scheduleEvent(this.TimeUnit.Real, 1, function ( _tag )
			{
	        		::World.State.getMenuStack().popAll(true);
				::World.Events.fire("event.fantasy_monster_encounter_1_event");
			}, null);
		}
		this.location.onEnter();
		this.updateRoster();
		this.updateShop();
		this.Math.seedRandom(this.Time.getRealTime());
		return true;
	}

	function spawnTowns()
	{
		local disallowedTerrain;
		local f;
		local tile;
		local camp;
		local tries;

		for (local k = 0; k < 3; k = ++k)
		{
			local playerTile = this.World.State.getPlayer().getTile();
			local minRadius = 15 + k * 5;
			local maxRadius = 30 + k * 5;
			disallowedTerrain = [
				this.Const.World.TerrainType.Impassable,
				this.Const.World.TerrainType.Ocean,
				this.Const.World.TerrainType.Swamp,
				this.Const.World.TerrainType.Mountains,
				this.Const.World.TerrainType.Hills,
				this.Const.World.TerrainType.Badlands,
				this.Const.World.TerrainType.Forest,
				this.Const.World.TerrainType.SnowyForest,
				this.Const.World.TerrainType.LeaveForest,
				this.Const.World.TerrainType.AutumnForest
			];
			f = this.World.FactionManager.getFactionOfType(this.Const.FactionType.Beasts);
			tile = null;
			camp = null;
			tries = 0;

			while (tile == null && tries < 240)
			{
				tries = ++tries;
				if (tries % 10 == 0)
				{
					maxRadius = maxRadius + 1;
				}
				local radius = this.Math.rand(minRadius, maxRadius);
				local targetX = playerTile.SquareCoords.X + this.Math.rand(-radius, radius);
				local targetY = playerTile.SquareCoords.Y + this.Math.rand(-radius, radius);	
				if (this.World.isValidTileSquare(targetX, targetY))
				{
					local targetTile = this.World.getTileSquare(targetX, targetY);
					if (targetTile == null)
					{
						continue;
					}
					if (disallowedTerrain.find(targetTile.Type) != null)
					{
						continue;
					}
					if (targetTile.IsOccupied || targetTile.HasRoad || targetTile.HasRiver)
					{
						continue;
					}
					local settlements = this.World.EntityManager.getSettlements();
					local isTooClose = false;
					foreach( s in settlements )
					{
						if (s.getTile().getDistanceTo(targetTile) <= 3)
						{
							isTooClose = true;
							break;
						}
					}
					if (!isTooClose)
					{
						tile = targetTile;
					}
				}
			}
			if (tile != null)
			{
				camp = this.World.spawnLocation("scripts/entity/world/locations/xxztown_location", tile.Coords);
			}
			if (camp != null)
			{
				camp.setBanner("banner_goblins_07");
				this.World.uncoverFogOfWar(camp.getTile().Pos, 900);
				camp.setDiscovered(true);
				camp.onSpawned();
				f.addSettlement(camp, false);
				this.logInfo("Easy Town Here");
			}
		}
	}

	function onUpdateShopList( _id, _list )
	{
		foreach( loc in this.m.AttachedLocations )
		{
			if (loc.isActive())
			{
				loc.onUpdateShopList(_id, _list);
			}
		}
	}

	function isEnterable()
	{
		if (!this.m.IsActive)
		{
			return false;
		}
		return true;
	}

	function getContracts()
	{
		return [];
	}

	function updateRoster( _force = false )
	{
		local daysPassed = (this.Time.getVirtualTimeF() - this.m.LastRosterUpdate) / this.World.getTime().SecondsPerDay;
		if (!_force && this.m.LastRosterUpdate != 0 && daysPassed < 2)
		{
			return;
		}
		if (this.m.RosterSeed != 0)
		{
			this.Math.seedRandom(this.m.RosterSeed);
		}
		this.m.RosterSeed = this.Math.floor(this.Time.getRealTime() + this.Math.rand());
		this.m.LastRosterUpdate = this.Time.getVirtualTimeF();
		local roster = this.World.getRoster(this.getID());
		local current = roster.getAll();
		local iterations = this.Math.max(1, daysPassed / 2);
		local rosterMin = 30 + this.World.Assets.m.RosterSizeAdditionalMin;
		local rosterMax = 30 + this.World.Assets.m.RosterSizeAdditionalMax;
		if (iterations < 7)
		{
			for( local i = 0; i < iterations; i = ++i )
			{
				for( local maxRecruits = this.Math.rand(this.Math.max(0, rosterMax / 2 - 1), rosterMax - 1); current.len() > maxRecruits;  )
				{
					local n = this.Math.rand(0, current.len() - 1);
					roster.remove(current[n]);
					current.remove(n);
				}
			}
		}
		else
		{
			roster.clear();
			current = [];
		}
		local maxRecruits = this.Math.rand(rosterMin, rosterMax);
		local draftList;
		draftList = clone this.m.DraftList;
		this.World.Assets.getOrigin().onUpdateDraftList(draftList);
		while (maxRecruits > current.len())
		{
			local bro = roster.create("scripts/entity/tactical/player");
			bro.setStartValuesEx(draftList);
			local helm = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Head);
			if (helm != null)
			{
				bro.getItems().unequip(helm);
			}
			if (!bro.getSkills().hasSkill("background.adventurer") && !bro.getSkills().hasSkill("background.female_villager"))
			{
				this.FantasyBody(bro, 0, 0);
				local bg = bro.getBackground();
				local xst = [];
				xst.extend(this.Const.World.LocationNames.VillageWestern);
				xst.extend(this.Const.World.LocationNames.CityWestern);
				foreach( region in this.Const.Strings.TerrainRegionNames )
				{
					if (region != null && region.len() > 0) 
					{
						xst.extend(region); 
					}
				}
				local zst = [];
				zst.extend(this.Const.Strings.MercenaryCompanyNames);
				foreach(n in this.Const.Strings.NobleHouseNames)
				{
					zst.push("House " + n);
				}
				local vars = [
					["nam", bro.getNameOnly()],
					["job", bg.getNameOnly()],
					["hom", xst[this.Math.rand(0, xst.len() - 1)]],
					["nmy", zst[this.Math.rand(0, zst.len() - 1)]]
				];
				local oneG = [
					"%nam% was a {seasoned | ordinary | poor | ambitious |  common |  diligent | callous | chill} %job% from %hom%.",
					"Once famous in %hom%, %nam% now seeks to prove his worth on a much grander stage.",
					"%nam% is a local %job% born and raised right here in Fantasy Town.",
					"Used to finding opportunities in chaos rather than order, %nam% believes this company is the perfect place to thrive.",
					"Unfazed by dirty work that others shun, %nam% thinks a little sacrifice is natural for the sake of efficiency.",
					"Men like %nam%, rumored to have wicked hobbies, are perhaps the most suited for mercenary life.",
					"Known for being quite a fighter, %nam% is a fierce and aggressive individual that most people tend to avoid.",
					"Appearing in good spirits, %nam% idly chats away, maintaining a relaxed demeanor throughout.",
					"Your eyes go to the serious appearance of %nam%, who applied to the mercenary company with an expression full of determination.",
					"While examining the roughnecks who applied to the mercenary company, your gaze suddenly stops on %nam%.",
					"Known as an odd one even among his own kind, %nam% watches you with an unreadable gaze."
				];
				local twoG = [
					" He lost his loved ones to %nmy%. He has joined the company to prepare for his revenge.",
					" He lost his livelihood to %nmy%. He now seeks a fresh start as a mercenary.",
					" He was put on the hit list of %nmy%. The reason is that {he engaged in forbidden poaching. | he sneaked into the bedroom of a noblewoman. | he did not pay taxes for a long time. | he scammed them. | he harmed their family.}",
					" He will do anything as long as he is guaranteed {delicious food to fill his stomach | drink and whores | a warm bed to sleep in | crowns matching the danger}.",
					" Seeking new thrills away from a dull life, %nam% has signed up with the mercenary company.",
					" His past is shrouded in mystery. He simply waits for an employer while silently tending to his gear.",
					" He lost everything when the flames of war swept across the continent. Yet, a firm resolve still shines in his eyes.",
					" Finding pleasure in the act of killing, %nam% joined the company to make use of his deadly talents.",
					" %nam% cares little for morality or justice. The fact that he can legally cut someone down is what drew him to this company.",
					" Dreaming of a fortune, %nam% seems to have a plausible plan for his future.",
					" A man of firm convictions, he took up the life of a sellsword to see his goals through.",
					" Wandering through various towns, he has mastered his own unique ways of survival."
				];
				bg.m.RawDescription = this.buildTextFromTemplate(oneG[this.Math.rand(0, oneG.len() - 1)] + twoG[this.Math.rand(0, twoG.len() - 1)], vars);
				bg.buildDescription(true);
			}
			current.push(bro);
		}
		this.World.Assets.getOrigin().onUpdateHiringRoster(roster);
	}

});

