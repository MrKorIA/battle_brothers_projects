// Legends' events, camp and skills tell a druid by its id: ours takes it
::mods_hookExactClass("skills/backgrounds/hackflows/druid_background", function (o) {
    local create = o.create;
    o.create = function () {
        create();
        this.m.ID = "background.legend_druid";
    }
});
// Starting Perks by Background doesn't work with Legends yet: this is for when it does
if ("BgPerks" in getroottable()) ::BgPerks.chances.legend_druid <- ::BgPerks.chances.hackflows_druid;

// See ::XBE.legendsModifiers()
local function addModifiers(_properties, _mods, _sign) {
    foreach (key, value in _mods) {
        if (key != "Terrain") _properties.Modifiers[key] += _sign * value;
        else foreach (terrain, v in value) _properties.Modifiers.Terrain[terrain] += _sign * v;
    }
}
::mods_hookExactClass("skills/backgrounds/character_background", function (o) {
    local onUpdate = o.onUpdate;
    o.onUpdate = function (_properties) {
        onUpdate(_properties);
        if (!("XBE_Modifiers" in this.m)) return;
        // Ours replace what Legends adds for an id we borrow, leaving others' additions be
        local def = ::Legends.Backgrounds.findById(this.getID());
        if (def != null) addModifiers(_properties, ::Legends.BackgroundModifiers[def.Const], -1);
        addModifiers(_properties, this.m.XBE_Modifiers, 1);
    }
});

// The stash slots XBE events gave, see ::XBE.addStash()
if ("Stash" in ::Legends) {
    local getSize = ::Legends.Stash.getSize;
    ::Legends.Stash.getSize = @() getSize() + ::World.Flags.getAsInt("XBE_Stash");
}

// Legends has its own of these: ours leave its hiring and its events take its ones for ours.
// Lists are cleaned in place: the draft hooks captured them.
local own = ["berserker", "blacksmith", "herbalist", "master_archer"];
foreach (name in own) ::XBE.BackgroundIds[name].push("background.legend_" + name);
// Legends' surgeon comes only from the Holy War: ours is still hired, his takes our events
::XBE.BackgroundIds.surgeon.push("background.legend_surgeon");

local hidden = own.map(@(n) "hackflows/" + n + "_background");
local function drop(_list) {
    for (local i = _list.len() - 1; i >= 0; i--) if (hidden.find(_list[i]) != null) _list.remove(i);
}
foreach (data in [::XBE.Data.SettlementDrafts, ::XBE.Data.AttachedLocationDrafts, ::XBE.Data.BuildingDrafts])
    foreach (list in data) drop(list);
foreach (name in ["CharacterBackgrounds", "CharacterVillageBackgrounds", "RandomFourGroupABackgrounds",
                  "RandomFourGroupBBackgrounds", "hackflows_CharacterBackgrounds", "AllCharacterBackgrounds"])
    drop(::Const[name]);

// With GenderEquality on Legends' bowyer may be a female Fletcher: she takes our fletcher's events, and ours isn't hired.
// Decided by the bro, not the setting, so a Fletcher hired before it is turned off stays one.
::XBE.BackgroundTests.fletcher <- @(_bg) _bg.getID() == "background.bowyer" && _bg.isBackgroundType(::Const.BackgroundType.Female);
// No female bros: Legends 19's GenderEquality off, Legends 20's FemaleGenderPercent at 0
local function femaleBros() {
    local settings = ::Legends.Mod.ModSettings;
    if (settings.hasSetting("GenderEquality")) return settings.getSetting("GenderEquality").getValue() != "Disabled";
    return settings.getSetting("FemaleGenderPercent").getValue() > 0;
}
::mods_hookExactClass("entity/tactical/player", function (o) {
    local setStartValuesEx = o.setStartValuesEx;
    o.setStartValuesEx = function (_backgrounds, _addTraits = true, _gender = -1, _addEquipment = true) {
        if (femaleBros()) {
            local list = _backgrounds.filter(@(_, bg) bg != "hackflows/fletcher_background");
            if (list.len() > 0) _backgrounds = list;
        }
        return setStartValuesEx(_backgrounds, _addTraits, _gender, _addEquipment);
    }
});

