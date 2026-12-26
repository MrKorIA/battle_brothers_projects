// Sellswords Updated gives each background a free perk of its own, these are ours.
// Berserker, blacksmith, herbalist and master archer are Legends' own under Legends, SSU covers them.
local perks = {
    arbalester = "Bullseye"
    atilliator = "LegendBallistics"
    barkeep = "LegendGrappler"
    bodyguard = "Rotation"
    bounty_hunter = "Dodge"
    carpenter = "LegendSmashingShields"
    cartographer = "LegendKeenEyesight"
    champion = "Duelist"
    cobbler = "LegendFashionable"
    con_artist = "LegendManipulative"
    cook = "LegendSlaughterer"
    dissenter = "Underdog"
    drifter = "FastAdaption"
    druid = "Pathfinder"
    falconer = "LegendSummonFalcon"
    fletcher = "LegendWindReader"
    folk_hero = "LegendBattleheart"
    gardener = "Brawny"
    hangman = "CoupDeGrace"
    lancer = "ReachAdvantage"
    leper = "LegendMindOverBody"
    locksmith = "LegendEscapeArtist"
    myrmidon = "Backstabber"
    outlander = "LegendFeint"
    painter = "Student"
    paladin_commander = "LegendTrueBeliever"
    pirate = "LegendBloodbath"
    roofer = "LegendLeap"
    skirmisher = "LegendTumble"
    surgeon = "LegendRecuperation"
    torturer = "Fearsome"
    town_watchman = "LegendAlert"
}
foreach (name, perk in perks) {
    local def = ::Legends.Perk[perk];
    ::Mod_Sellswords.setupBackground("scripts/skills/backgrounds/hackflows/" + name + "_background",
        [::Const.Perks.PerkDefObjects[def].Script], [{def = def, level = 0, optional = false}]);
}
