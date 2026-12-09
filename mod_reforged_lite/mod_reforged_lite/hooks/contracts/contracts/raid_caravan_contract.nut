::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/raid_caravan_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		local interceptStart = ::World.getEntityByID(this.m.Flags.get("InterceptStart"));
		local interceptDest = ::World.getEntityByID(this.m.Flags.get("InterceptDest"));

		return ::ReforgedLite.Mod.Tooltips.parseString(
			format("Против %s: караван идёт из %s (примерно %s к %s %s) в %s (примерно %s к %s оттуда)",
				::ReforgedLite.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
				::ReforgedLite.NestedTooltips.getNestedWorldEntityName(interceptStart),
				::ReforgedLite.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), interceptStart.getTile()) * ::World.getTime().SecondsPerDay),
				::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(interceptStart.getTile())],
				::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "отсюда" : ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome()),
				::ReforgedLite.NestedTooltips.getNestedWorldEntityName(interceptDest),
				::ReforgedLite.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(interceptStart.getTile(), interceptDest.getTile()) * ::World.getTime().SecondsPerDay),
				::Const.Strings.Direction8[interceptStart.getTile().getDirection8To(interceptDest.getTile())]
			)
		);
	}}.RF_getOriginText;
});
