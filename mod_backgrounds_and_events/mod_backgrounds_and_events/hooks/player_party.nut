// The town watchman's scouting: a saved flag, on top of the game's own vision multipliers
::mods_hookExactClass("entity/world/player_party", function (cls) {
    local getVisionRadius = cls.getVisionRadius;
    cls.getVisionRadius = function () {
        local radius = getVisionRadius();
        return ::World.Flags.get("XBE_WatchmanScouting") ? radius * 1.1 : radius;
    }
});