// One of our artifacts as a Legends layer: it holds the artifact, shows it and passes it the events
::XBE.artifactLayer <- function (_base, _artifactBase, _layer) {
    _layer.m.Inner <- null;
    // _under: the base it comes on, which the artifact's armor and weight already count
    _layer.setArtifact <- function (_inner, _under) {
        this.m.ConditionMax = this.m.Condition = _inner.m.ConditionMax - _under.m.ConditionMax;
        this.m.StaminaModifier = _inner.m.StaminaModifier - _under.m.StaminaModifier;
        this.hold(_inner);
        return this;
    }
    _layer.hold <- function (_inner) {
        this.m.Inner = _inner;
        foreach (key in ["ID", "Name", "Description", "Value", "ImpactSound", "InventorySound", "Icon"]) this.m[key] = _inner.m[key];
        this.m.ArmorDescription = _inner.m.Description;
        this.m.IconLarge = _inner.m.IconLarge != "" ? _inner.m.IconLarge : _inner.m.Icon;
        this.m.OverlayIcon = this.m.Icon;
        this.m.OverlayIconLarge = this.m.IconLarge;
        this.m.ItemType = this.m.ItemType | _inner.m.ItemType & (::Const.Items.ItemType.Named | ::Const.Items.ItemType.Legendary);
        this.copyLook(_inner);
        // the layer has the armor and weight, the artifact adds none when passed the events
        _inner.m.Condition = _inner.m.ConditionMax = 0.0;
        _inner.m.StaminaModifier = 0;
    }
    _layer.artifact <- function () {
        this.m.Inner.setContainer(this.getContainer());
        return this.m.Inner;
    }
    foreach (name in ["onUpdateProperties", "onBeforeDamageReceived", "onDamageDealt", "onTurnStart", "onMovementFinished",
                      "onCombatStarted", "onCombatFinished", "onActorDied", "onTotalArmorChanged"]) {
        _layer[name] <- (@(_name) function (...) {
            local args = [this];
            foreach (arg in vargv) args.push(arg);
            this[_base][_name].acall(args);
            args[0] = this.artifact();
            args[0][_name].acall(args);
        })(name);
    }
    // the artifact's own lines, those its plain class doesn't show
    _layer.artifactTooltip <- function (_result) {
        local inner = this.artifact(), plain = {};
        foreach (line in inner[_artifactBase].getTooltip.call(inner)) if ("text" in line) plain[line.text] <- true;
        foreach (line in inner.getTooltip()) if ("text" in line && !(line.text in plain)) _result.push(line);
    }
    _layer.getTooltip <- function () {
        local result = this[_base].getTooltip();
        this.artifactTooltip(result);
        return result;
    }
    _layer.onArmorTooltip <- function (_result) {
        this[_base].onArmorTooltip(_result);
        this.artifactTooltip(_result);
    }
    _layer.onSerialize <- function (_out) {
        this[_base].onSerialize(_out);
        _out.writeI32(this.m.Inner.ClassNameHash);
        this.m.Inner.onSerialize(_out);
        _out.writeF32(this.m.ConditionMax);
        _out.writeI16(this.m.StaminaModifier);
    }
    _layer.onDeserialize <- function (_in) {
        this[_base].onDeserialize(_in);
        local inner = ::new(::IO.scriptFilenameByHash(_in.readI32()));
        inner.onDeserialize(_in);
        this.m.ConditionMax = _in.readF32();
        this.m.StaminaModifier = _in.readI16();
        this.hold(inner);
    }
    return _layer;
}

// One of our artifacts as Legends' armor or helmet: the plain base it names with the artifact on it as a layer
::XBE.artifactOn <- function (_item) {
    local helmet = _item.getSlotType() == ::Const.ItemSlot.Head;
    local under = ::new("scripts/items/" + (helmet ? "legend_helmets/" : "legend_armor/") + _item.m.xbe_LegendsBase);
    under.setUpgrade(::new("scripts/hackflows/legends/artifact_" + (helmet ? "helmet" : "armor") + "_layer").setArtifact(_item, under));
    return under;
}

// Legends passes its layers an armor's events but the end of a move, which the paladin's chestplate needs
::mods_hookExactClass("items/legend_armor/legend_armor", function (o) {
    if (o.rawin("onMovementFinished")) return;
    o.onMovementFinished <- function () { this.doOnFunction("onMovementFinished"); }
});
