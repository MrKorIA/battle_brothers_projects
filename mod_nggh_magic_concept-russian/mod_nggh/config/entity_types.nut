::Nggh_MagicConcept.EntityFaction <- {};

::Nggh_MagicConcept.addEntityType <- function (_id, _name, _namePlural, _icon, _faction = ::Const.FactionType.Generic) {
	if (_id in ::Const.EntityType)
		return;
	local max = 0;
	foreach (key, value in ::Const.EntityType) {
		if (typeof value == "integer" && value > max)
			max = value;
	}
	::Const.EntityType[_id] <- max + 1;
	::Const.Strings.EntityName.push(_name);
	::Const.Strings.EntityNamePlural.push(_namePlural);
	::Const.EntityIcon.push(_icon);
	this.EntityFaction[::Const.EntityType[_id]] <- _faction;
};

local getDefaultFaction = ::Const.EntityType.getDefaultFaction;
::Const.EntityType.getDefaultFaction = function (_id) {
	if (_id in ::Nggh_MagicConcept.EntityFaction)
		return ::Nggh_MagicConcept.EntityFaction[_id];
	return getDefaultFaction(_id);
};

::Nggh_MagicConcept.addEntityType("LegendPeasantWitchHunter", "Охотник на ведьм", "Охотники на ведьм", "witchhunter_orientation");
::Nggh_MagicConcept.addEntityType("LegendPeasantMonk", "Монах", "Монахи", "monk_orientation");
::Nggh_MagicConcept.addEntityType("LegendOrcElite", "Орк-элитник", "Орки-элитники", "orc_elite_orientation", ::Const.FactionType.Orcs);
::Nggh_MagicConcept.addEntityType("LegendOrcBehemoth", "Орк-исполин", "Орки-исполины", "orc_behemoth_orientation", ::Const.FactionType.Orcs);
::Nggh_MagicConcept.addEntityType("LegendSkinGhoul", "Кожаный упырь", "Кожаные упыри", "skin_ghoul_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendStollwurm", "Штольвурм", "Штольвурмы", "stollwurm_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendRockUnhold", "Каменный тролль", "Каменные тролли", "rock_unhold_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendRedbackSpider", "Красноспинный паук", "Красноспинные пауки", "redback_spider_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendDemonAlp", "Демонический альп", "Демонические альпы", "demonalp_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendHexeLeader", "Ведьма-старейшина", "Ведьмы-старейшины", "hexen_leader_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendGreenwoodSchrat", "Сердцеводный леший", "Сердцеводные лешие", "greenwood_schrat_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendGreenwoodSchratSmall", "Сердцеводный саженец", "Сердцеводные саженцы", "greenwood_schrat_small_orientation", ::Const.FactionType.Beasts);
::Nggh_MagicConcept.addEntityType("LegendBanshee", "Банши", "Банши", "banshee_orientation_2", ::Const.FactionType.Undead);

::Const.Tactical.Actor.LegendPeasantWitchHunter <- {
	XP = 250,
	ActionPoints = 9,
	Hitpoints = 90,
	Bravery = 90,
	Stamina = 100,
	MeleeSkill = 50,
	RangedSkill = 70,
	MeleeDefense = 20,
	RangedDefense = 30,
	Initiative = 110,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	Armor = [0, 0],
	FatigueRecoveryRate = 20
};

::Const.Tactical.Actor.LegendPeasantMonk <- {
	XP = 150,
	ActionPoints = 9,
	Hitpoints = 60,
	Bravery = 100,
	Stamina = 100,
	MeleeSkill = 40,
	RangedSkill = 10,
	MeleeDefense = 30,
	RangedDefense = 30,
	Initiative = 90,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	Armor = [0, 0],
	FatigueRecoveryRate = 15
};

::Const.World.Spawn.Troops.LegendPeasantWitchHunter <- {
	ID = ::Const.EntityType.LegendPeasantWitchHunter,
	Variant = 0,
	Strength = 25,
	Cost = 25,
	Row = -1,
	Script = "scripts/entity/tactical/humans/nggh_legends/legend_peasant_witchhunter"
};

