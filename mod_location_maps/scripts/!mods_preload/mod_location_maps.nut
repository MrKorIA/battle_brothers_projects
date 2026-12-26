::LocationMaps <- {
	ID = "mod_location_maps",
	Name = "Location maps",
	Version = "1.1.0",
	NexusURL = "https://www.nexusmods.com/battlebrothers/mods/1335",
	// Rarity-поле записи магазина: больше = реже (шанс ~ (100-R)% при RarityMult 1.0)
	LegendaryShopRarity = 92,
	CampShopRarity = 85,
	SamuraiShopRarity = 55,
	CampMinResources = 220
}

::LocationMaps.Translations <- {
	EN = {
		Camp = {
			Name = "Map of a Large Camp",
			Description = "A map with a tracker's notes. It marks an enemy lair — large, heavily fortified, and apparently rich with loot.\nRight-click to study it."
		},
		Legendary = {
			Name = "Map of a Legendary Location",
			Description = "A faded map with notes about a distant, legendary place. The cartographer is unknown, but the route is marked with great care — as if someone had searched for the place and found it themselves.\nRight-click to study it."
		},
		CampChoose = {
			Title = "Map of a Large Camp",
			Text = "[img]gfx/ui/events/event_58.png[/img]Studying the tracker's notes, you can follow the trail of a specific enemy faction. Whose lair should you seek out?",
			Cancel = "Close the map."
		},
		CampFactions = {
			Goblins = "Goblins",
			Orcs = "Orcs",
			Bandits = "Bandits",
			Undead = "Ancient Dead",
			Zombies = "Necromancers",
			Barbarians = "Barbarians",
			OrientalBandits = "Nomads",
			Cultists = "Cultists",
			Rat = "Skaven",
			Jurchen = "Jurchen",
			Mgl = "Iron Horde",
			Wushi = "Samurai",
			RF_Draugr = "Draugr"
		},
		FakeEvent = {
			Title = "Old Map",
			Text = "[img]gfx/ui/events/event_58.png[/img]You unfold the map and study it carefully. The markings are vague, the names mean nothing, and the marked trail ends in the middle of the wilderness. It would seem the map is a fake, crudely drawn to make an easy profit off gullible mercenaries. Having cost no small amount of crowns, it is now not worth even the scrap of cloth it is drawn on.",
			Option = "Swindlers! Then again, who am I to judge..."
		}
	},
	RU = {
		Camp = {
			Name = "Карта большого лагеря",
			Description = "Карта с примечаниями следопыта. На ней отмечено логово врага — большое, сильно укреплённое и, судя по всему, богатое добычей.\nЩёлкните правой кнопкой мыши, чтобы изучить её."
		},
		Legendary = {
			Name = "Карта легендарной локации",
			Description = "Выцветшая карта с пометками о далёком, легендарном месте. Картограф неизвестен, а путь обозначен тщательно — словно кто-то искал его сам и нашёл.\nЩёлкните правой кнопкой мыши, чтобы изучить её."
		},
		CampChoose = {
			Title = "Карта большого лагеря",
			Text = "[img]gfx/ui/events/event_58.png[/img]Изучая примечания следопыта, вы можете выбрать, чей след искать на карте. Логово какой фракции врагов разыскать?",
			Cancel = "Свернуть карту."
		},
		CampFactions = {
			Goblins = "Гоблины",
			Orcs = "Орки",
			Bandits = "Разбойники",
			Undead = "Древняя нежить",
			Zombies = "Некроманты",
			Barbarians = "Варвары",
			OrientalBandits = "Кочевники",
			Cultists = "Культисты",
			Rat = "Скавены",
			Jurchen = "Чжурчжэни",
			Mgl = "Железная Орда",
			Wushi = "Самураи",
			RF_Draugr = "Драугры"
		},
		FakeEvent = {
			Title = "Старая карта",
			Text = "[img]gfx/ui/events/event_58.png[/img]Вы разворачиваете карту и внимательно изучаете её. Пометки расплывчаты, названия ничего не говорят, а обозначенный путь обрывается посреди диких земель. Судя по всему, эта карта — подделка, нарисованная неумелой рукой для лёгкого заработка на доверчивых наёмниках. Стоившая немало крон, она теперь не стоит и лоскута, которым и является.",
			Option = "Мошенники! Хотя кто я такой, чтобы судить..."
		}
	}
};

::LocationMaps.HooksMod <- ::Hooks.register(::LocationMaps.ID, ::LocationMaps.Version, ::LocationMaps.Name);
::LocationMaps.HooksMod.require(["mod_modern_hooks"]);

// Неразведанные легендарные локации (Type.Unique). Локации из модов
// (RedCourt, kriegsgeist и пр.) попадают сюда автоматически по флагу Unique.
::LocationMaps.getLegendaryCandidates <- function()
{
	local ret = [];

	if (!("EntityManager" in ::World))
		return ret;

	foreach (location in ::World.EntityManager.getLocations())
	{
		if (location.isDiscovered() || location.getVisibilityMult() <= 0.0)
			continue;

		if (!location.isLocationType(::Const.World.LocationType.Unique))
			continue;

		ret.push(location);
	}

	return ret;
}

// Неразведанные большие вражеские лагеря: Lair, не Unique, ресурсы >= порога.
::LocationMaps.getCampCandidates <- function()
{
	local ret = [];

	if (!("EntityManager" in ::World))
		return ret;

	foreach (location in ::World.EntityManager.getLocations())
	{
		if (location.isDiscovered() || location.getVisibilityMult() <= 0.0)
			continue;

		if (!location.isLocationType(::Const.World.LocationType.Lair))
			continue;

		if (location.isLocationType(::Const.World.LocationType.Unique))
			continue;

		if (location.getResources() < ::LocationMaps.CampMinResources)
			continue;

		ret.push(location);
	}

	return ret;
}

