::LocationMaps <- {
	ID = "mod_location_maps",
	Name = "Location maps",
	Version = "1.0.0",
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

::LocationMaps.HooksMod.queue(">mod_modern_hooks", function() {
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