::Const.Tactical.Actor.LegendStollwurm <- {
	XP = 4000,
	ActionPoints = 15,
	Hitpoints = 1500,
	Bravery = 240,
	Stamina = 400,
	MeleeSkill = 75,
	RangedSkill = 0,
	MeleeDefense = 20,
	RangedDefense = 10,
	Initiative = 35,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 30,
	Armor = [800, 400]
};

::Const.Tactical.Actor.LegendOrcElite <- {
	XP = 600,
	ActionPoints = 8,
	Hitpoints = 350,
	Bravery = 90,
	Stamina = 420,
	MeleeSkill = 80,
	RangedSkill = 40,
	MeleeDefense = 10,
	RangedDefense = -10,
	Initiative = 100,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	Armor = [0, 0],
	FatigueRecoveryRate = 40,
	DamageTotalMult = 1.25
};

::Const.Tactical.Actor.LegendOrcBehemoth <- {
	XP = 400,
	ActionPoints = 7,
	Hitpoints = 800,
	Bravery = 55,
	Stamina = 520,
	MeleeSkill = 70,
	RangedSkill = 40,
	MeleeDefense = 5,
	RangedDefense = 5,
	Initiative = 60,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.1,
	Armor = [0, 0],
	FatigueRecoveryRate = 30,
	DamageTotalMult = 1.1
};

::Const.Tactical.Actor.LegendSkinGhoul <- {
	XP = 250,
	ActionPoints = 12,
	Hitpoints = 210,
	Bravery = 80,
	Stamina = 130,
	MeleeSkill = 80,
	RangedSkill = 0,
	MeleeDefense = 20,
	RangedDefense = 15,
	Initiative = 135,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	Armor = [0, 0]
};

::Const.Tactical.Actor.LegendRedbackSpider <- {
	XP = 600,
	ActionPoints = 16,
	Hitpoints = 200,
	Bravery = 120,
	Stamina = 180,
	MeleeSkill = 80,
	RangedSkill = 0,
	MeleeDefense = 40,
	RangedDefense = 40,
	Initiative = 175,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 20,
	Armor = [240, 240]
};

::Const.Tactical.Actor.LegendRockUnhold <- {
	XP = 1100,
	ActionPoints = 12,
	Hitpoints = 780,
	Bravery = 250,
	Stamina = 400,
	MeleeSkill = 75,
	RangedSkill = 0,
	MeleeDefense = 10,
	RangedDefense = 0,
	Initiative = 65,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 30,
	Armor = [1000, 1000]
};

::Const.Tactical.Actor.LegendDemonAlp <- {
	XP = 700,
	ActionPoints = 12,
	Hitpoints = 210,
	Bravery = 250,
	Stamina = 150,
	MeleeSkill = 75,
	RangedSkill = 75,
	MeleeDefense = 25,
	RangedDefense = 25,
	Initiative = 100,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 20,
	Vision = 10,
	Armor = [0, 0]
};

::Const.Tactical.Actor.LegendGreenwoodSchrat <- {
	XP = 1100,
	ActionPoints = 10,
	Hitpoints = 900,
	Bravery = 200,
	Stamina = 400,
	MeleeSkill = 80,
	RangedSkill = 0,
	MeleeDefense = 10,
	RangedDefense = 10,
	Initiative = 80,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 25,
	Armor = [0, 0]
};

::Const.Tactical.Actor.LegendGreenwoodSchratSmall <- {
	XP = 100,
	ActionPoints = 7,
	Hitpoints = 150,
	Bravery = 150,
	Stamina = 400,
	MeleeSkill = 80,
	RangedSkill = 0,
	MeleeDefense = 15,
	RangedDefense = 15,
	Initiative = 80,
	FatigueEffectMult = 1.0,
	MoraleEffectMult = 1.0,
	FatigueRecoveryRate = 15,
	Armor = [0, 0]
};

::Const.World.Spawn.Troops.LegendPeasantMonk <- {
	ID = ::Const.EntityType.LegendPeasantMonk,
	Variant = 0,
	Strength = 15,
	Cost = 15,
	Row = -1,
	Script = "scripts/entity/tactical/humans/nggh_legends/legend_peasant_monk"
};
