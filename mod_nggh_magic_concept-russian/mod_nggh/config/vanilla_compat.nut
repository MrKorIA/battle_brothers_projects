::Nggh_MagicConcept.HelmetSprites <- ["helmet", "helmet_damage"];

::Nggh_MagicConcept.BackgroundType <- {
	None = 0,
	Crusader = 1,
	Combat = 2,
	ConvertedCultist = 4,
	Druid = 8,
	Educated = 16,
	Female = 32,
	Noble = 64,
	Lowborn = 128,
	OffendedByViolence = 256,
	Outlaw = 512,
	Performing = 1024,
	Scenario = 2048,
	Ranger = 4096,
	Stabled = 8192,
	Untalented = 16384,
	Cultist = 32768,
	ExpertHunter = 65536
};

::Nggh_MagicConcept.Alignment <- {
	Dreaded = 0,
	Cruel = 1,
	Merciless = 2,
	Notorious = 3,
	NeutralMin = 4,
	NeutralMax = 5,
	Kind = 6,
	Good = 7,
	Chivalrous = 8,
	Saintly = 9
};

::Nggh_MagicConcept.ResourceModifiers <- {
	Ammo = [13, 21, 34, 55, 89],
	ArmorParts = [5, 8, 13, 21, 34, 55],
	Meds = [8, 13, 21, 34, 55],
	Stash = [3, 5, 8, 13, 21, 34],
	Healing = [0.0, 0.10, 0.30, 0.50],
	Injury = [0.0, 0.03, 0.06, 0.10],
	Repair = [0.0, 0.10, 0.30, 0.50, 1.0],
	Salvage = [0.0, 0.10, 0.30, 0.50],
	Crafting = [0.0, 0.50, 0.75, 1.0],
	Barter = [0.0, 0.005, 0.01, 0.02, 0.03],
	ToolConsumption = [0.0, 0.01, 0.03, 0.05],
	MedConsumption = [0.0, 0.05, 0.10, 0.20],
	Hunting = [0.0, 0.1, 0.2, 0.3],
	Fletching = [0.0, 0.1, 0.2, 0.3],
	Scout = [0.0, 0.1, 0.2, 0.3],
	Gather = [0.0, 0.30, 0.50, 1.0],
	Training = [0.0, 0.1, 0.2, 0.3]
};

::Nggh_MagicConcept.addBackgroundType <- function (_background, _type) {
	if (!("BackgroundType" in _background.m))
		_background.m.BackgroundType <- 0;
	if ((_background.m.BackgroundType & _type) == 0)
		_background.m.BackgroundType = _background.m.BackgroundType | _type;
};

::Nggh_MagicConcept.isBackgroundType <- function (_background, _type) {
	return (_background.m.BackgroundType & _type) != 0;
};

::Nggh_MagicConcept.getWhiteWolfType <- function () {
	return ::Hooks.hasMod("mod_fantasybro") ? ::Const.EntityType.XXMobWhiteWolf : ::Const.EntityType.Direwolf;
};

::Nggh_MagicConcept.getBearType <- function () {
	return ::Hooks.hasMod("mod_fantasybro") ? ::Const.EntityType.XXMobBear : ::Const.EntityType.Unhold;
};

::Nggh_MagicConcept.isWhiteWolfType <- function (_type) {
	return ::Hooks.hasMod("mod_fantasybro") && _type == ::Const.EntityType.XXMobWhiteWolf;
};

::Nggh_MagicConcept.isBearType <- function (_type) {
	return ::Hooks.hasMod("mod_fantasybro") && _type == ::Const.EntityType.XXMobBear;
};

::Nggh_MagicConcept.pickTraits <- function (_backgrounds, _maxTraits) {
	if (_maxTraits <= 0)
		return;
	local available = [];
	foreach (trait in ::Const.CharacterTraits) {
		local isAvailable = true;
		foreach (background in _backgrounds) {
			if (background.getID() == trait[0] || background.isExcluded(trait[0])) {
				isAvailable = false;
				break;
			}
		}
		if (isAvailable)
			available.push(trait);
	}
	local picked = [];
	while (_maxTraits > 0 && available.len() > 0) {
		local index = ::Math.rand(0, available.len() - 1);
		local definition = available[index];
		available.remove(index);
		local accept = true;
		foreach (trait in picked) {
			if (trait.getID() == definition[0] || trait.isExcluded(definition[0])) {
				accept = false;
				break;
			}
		}
		if (accept) {
			picked.push(::new(definition[1]));
			--_maxTraits;
		}
	}
	_backgrounds.extend(picked);
};

::Const.World.Common.buildDynamicTroopList <- function (_party, _resources) {
	return ::Nggh_MagicConcept.buildDynamicTroopList(_party, _resources);
};

