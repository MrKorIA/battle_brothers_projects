local stats = {
	Hitpoints = [-5, -5],
	Bravery = [-5, -5],
	Stamina = [-5, -5],
	MeleeSkill = [-5, -5],
	RangedSkill = [-5, -5],
	MeleeDefense = [-5, -5],
	RangedDefense = [-5, -5],
	Initiative = [-5, -5]
};
local entries = [];

local function add(_type, _data) {
	if (!(_type in ::Const.EntityType))
		return;
	_data.Type <- ::Const.EntityType[_type];
	_data.ID <- "nggh_mod_" + _type;
	if (!("StatMod" in _data))
		_data.StatMod <- ::nggh_deepCopy(stats);
	if (!("Difficulty" in _data))
		_data.Difficulty <- 20;
	entries.push(_data);
}

local function human(_type, _background = "sellsword_background", _requirements = ["NggHCharmWords"], _difficulty = 20) {
	add(_type, {
		Background = _background,
		Requirements = _requirements,
		Difficulty = _difficulty
	});
}

local function beast(_type, _requirements, _perkTree = "WolfTree", _difficulty = 25) {
	add(_type, {
		Script = "player_beast/nggh_mod_player_beast",
		PerkTree = _perkTree,
		Requirements = _requirements,
		Difficulty = _difficulty
	});
}

// Samurai
human("Jiangjun", "nggh_legends/legend_noble_background", ["NggHCharmAppearance"], 55);
human("Zuqing", "nomad_background");
human("Renzhe", "swordmaster_background");
human("Wushi", "swordmaster_background");
human("Langren", "nomad_background");
human("Wushi03", "swordmaster_background");
human("Jianhao", "assassin_southern_background");
human("Renzhe02", "swordmaster_background");
human("Wushi05", "swordmaster_background");
human("Wushi02", "swordmaster_background");
human("Sengbing", "nggh_legends/legend_conscript_background");
human("Wushidajiang", "nggh_legends/legend_noble_background", ["NggHCharmAppearance"], 55);
human("Wushi04", "swordmaster_background");

// Scourge of God
human("Zibaogbl", "barbarian_background");
human("Wang", "nggh_legends/legend_noble_background", ["NggHCharmAppearance"], 55);
human("Caoyuanzhanshi", "barbarian_background");
human("Baihuzhang", "nggh_legends/legend_noble_shield");
human("Guancai", "nggh_legends/legend_noble_shield");
human("Lingmuyouling", "nggh_legends/legend_necromancer_background");
human("Mumin", "barbarian_background");
human("Kehanweishi", "nggh_legends/legend_noble_shield");
human("Lingmujiangshi", "nggh_legends/legend_necromancer_background");
human("Cunmin", "farmhand_background");

