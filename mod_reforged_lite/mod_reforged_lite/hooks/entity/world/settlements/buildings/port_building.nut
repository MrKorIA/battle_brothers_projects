::ReforgedLite.HooksMod.hook("scripts/entity/world/settlements/buildings/port_building", function(q) {
	q.getUITravelRoster = @(__original) { function getUITravelRoster()
	{
		local ret = __original();
		foreach (dest in ret.Roster)
		{
			dest.RF_OwnerID <- ::World.getEntityByID(dest.ID).getOwner().getID();
		}
		return ret;
	}}.getUITravelRoster;
});
