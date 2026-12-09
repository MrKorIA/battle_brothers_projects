::ReforgedLite.HooksMod.hook("scripts/events/event", function(q) {
	q.RF_getUICharacterTooltipID <- { function RF_getUICharacterTooltipID( _index = 0 )
	{
		local image = this.getUICharacterImage(_index);
		if (image == null)
			return null;

		local imagePath = image.Image;
		if ("Characters" in this.m.ActiveScreen && this.m.ActiveScreen.Characters.len() > _index)
		{
			foreach (k, v in this.m)
			{
				if (::MSU.isKindOf(v, "actor") && imagePath.find("," + v.getID() + ",") != null)
				{
					return "EventActor+" + v.getID();
				}
			}
		}

		if ("Banner" in this.m.ActiveScreen && imagePath == this.m.ActiveScreen.Banner)
		{
			foreach (f in ::World.FactionManager.getFactions())
			{
				if (f != null && (imagePath == f.getUIBanner() || imagePath == f.getUIBannerSmall()))
				{
					return "Faction+" + f.getID();
				}
			}
		}
	}}.RF_getUICharacterTooltipID;

	q.setScreen = @(__original) { function setScreen( _screen )
	{
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(true);
		__original(_screen);
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(false);
	}}.setScreen;

	q.buildText = @(__original) { function buildText( _text )
	{
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(true);
		local ret = __original(_text);
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(false);
		return ret;
	}}.buildText;
});

::ReforgedLite.HooksMod.hookTree("scripts/events/event", function(q) {
	q.onPrepareVariables = @(__original) { function onPrepareVariables( _vars )
	{
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(true);
		__original(_vars);
		::ReforgedLite.NestedTooltips.setApplyNestingForEvents(false);
	}}.onPrepareVariables;
});