::Const.World.Common.convNameToList <- function (_named) {
	foreach (search in ["helmets/", "armor/"]) {
		if (_named.len() > 0 && _named[0].find(search) != null)
			return _named.map(@(item) [1, item.slice(item.find(search) + search.len())]);
	}
	return [];
};

::Nggh_MagicConcept.grantSkill <- function (_target, _script, _applyFn = null) {
	local skill = ::new(_script);
	if (skill == null)
		return null;
	if (_applyFn != null)
		_applyFn(skill);
	if (::MSU.isKindOf(_target, "item")) {
		_target.addSkill(skill);
	} else if (::MSU.isKindOf(_target, "skill") || ::MSU.isKindOf(_target, "character_background")) {
		_target.getContainer().add(skill);
	} else {
		_target.getSkills().add(skill);
	}
	return skill;
};

::Nggh_MagicConcept.setupPerk <- function (_target, _def) {
	_target.m.ID = _def.ID;
	_target.m.Name = _def.Name;
	_target.m.Description = _def.Tooltip;
	_target.m.Icon = _def.Icon;
	_target.m.IconDisabled = _def.IconDisabled;
	_target.m.Type = ::Const.SkillType.Perk;
	_target.m.Order = ::Const.SkillOrder.Perk;
	_target.m.IsActive = false;
	_target.m.IsStacking = false;
	_target.m.IsHidden = false;
};

::Nggh_MagicConcept.buildDynamicTroopList <- function (_party, _resources) {
	local template = clone _party;
	template.Troops = [];
	template.Cost = 0;
	if ("Fixed" in template) {
		foreach (fixed in template.Fixed) {
			local troop = clone fixed;
			troop.Num = ::Math.rand(fixed.MinCount, fixed.MaxCount);
			template.Troops.push(troop);
			template.Cost += troop.Num * fixed.Cost;
		}
	}
	local remaining = ::Math.max(0, _resources - template.Cost);
	foreach (row in _party.Troops) {
		if (!("Types" in row) || row.Types.len() == 0)
			continue;
		local candidates = [];
		foreach (troop in row.Types) {
			if (troop.Cost <= remaining && (!("MinR" in troop) || remaining >= troop.MinR) && (!("MaxR" in troop) || remaining <= troop.MaxR))
				candidates.push(troop);
		}
		if (candidates.len() == 0)
			continue;
		local troop = clone ::MSU.Array.rand(candidates);
		troop.Num = "MinCount" in troop ? ::Math.rand(troop.MinCount, troop.MaxCount) : 1;
		template.Troops.push(troop);
		template.Cost += troop.Num * troop.Cost;
		remaining -= troop.Num * troop.Cost;
	}
	return template;
};

::Nggh_MagicConcept.getFavEnemyBossChance <- function (_id) {
	return 0;
};

::Nggh_MagicConcept.getEmptyPerkTree <- function () {
	local tree = [];
	for (local i = 0; i < 11; ++i)
		tree.push([]);
	return tree;
};

::Nggh_MagicConcept.addPerkToTree <- function (_tree, _perk, _row = 0) {
	if (_perk == null)
		return false;
	if (typeof _perk == "integer") {
		_row = _perk;
		if (_row >= _tree.len() || _tree[_row].len() == 0)
			return false;
		_perk = ::MSU.Array.rand(_tree[_row]);
	}
	local def = typeof _perk == "string" ? ::Const.Perks.LookupMap[_perk] : _perk;
	if (def == null)
		return false;
	while (_tree.len() <= _row)
		_tree.push([]);
	foreach (existing in _tree[_row]) {
		if (existing.ID == def.ID)
			return false;
	}
	_tree[_row].push(def);
	return true;
};

::Nggh_MagicConcept.addPerkGroupToTree <- function (_tree, _group) {
	foreach (i, row in _group) {
		foreach (perk in row)
			::Nggh_MagicConcept.addPerkToTree(_tree, perk, i);
	}
};

::Nggh_MagicConcept.buildExtendedPerkTree <- function (_custom = null) {
	local tree = ::Const.Perks.Perks.map(@(row) clone row);
	local seen = {};
	foreach (row in tree) {
		foreach (perk in row)
			seen[perk.ID] <- true;
	}
	if (_custom != null) {
		foreach (i, row in _custom) {
			while (tree.len() <= i)
				tree.push([]);
			foreach (perk in row) {
				local def = typeof perk == "string" ? ::Const.Perks.LookupMap[perk] : perk;
				if (def == null || (def.ID in seen))
					continue;
				local copy = clone def;
				copy.Row <- i;
				copy.Unlocks <- i;
				tree[i].push(copy);
				seen[def.ID] <- true;
			}
		}
	}
	return tree;
};
