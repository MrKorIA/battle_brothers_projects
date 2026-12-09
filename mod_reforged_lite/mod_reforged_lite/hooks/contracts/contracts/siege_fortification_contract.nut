::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/siege_fortification_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(
			format("Против %s в %s примерно %s к %s %s",
				::ReforgedLite.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("RivalHouseID"))),
				::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getOrigin()),
				::ReforgedLite.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.getOrigin().getTile()) * ::World.getTime().SecondsPerDay),
				::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.getOrigin().getTile())],
				::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "отсюда" : ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome())
			)
		);
	}}.RF_getOriginText;
});
