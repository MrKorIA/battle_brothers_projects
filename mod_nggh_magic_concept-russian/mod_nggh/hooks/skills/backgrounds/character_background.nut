::Nggh_MagicConcept.HooksMod.hook("scripts/skills/backgrounds/character_background", function (q) {
	q.m.BackgroundType <- 0;
	q.m.AlignmentMin <- ::Nggh_MagicConcept.Alignment.NeutralMin;
	q.m.AlignmentMax <- ::Nggh_MagicConcept.Alignment.NeutralMax;
	q.m.CustomPerkTree <- null;
	q.m.PerkTree <- null;
	q.m.PerkTreeMap <- null;
	q.m.Modifiers <- {
		Ammo = 0,
		ArmorParts = 0,
		Meds = 0,
		Stash = 0,
		Healing = 0.0,
		Injury = 0.0,
		Repair = 0.0,
		Salvage = 0.0,
		Crafting = 0.0,
		Barter = 0.0,
		ToolConsumption = 0.0,
		MedConsumption = 0.0,
		Hunting = 0.0,
		Fletching = 0.0,
		Scout = 0.0,
		Gathering = 0.0,
		Training = 0.0,
		Enchanting = 0.0,
		Terrain = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
	};

	q.addBackgroundType <- function (_type) {
		::Nggh_MagicConcept.addBackgroundType(this, _type);
	};

	q.isBackgroundType <- function (_type) {
		return ::Nggh_MagicConcept.isBackgroundType(this, _type);
	};

	q.addPerk <- function (_perk, _preferredRow = 0, _isRefundable = true) {
		if (this.m.CustomPerkTree == null)
			this.m.CustomPerkTree = ::Nggh_MagicConcept.getEmptyPerkTree();
		::Nggh_MagicConcept.addPerkToTree(this.m.CustomPerkTree, _perk, _preferredRow);
	};

	q.addPerkGroup <- function (_tree) {
		if (this.m.CustomPerkTree == null)
			this.m.CustomPerkTree = ::Nggh_MagicConcept.getEmptyPerkTree();
		::Nggh_MagicConcept.addPerkGroupToTree(this.m.CustomPerkTree, _tree);
	};

	q.getPerkTree <- function () {
		return ::Nggh_MagicConcept.buildExtendedPerkTree(this.m.CustomPerkTree);
	};

	q.buildPerkTree <- @(__original) function () {
		local attributes = __original();
		this.m.PerkTree = this.getPerkTree();
		this.m.PerkTreeMap = {};
		foreach (row in this.m.PerkTree) {
			foreach (perk in row)
				this.m.PerkTreeMap[perk.ID] <- perk;
		}
		return attributes;
	};
});
