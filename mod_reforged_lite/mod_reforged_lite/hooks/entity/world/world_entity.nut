// Apply nesting in events/contracts: имена сущностей мира (города, локации) в текстах
// сцен контрактов становятся вложенными ссылками [имя|WorldEntity+ID] (аналог
// mod_reforged/msu_systems/nested_tooltips.nut полного Reforged).
::ReforgedLite.HooksMod.hookTree("scripts/entity/world/world_entity", function(q) {
	q.getName = @(__original) { function getName()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|WorldEntity+%i]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
	}}.getName;

	// World entities get assigned their labels during `updateStrength` when they spawn
	// during events or contracts. The label assigns their name by using getName(). We need
	// to return a name during this time that isn't nested with tooltip tags.
	q.updateStrength = @(__original) { function updateStrength()
	{
		local original_IsApplyingNestingForEvents = ::ReforgedLite.NestedTooltips.__IsApplyingNestingForEvents;
		::ReforgedLite.NestedTooltips.__IsApplyingNestingForEvents = 0;
		__original();
		::ReforgedLite.NestedTooltips.__IsApplyingNestingForEvents = original_IsApplyingNestingForEvents;
	}}.updateStrength;
});

::ReforgedLite.HooksMod.hookTree("scripts/entity/world/attached_location", function(q) {
	q.getRealName = @(__original) { function getRealName()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|WorldEntity+%i]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
	}}.getRealName;
});

// Набеги на пристройки (порт из mod_hardened): флаг принудительной "не-союзности" —
// пока true, isAlliedWithPlayer всегда false (тултип raidable-пристройки показывает состав защитников)
::ReforgedLite.HooksMod.hook("scripts/entity/world/world_entity", function(q) {
	q.m.HD_IsTemporaryUnallied <- false;

	q.isAlliedWithPlayer = @(__original) { function isAlliedWithPlayer()
	{
		if (this.m.HD_IsTemporaryUnallied) return false;

		return __original();
	}}.isAlliedWithPlayer;
});

::ReforgedLite.HooksMod.hookTree("scripts/entity/world/world_entity", function(q) {
	q.RF_getKnownContractsTooltip <- { function RF_getKnownContractsTooltip()
	{
		local knownContractsEntries = [];
		foreach (c in ::World.Contracts.RF_getKnownContracts())
		{
			if (::MSU.isEqual(c.getHome(), this))
				continue;

			foreach (d in c.RF_getDestinations())
			{
				if (::MSU.isEqual(this, d))
				{
					knownContractsEntries.push({
						id = 200, type = "hint", icon = c.RF_getTooltipIcon(),
						text = ::ReforgedLite.Mod.Tooltips.parseString(::ReforgedLite.NestedTooltips.getNestedObjectName(c, "func:RF_getTooltip,contentType:settlement-status-effect"))
					});
					break;
				}
			}
		}

		if (knownContractsEntries.len() != 0)
		{
			return [{
				id = 200, type = "hint", icon = "ui/icons/contract_scroll.png",
				text = ::World.Retinue.hasFollower("follower.agent") ? "Соответствующие контракты" : "Известные соответствующие контракты",
				children = knownContractsEntries
			}];
		}

		return [];
	}}.RF_getKnownContractsTooltip;

	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();
		if (this.getFaction() == 0)
			return ret;

		if (::ReforgedLite.getTooltipSetting("Contracts_KnownContracts"))
			ret.extend(this.RF_getKnownContractsTooltip());
		return ret;
	}}.getTooltip;
});
