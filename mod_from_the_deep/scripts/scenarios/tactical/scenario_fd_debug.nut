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

	// Сюда по мере реализации добавляются комплекты с бронёй/шлемами/щитами/оружием мода (фазы 03–07 и далее).
	function getDwarfLoadouts()
	{
		return [
			{ Armor = "scripts/items/armor/fd_apron_tunic", Helmet = "scripts/items/helmets/fd_engineer_helmet", Weapon = "scripts/items/weapons/fd_dagger", Offhand = "scripts/items/shields/fd_round_shield", Bag = ["scripts/items/weapons/fd_hammer"] },
			{ Armor = "scripts/items/armor/fd_tunic", Helmet = "scripts/items/helmets/fd_hood", Weapon = "scripts/items/weapons/fd_sword", Offhand = "scripts/items/shields/fd_round_shield_2" },
			{ Armor = "scripts/items/armor/fd_padded_surcoat", Helmet = "scripts/items/helmets/fd_helmet", Weapon = "scripts/items/weapons/fd_greatsword" },
			{ Armor = "scripts/items/armor/fd_leather_vest", Helmet = "scripts/items/helmets/fd_rune_smith_helmet", Weapon = "scripts/items/weapons/fd_spear", Offhand = "scripts/items/shields/fd_metal_shield" },
			{ Armor = "scripts/items/armor/fd_leather_armor", Helmet = "scripts/items/helmets/fd_adorned_rune_smith_helmet", Weapon = "scripts/items/weapons/fd_hand_axe", Offhand = "scripts/items/shields/fd_metal_shield_2", Bag = ["scripts/items/weapons/fd_dagger"] },
			{ Armor = "scripts/items/armor/fd_leather_armor_2", Helmet = "scripts/items/helmets/fd_masked_rune_smith_helmet", Weapon = "scripts/items/weapons/fd_military_pick" },
			{ Armor = "scripts/items/armor/fd_mail_shirt", Helmet = "scripts/items/helmets/fd_leather_helmet", Weapon = "scripts/items/weapons/fd_hammer", Offhand = "scripts/items/shields/fd_round_shield" },
			{ Armor = "scripts/items/armor/fd_mail_armor", Helmet = "scripts/items/helmets/fd_leather_helmet_2", Weapon = "scripts/items/weapons/fd_flail", Offhand = "scripts/items/shields/fd_metal_shield", Bag = ["scripts/items/weapons/fd_dagger"] },
			{ Armor = "scripts/items/armor/fd_engineer_apron", Helmet = "scripts/items/helmets/fd_cheek_guard_helmet", Weapon = "scripts/items/weapons/fd_billhook" },
			{ Armor = "scripts/items/armor/fd_engineer_mail", Helmet = "scripts/items/helmets/fd_cheek_guard_nasal_helmet", Weapon = "scripts/items/weapons/fd_greataxe" },
			{ Armor = "scripts/items/armor/fd_plate_armor", Helmet = "scripts/items/helmets/fd_full_helm", Weapon = "scripts/items/weapons/fd_longaxe" },
			{ Armor = "scripts/items/armor/fd_coat_of_plates", Helmet = "scripts/items/helmets/fd_crested_full_helm", Weapon = "scripts/items/weapons/fd_polehammer" }
		];
	},

	// Временные ванильные шаблоны для внешности цвергов у противника; по мере фаз 10–26 заменяются/дополняются типами мода.
	function getEnemyScripts()
	{
		return [
			"scripts/entity/tactical/enemies/bandit_thug",
			"scripts/entity/tactical/enemies/bandit_raider",
			"scripts/entity/tactical/enemies/bandit_marauder",
			"scripts/entity/tactical/enemies/bandit_marksman"
		];
	},

	function applyGear(_actor, _gear)
	{
		local items = _actor.getItems();
		if (_gear.Armor != null)
		{
			local oldArmor = items.getItemAtSlot(this.Const.ItemSlot.Body);
			if (oldArmor != null)
				items.unequip(oldArmor);
			items.equip(this.new(_gear.Armor));
		}
		if (_gear.Helmet != null)
		{
			local oldHelmet = items.getItemAtSlot(this.Const.ItemSlot.Head);
			if (oldHelmet != null)
				items.unequip(oldHelmet);
			items.equip(this.new(_gear.Helmet));
		}
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Offhand));
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.equip(this.new(_gear.Weapon));
		if ("Offhand" in _gear && _gear.Offhand != null)
			items.equip(this.new(_gear.Offhand));
		if ("Ammo" in _gear && _gear.Ammo != null)
			items.equip(this.new(_gear.Ammo));
		if ("Bag" in _gear)
			foreach (bagItem in _gear.Bag)
				items.addToBag(this.new(bagItem));
	},

	function initEntities()
	{
		local loadouts = this.getDwarfLoadouts();
		local pools = ["Common", "Elite", "All"];

		for (local i = 0; i < 12; i++)
		{
			local sx = 10 + (i % 2);
			local sy = 11 + (i / 2);
			local entity = this.spawnAt("scripts/entity/tactical/player", sx, sy);
			if (entity == null)
				continue;

			entity.setFaction(this.Const.Faction.Player);
			entity.setScenarioValues();
			::FromTheDeep.Zwerg.applyZwergAppearance(entity, pools[i % pools.len()], { BeardChance = (i % 4 == 3 ? 0 : 100) });
			::FromTheDeep.Zwerg.removeForbiddenTraits(entity);
			entity.setName(i % 6 == 0 ? ::FromTheDeep.Zwerg.getNobleName() : ::FromTheDeep.Zwerg.getCommonName());
			this.applyGear(entity, loadouts[i % loadouts.len()]);
			this.World.getPlayerRoster().add(entity);

			if (i == 0)
				::FromTheDeep.Zwerg.addZwergTrait(entity, "trait.fd_hate_mechanisms");
			else if (i == 1)
				::FromTheDeep.Zwerg.addZwergTrait(entity, "trait.fd_fear_mechanisms");
			else if (i == 2)
				::FromTheDeep.Zwerg.addZwergTrait(entity, "trait.swift", ["trait.athletic", "trait.quick"]);

			entity.getSkills().update();
		}

		local enemyScripts = this.getEnemyScripts();
		for (local i = 0; i < 12; i++)
		{
			local sx = 20 + (i % 2);
			local sy = 11 + (i / 2);
			local entity = this.spawnAt(enemyScripts[i % enemyScripts.len()], sx, sy);
			if (entity == null)
				continue;

			entity.setFaction(this.Const.Faction.Bandits);
			entity.assignRandomEquipment();

			local armorItems = ::FromTheDeep.Config.Armor.Items;
			local helmetItems = ::FromTheDeep.Config.Helmets.Items;
			local shieldItems = ::FromTheDeep.Config.Shields.Items;
			local weaponItems = ::FromTheDeep.Config.Weapons.Items;
			local items = entity.getItems();
			local oldArmor = items.getItemAtSlot(this.Const.ItemSlot.Body);
			if (oldArmor != null)
				items.unequip(oldArmor);
			items.equip(this.new(armorItems[(i + 12) % armorItems.len()].Script));

			local oldHelmet = items.getItemAtSlot(this.Const.ItemSlot.Head);
			if (oldHelmet != null)
				items.unequip(oldHelmet);
			items.equip(this.new(helmetItems[(i + 12) % helmetItems.len()].Script));

			items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Offhand));
			items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
			items.equip(this.new(weaponItems[(i + 12) % weaponItems.len()].Script));

			if (i < shieldItems.len() && !items.hasBlockedSlot(this.Const.ItemSlot.Offhand))
			{
				local oldOffhand = items.getItemAtSlot(this.Const.ItemSlot.Offhand);
				if (oldOffhand != null)
					items.unequip(oldOffhand);
				items.equip(this.new(shieldItems[i].Script));
			}

			::FromTheDeep.Zwerg.applyZwergAppearance(entity, pools[i % pools.len()], { BeardChance = (i % 4 == 3 ? 0 : 100) });
			::FromTheDeep.Zwerg.removeForbiddenTraits(entity);
			entity.setName(i % 6 == 0 ? ::FromTheDeep.Zwerg.getNobleName() : ::FromTheDeep.Zwerg.getCommonName());

			if (i == 0)
				::FromTheDeep.Zwerg.addZwergTrait(entity, "trait.fd_hate_mechanisms");
			else if (i == 1)
				::FromTheDeep.Zwerg.addZwergTrait(entity, "trait.fd_fear_mechanisms");

			entity.getSkills().update();
		}

		// Декоративная метка на краю сцены — проверка мировой кисти from_the_deep_world.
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

		// Все 30 вариантов dp_body_001–030, 29 вариантов dp_helmet_001–029, 9 вариантов dp_shield_001–009 фаз 03–04 и 15 вариантов оружия фазы 05.
		foreach (entry in ::FromTheDeep.Config.Armor.Items)
		{
			foreach (variant in entry.Variants)
			{
				local armor = this.new(entry.Script);
				armor.setVariant(variant);
				this.Stash.add(armor);
			}
		}
		foreach (entry in ::FromTheDeep.Config.Helmets.Items)
		{
			foreach (variant in entry.Variants)
			{
				local helmet = this.new(entry.Script);
				helmet.setVariant(variant);
				this.Stash.add(helmet);
			}
		}
		foreach (entry in ::FromTheDeep.Config.Shields.Items)
		{
			foreach (variant in entry.Variants)
			{
				local shield = this.new(entry.Script);
				shield.setVariant(variant);
				this.Stash.add(shield);
			}
		}
		foreach (entry in ::FromTheDeep.Config.Weapons.Items)
		{
			foreach (variant in entry.Variants)
			{
				local weapon = this.new(entry.Script);
				weapon.setVariant(variant);
				this.Stash.add(weapon);
			}
		}
	}
});
