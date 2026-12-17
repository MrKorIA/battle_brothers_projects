::VanillaPlus.HooksMod.hook("scripts/entity/world/settlements/buildings/temple_building", function(q) {

	q.onUpdateDraftList = @(__original) function( _list )
	{
        _list.push("vp_vestal_background");
        _list.push("vp_vestal_background");
        _list.push("vp_vestal_background");
        this.logInfo("!!!spawn vp_vestal_background!!!");
		__original(_list);
	}
});