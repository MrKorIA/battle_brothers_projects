// Under Legends our artifact naming its base in m.xbe_LegendsBase comes as a layer on it
local function layered(_item) {
    if ("Legends" in getroottable() && "xbe_LegendsBase" in _item.m) return ::XBE.artifactOn(_item);
    return _item;
}

// Start equipment by vanilla id: under Legends its layered version, as Legends dresses its own backgrounds
::XBE.armor <- function (_id) {
    if ("Legends" in getroottable() && _id in ::Const.LegendMod.Armors) return ::Const.World.Common.pickArmor([[1, _id]]);
    return layered(::new("scripts/items/armor/" + _id));
}

::XBE.helmet <- function (_id) {
    if ("Legends" in getroottable() && _id in ::Const.LegendMod.Helmets) return ::Const.World.Common.pickHelmet([[1, _id]]);
    return layered(::new("scripts/items/helmets/" + _id));
}

// Named loot of a lair: under Legends its pick builds the layered ones, as its own lairs do
::XBE.namedHelmet <- function (_list) {
    if ("Legends" in getroottable()) return ::Const.World.Common.pickHelmet(::Const.World.Common.convNameToList(_list));
    return ::new("scripts/items/" + _list[::Math.rand(0, _list.len() - 1)]);
}

::XBE.namedArmor <- function (_list) {
    if ("Legends" in getroottable()) return ::Const.World.Common.pickArmor(::Const.World.Common.convNameToList(_list));
    return ::new("scripts/items/" + _list[::Math.rand(0, _list.len() - 1)]);
}

// A crafted named armor; under Legends its priciest named layer, whose name it shows, takes the name and the fatigue:
// only named parts and the base keep them in a save
::XBE.masterwork <- function (_id, _name, _stamina = null, _description = null) {
    local item = ::XBE.armor(_id), named = item;
    if ("Legends" in getroottable())
        foreach (u in item.m.Upgrades) if (u != null && u.isNamed() && (named == item || u.getValue() > named.getValue())) named = u;
    named.m.Name = _name;
    if (_stamina != null) named.m.StaminaModifier = _stamina;
    if (_description != null) ::XBE.describe(named, _description);
    return item;
}

// A description of our own, kept in the item's flags since a save keeps no description
::XBE.describe <- function (_item, _text) {
    _item.getFlags().set("XBE_Description", _text);
    _item.m.Description = _text;
}

// The name a stash shows: a Legends layered armor's tells its named layer, its makeName() inherited, so not seen by `in`
::XBE.itemName <- function (_item) {
    for (local o = _item; o != null; o = o.getdelegate()) if ("makeName" in o) return _item.makeName();
    return _item.getName();
}
