this.scenario_fd_debug <- this.inherit("scripts/scenarios/tactical/scenario_template", {
	m = {},
	function generate()
	{
		this.logDebug("ScenarioFDDebug::generate()");
		this.createStash();
		this.initMap();
		this.initEntities();
		this.initStash();
		this.m.Music = this.Const.Music.BanditTracks;
		this.Tactical.Entities.makeEnemiesKnownToAI();
		this.Tactical.getCamera().Level = 1;
	},

	function initMap()
	{
		local testMap = this.MapGen.get("tactical.plains");
		local minX = testMap.getMinX();
		local minY = testMap.getMinY();
		this.Tactical.resizeScene(minX, minY);
		testMap.fill({
			X = 0,
			Y = 0,
			W = minX,
			H = minY
		}, null);
	},

	function initEntities()
	{
		local loadouts = [
			["scripts/items/helmets/kettle_hat", "scripts/items/armor/mail_shirt", "scripts/items/weapons/arming_sword", "scripts/items/shields/wooden_shield"],
			["scripts/items/helmets/nasal_helmet", "scripts/items/armor/padded_leather", "scripts/items/weapons/hand_axe", "scripts/items/shields/wooden_shield"],
			["scripts/items/helmets/full_helm", "scripts/items/armor/coat_of_plates", "scripts/items/weapons/greatsword", null],
			["scripts/items/helmets/kettle_hat", "scripts/items/armor/mail_shirt", "scripts/items/weapons/boar_spear", "scripts/items/shields/wooden_shield"],
			["scripts/items/helmets/nasal_helmet", "scripts/items/armor/padded_leather", "scripts/items/weapons/crossbow", null],
			["scripts/items/helmets/kettle_hat", "scripts/items/armor/mail_shirt", "scripts/items/weapons/winged_mace", "scripts/items/shields/wooden_shield"]
		];

		for (local i = 0; i < 12; i++)
		{
			local gear = loadouts[i % loadouts.len()];
			local sx = 10 + (i % 2);
			local sy = 11 + (i / 2);
			local entity = this.spawnAt("scripts/entity/tactical/player", sx, sy);
			if (entity == null)
				continue;

			entity.setFaction(this.Const.Faction.Player);
			entity.setName(this.getRandomPlayerName());
			entity.setScenarioValues();
			local items = entity.getItems();
			items.equip(this.new(gear[0]));
			items.equip(this.new(gear[1]));
			items.equip(this.new(gear[2]));
			if (gear[3] != null)
				items.equip(this.new(gear[3]));
			if (gear[2] == "scripts/items/weapons/crossbow")
				items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
			items.addToBag(this.new("scripts/items/weapons/dagger"));

			// Проверка кисти from_the_deep_entity на кукле после экипировки
			if (i == 0)
			{
				entity.getSprite("head").setBrush("bust_head_001");
				entity.getSprite("armor").setBrush("dp_body_001");
			}
		}

		for (local i = 0; i < 11; i++)
		{
			local sx = 20 + (i % 2);
			local sy = 11 + (i / 2);
			local entity = this.spawnAt("scripts/entity/tactical/enemies/bandit_raider", sx, sy);
			if (entity == null)
				continue;

			entity.setFaction(this.Const.Faction.Bandits);
			entity.assignRandomEquipment();
		}

		// Проверка кисти from_the_deep_object: боевая особь со спрайтом механопаука
		local spider = this.spawnAt("scripts/entity/tactical/enemies/spider", 21, 17);
		if (spider != null)
		{
			spider.setFaction(this.Const.Faction.Beasts);
			spider.getSprite("body").setBrush("bust_spidermeh_body_01");
		}

		// Проверка кисти from_the_deep_world: мировой спрайт поселения как декаль на краю сцены
		this.spawnWorldMarker();
	},

	function spawnAt( _script, _squareX, _squareY )
	{
		for (local radius = 0; radius <= 4; radius++)
		{
			for (local dx = -radius; dx <= radius; dx++)
			{
				for (local dy = -radius; dy <= radius; dy++)
				{
					local tile = this.Tactical.getTileSquare(_squareX + dx, _squareY + dy);
					if (tile == null || !tile.IsEmpty || tile.IsOccupiedByActor || tile.IsSpecialTerrain)
						continue;

					tile.removeObject();
					return this.Tactical.spawnEntity(_script, tile.SquareCoords.X, tile.SquareCoords.Y - tile.SquareCoords.X / 2);
				}
			}
		}

		return null;
	},

	function spawnWorldMarker()
	{
		for (local dx = 3; dx <= 5; dx++)
		{
			for (local dy = 24; dy <= 27; dy++)
			{
				local tile = this.Tactical.getTileSquare(dx, dy);
				if (tile != null && tile.IsEmpty && !tile.IsOccupiedByActor)
				{
					tile.spawnDetail("fd_world_city_01", this.Const.Tactical.DetailFlag.Corpse, false, false);
					return true;
				}
			}
		}

		return false;
	},

	function initStash()
	{
		this.Stash.clear();
		this.Stash.resize(117);
		this.Stash.setLocked(false);
		this.Stash.add(this.new("scripts/items/weapons/dagger"));
		this.Stash.add(this.new("scripts/items/weapons/hand_axe"));
		this.Stash.add(this.new("scripts/items/weapons/arming_sword"));
		this.Stash.add(this.new("scripts/items/shields/wooden_shield"));
	}
});
