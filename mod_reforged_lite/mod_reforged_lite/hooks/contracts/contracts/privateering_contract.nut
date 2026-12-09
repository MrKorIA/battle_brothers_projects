::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/privateering_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(format("Против %s", ::ReforgedLite.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("FeudingHouseID")))));
	}}.RF_getOriginText;
});