// Skaven
beast("WolfRat", ["NggHCharmEnemyDirewolf"]);
beast("RatClanrat", ["NggHCharmEnemyOrk"]);
beast("RatOrgeArmored", ["NggHCharmEnemyUnhold"], "UnholdTree");
beast("RatWarrior", ["NggHCharmEnemyOrk"]);
beast("RatOrge", ["NggHCharmEnemyUnhold"], "UnholdTree");
beast("RatGreyseer", ["NggHCharmEnemyAlp"]);
beast("RatAssassin", ["NggHCharmEnemyOrk"]);
beast("RatBannerMen", ["NggHCharmEnemyOrk"]);
beast("RatQueek", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("RatGod01", ["NggHCharmSpec"], "UnholdTree", 65);
beast("RatGod03", ["NggHCharmSpec"], "UnholdTree", 65);
beast("RatGod02", ["NggHCharmSpec"], "UnholdTree", 65);
beast("RatTretch", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("RatEngineer", ["NggHCharmEnemyOrk"]);
beast("PlayerRatSwarm", ["NggHCharmEnemyDirewolf"]);
beast("RatMonk", ["NggHCharmEnemyOrk"]);
beast("RatWarlord", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("RatPackmaster", ["NggHCharmEnemyDirewolf"]);
beast("HellPit", ["NggHCharmEnemyUnhold", "NggHCharmSpec"], "UnholdTree", 75);
beast("RatSwarm", ["NggHCharmEnemyDirewolf"]);

// Davkul Rising
human("Cultist_Sacrifice", "cultist_background");
human("Cultist_Prophet", "nggh_legends/legend_necromancer_background", ["NggHCharmAppearance"], 55);
human("Cultist_Herald", "cultist_background");
human("Cultist_Defiler", "cultist_background");
human("Cultist_Mancatcher", "cultist_background");
human("Cultist_Preacher", "cultist_background");
human("Cultist_Fanatic", "cultist_background");
human("Cultist_Fanatic_Enlightened", "cultist_background", ["NggHCharmAppearance"], 50);
human("Cultist_Acolyte", "cultist_background");
human("Cultist_High_Priest", "nggh_legends/legend_necromancer_background", ["NggHCharmAppearance"], 55);
human("Cultist_Hunter", "cultist_background");

// Vanilla Plus: only xxmob_amazon and xxmob_archlich have oriental equipment.
human("AlpShadow", "nggh_legends/legend_noble_background", ["NggHCharmWords"], 30);

if (::Hooks.hasMod("mod_fantasybro")) {
	add("XXMobWhiteWolf", {
		Script = "player_beast/nggh_mod_direwolf_player",
		PerkTree = "WhiteWolfTree",
		Requirements = ["NggHCharmEnemyDirewolf", "NggHCharmSpec"],
		Difficulty = 50
	});
	add("XXMobBear", {
		Script = "player_beast/nggh_mod_unhold_player",
		PerkTree = "BearTree",
		Requirements = ["NggHCharmEnemyUnhold", "NggHCharmSpec"],
		Difficulty = 50
	});
}

// Jurchen
human("NomadSpearMaster", "nggh_legends/legend_noble_shield");
human("NomadIronPagoda", "nggh_legends/legend_noble_shield");
human("NomadInfantry", "nggh_legends/legend_conscript_background");
human("NomadHalberdMaster", "nggh_legends/legend_noble_shield");
human("NomadFireBlunderbuss", "nggh_legends/legend_conscript_ranged_background");
human("NomadCenturion", "nggh_legends/legend_noble_background", ["NggHCharmAppearance"], 50);

// Reforged Lite
human("RF_HeraldsBodyguard", "paladin_background", ["NggHCharmAppearance"], 50);
beast("RF_Banshee", ["NggHCharmEnemyAlp", "NggHCharmSpec"], "AlpTree", 55);
beast("RF_DraugrHero", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "UnholdTree", 50);
beast("RF_DraugrThrall", ["NggHCharmEnemyGhoul"]);
beast("RF_DraugrWarrior", ["NggHCharmEnemyGhoul"]);
beast("RF_DraugrShaman", ["NggHCharmEnemyGhoul"]);
beast("RF_Hollenhund", ["NggHCharmEnemyDirewolf", "NggHCharmSpec"], "WhiteWolfTree", 50);
beast("RF_VampireLord", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "UnholdTree", 60);
beast("RF_ZombieOrcBerserker", ["NggHCharmEnemyGhoul"], "OrcBerserker");
beast("RF_ZombieOrcWarlord", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "OrcWarlord", 50);
beast("RF_ZombieOrcYoung", ["NggHCharmEnemyGhoul"], "OrcYoung");
beast("RF_ZombieOrcWarrior", ["NggHCharmEnemyGhoul"], "OrcWarrior");
beast("RF_DraugrHuskarl", ["NggHCharmEnemyGhoul"], "UnholdTree");

// Orc Arena
beast("Boerduo", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Balian", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Busiren", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Fengzi", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Niutouren", ["NggHCharmEnemyUnhold"], "UnholdTree");
beast("Busiren02", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Boerduo2", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Daqiuzhang", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Guerdan", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Niutoukuangzhanshi", ["NggHCharmEnemyUnhold", "NggHCharmSpec"], "UnholdTree", 55);
beast("Xueren", ["NggHCharmEnemyGhoul"]);
beast("Shourenlueduozhe", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Shourenbusiren02", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Qiuzhang", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Tiepi", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Zuie02", ["NggHCharmEnemyLindwurm", "NggHCharmSpec"], "LindwurmTree", 65);
beast("Shourendashi", ["NggHCharmEnemyOrk", "NggHCharmSpec"], "OrcWarlord", 50);
beast("Shourenbusiren03", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Pochengzhe", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Shourenbusiren04", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Shuren", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Zuie", ["NggHCharmEnemyLindwurm", "NggHCharmSpec"], "LindwurmTree", 65);
beast("Shourenbusiren", ["NggHCharmEnemyOrk"], "OrcWarrior");
beast("Xiongshou", ["NggHCharmEnemyUnhold"], "UnholdTree");
beast("Zhanzhengjiqi", ["NggHCharmSpec"], "UnholdTree", 65);

// Red Court
beast("LegendMummyQueen", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "UnholdTree", 65);
beast("LegendMummyPriest", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "UnholdTree", 50);
beast("LegendMummyMedium", ["NggHCharmEnemyGhoul"], "UnholdTree");
beast("LegendMummyLight", ["NggHCharmEnemyGhoul"], "UnholdTree");
beast("LegendMummyHeavy", ["NggHCharmEnemyGhoul", "NggHCharmSpec"], "UnholdTree", 55);

// Horde Invasion
human("HordeGeneral", "nggh_legends/legend_noble_background", ["NggHCharmAppearance"], 60);

::nggh_registerCharmedEntries(entries);