::LocationMaps.CampChoiceOptions <- [];
::LocationMaps.CampChoiceMapItem <- null;

::LocationMaps.getCampFactionTypes <- function()
{
	local ret = [
		{ Key = "Goblins", Type = ::Const.FactionType.Goblins },
		{ Key = "Orcs", Type = ::Const.FactionType.Orcs },
		{ Key = "Bandits", Type = ::Const.FactionType.Bandits },
		{ Key = "Undead", Type = ::Const.FactionType.Undead },
		{ Key = "Zombies", Type = ::Const.FactionType.Zombies }
	];

	if (::Const.DLC.Wildmen)
		ret.push({ Key = "Barbarians", Type = ::Const.FactionType.Barbarians });
	if (::Const.DLC.Desert)
		ret.push({ Key = "OrientalBandits", Type = ::Const.FactionType.OrientalBandits });
	if (::mods_getRegisteredMod("mod_cultists") != null)
		ret.push({ Key = "Cultists", Type = ::Const.FactionType.Cultists });
	if (::mods_getRegisteredMod("mod_warhammer") != null)
		ret.push({ Key = "Rat", Type = ::Const.FactionType.Rat });
	if (::mods_getRegisteredMod("mod_jin") != null)
		ret.push({ Key = "Jurchen", Type = ::Const.FactionType.Jurchen });
	if (::mods_getRegisteredMod("mod_mgl") != null)
		ret.push({ Key = "Mgl", Type = ::Const.FactionType.Mgl });
	if (::mods_getRegisteredMod("mod_wushi") != null)
		ret.push({ Key = "Wushi", Type = ::Const.FactionType.Wushi });
	if (::mods_getRegisteredMod("mod_reforged_lite") != null || ::mods_getRegisteredMod("mod_reforged") != null)
		ret.push({ Key = "RF_Draugr", Type = ::Const.FactionType.RF_Draugr });

	return ret;
}

// Доступные для открытия фракции с непустым списком больших лагерей на карте.
::LocationMaps.getCampFactionChoices <- function()
{
	local ret = [];
	local candidates = ::LocationMaps.getCampCandidates();

	if (candidates.len() == 0)
		return ret;

	foreach (def in ::LocationMaps.getCampFactionTypes())
	{
		local factionCamps = [];

		foreach (location in candidates)
		{
			local faction = ::World.FactionManager.getFaction(location.getFaction());
			if (faction != null && faction.getType() == def.Type)
				factionCamps.push(location);
		}

		if (factionCamps.len() > 0)
		{
			ret.push({
				Key = def.Key,
				Type = def.Type,
				Label = ::LocationMaps.Text.CampFactions[def.Key],
				Candidates = factionCamps
			});
		}
	}

	return ret;
}

::LocationMaps.rollLocation <- function( _candidates )
{
	if (_candidates.len() == 0)
		return null;

	return _candidates[::Math.rand(0, _candidates.len() - 1)];
}

// Открывает локацию: пометка разведанной + снятие тумана вокруг + прыжок камеры.
::LocationMaps.revealLocation <- function( _location )
{
	_location.setDiscovered(true);
	::World.uncoverFogOfWar(_location.getPos(), 250.0);
	::Settings.getTempGameplaySettings().CameraLocked = false;
	::World.State.getMenuStack().popAll(true);
	::World.getCamera().Zoom = 1.0;
	::World.getCamera().setPos(_location.getPos());
}

::LocationMaps.HooksMod.queue(">mod_modern_hooks", ">mod_msu", function() {
	if (::Hooks.hasMod("mod_msu"))
	{
		local msuMod = ::MSU.Class.Mod(::LocationMaps.ID, ::LocationMaps.Version, ::LocationMaps.Name);
		msuMod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.NexusMods, ::LocationMaps.NexusURL);
	}
	local isRussianLanguage = false;
	if ("Const" in ::getroottable() && "Credits" in ::Const)
	{
		local creditsText = ::Const.Credits;
		if (typeof creditsText == "string" && creditsText.len() >= 2 && creditsText.slice(0, 2) == "Б")
			isRussianLanguage = true;
	}
	::LocationMaps.Text <- ::LocationMaps.Translations[isRussianLanguage ? "RU" : "EN"];

	::LocationMaps.HooksMod.hook("scripts/entity/world/settlements/buildings/building", function(q) {
		q.onUpdateShopList = @(__original) { function onUpdateShopList( _list = [] )
		{
			local list = __original(_list);
			local settlement = this.m.Settlement;

			if (settlement == null || settlement.isNull())
				return list;

			if (this.m.ID != "building.marketplace")
				return list;

			// Замки, большие поселения и южные города; в деревнях карт нет.
			if (!(settlement.isMilitary() || settlement.getSize() >= 3 || settlement.isSouthern()))
				return list;

			list.push({ R = ::LocationMaps.CampShopRarity, P = 1.0, S = "misc/location_map_camp_item" });

			// Легендарные локации за игру не появляются: как только все разведаны,
			// легендарные карты перестают попадать в магазины мира.
			if (::LocationMaps.getLegendaryCandidates().len() > 0)
				list.push({ R = ::LocationMaps.LegendaryShopRarity, P = 1.0, S = "misc/location_map_legendary_item" });

			return list;
		}}.onUpdateShopList;
	});
});
