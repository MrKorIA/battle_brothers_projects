::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/restore_location_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(
			format("Развалины локации [%s|WorldEntity+%i] %s",
				this.m.Location.getRealName(),
				this.m.Location.getID(),
				::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "неподалеку" : "вблизи " + ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome())
			)
		);
	}}.RF_getOriginText;
});
