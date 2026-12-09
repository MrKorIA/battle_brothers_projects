::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/raze_attached_location_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(
			format("%s неподалеку от %s примерно %s к %s %s",
				::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.m.Destination),
				::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.m.Settlement),
				::ReforgedLite.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.getHome().getTile(), this.m.Settlement.getTile()) * ::World.getTime().SecondsPerDay),
				::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.Destination.getTile())],
				::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "отсюда" : ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome())
			)
		);
	}}.RF_getOriginText;
});
