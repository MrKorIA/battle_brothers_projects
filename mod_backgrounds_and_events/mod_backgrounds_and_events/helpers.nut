// Legends grows the roster by reputation tiers up to the origin's max and sizes the stash by its modifier
::XBE.setRosterSize <- function (_origin, _size, _combat = null) {
    if ("Legends" in getroottable()) {
        _origin.m.RosterTierMax = ::Const.Roster.getTierForSize(_size);
        if (_combat != null) _origin.m.RosterTierMaxCombat = ::Const.Roster.getTierForInCombatSize(_combat);
    } else {
        ::World.Assets.m.BrothersMax = _size;
        if (_combat != null) ::World.Assets.m.BrothersMaxInCombat = _combat;
    }
    if (_combat != null) ::World.Assets.m.BrothersScaleMax = _combat;
}

// Legends computes the stash after onSpawnAssets, so call it from there
::XBE.shrinkStash <- function (_origin, _n) {
    // Set, not subtracted: the game keeps one origin object for every campaign of the session
    if ("Legends" in getroottable()) _origin.m.StashModifier = -_n;
    else ::World.Assets.getStash().resize(::World.Assets.getStash().getCapacity() - _n);
}

// Stash slots an event gives: Legends recounts the stash from its parts, so there they are a part, kept in a flag
::XBE.addStash <- function (_n) {
    if ("Legends" in getroottable() && "Stash" in ::Legends) {
        ::World.Flags.increment("XBE_Stash", _n);
        ::Legends.Stash.resize();
    } else {
        ::World.Assets.getStash().resize(::World.Assets.getStash().getCapacity() + _n);
    }
}

// Background ids XBE events take for a role, other mods' alike backgrounds added
::XBE.BackgroundIds <- {
    berserker = ["background.hackflows_berserker"]
    blacksmith = ["background.hackflows_blacksmith"]
    fletcher = ["background.hackflows_fletcher"]
    herbalist = ["background.hackflows_herbalist"]
    master_archer = ["background.hackflows_master_archer"]
    surgeon = ["background.hackflows_surgeon"]
};
// Tests of a background a role takes beyond its ids, by role
::XBE.BackgroundTests <- {};
::XBE.isBackground <- function (_bro, _key) {
    local bg = _bro.getBackground();
    return ::XBE.BackgroundIds[_key].find(bg.getID()) != null
        || _key in ::XBE.BackgroundTests && ::XBE.BackgroundTests[_key](bg);
}

// A background's Legends camp modifiers as Legends 19's levels of ::Const.LegendMod.ResourceModifiers.
// Legends 20 dropped m.Modifiers: they go to m.XBE_Modifiers, which onUpdate adds as Legends adds its own.
// Terrain names the Legends background, as "legend_druid", whose world map speed bonuses to copy.
::XBE.legendsModifiers <- function (_bg, _levels) {
    local rm = ::Const.LegendMod.ResourceModifiers;
    if (!("BackgroundModifiers" in ::Legends)) {
        foreach (key, level in _levels) {
            if (key == "Terrain") _bg.m.Modifiers.Terrain = ::new("scripts/skills/backgrounds/" + level + "_background").m.Modifiers.Terrain;
            else if (key in _bg.m.Modifiers) _bg.m.Modifiers[key] = rm[key == "Gathering" ? "Gather" : key][level];
        }
        return;
    }
    // Legends 20 renamed Barter to Haggle and folded Hunting into Gathering, at most level 2, as its own backgrounds
    local levels = clone _levels;
    if ("Barter" in levels) levels.Haggle <- delete levels.Barter;
    if ("Hunting" in levels) {
        local level = delete levels.Hunting;
        levels.Gathering <- ::Math.max("Gathering" in levels ? levels.Gathering : 0, ::Math.min(level, 2));
    }
    local add = {};
    foreach (key, level in levels) {
        local source = key == "Gathering" ? "Gather" : key;
        if (source in rm && key in ::Const.CharacterProperties.Modifiers) add[key] <- rm[source][level];
    }
    if ("Terrain" in levels)
        add.Terrain <- ::Legends.BackgroundModifiers[::Legends.Backgrounds.findById("background." + levels.Terrain).Const].Terrain;
    _bg.m.XBE_Modifiers <- add;
}

// Legends perk trees by name, skipping those this Legends version doesn't have
::XBE.perkTrees <- function (_trees) {
    local out = {};
    foreach (category, names in _trees) {
        out[category] <- [];
        foreach (name in names) if (name in ::Const.Perks) out[category].push(::Const.Perks[name]);
    }
    return out;
}
