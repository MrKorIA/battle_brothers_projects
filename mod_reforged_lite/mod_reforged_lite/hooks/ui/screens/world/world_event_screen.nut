::ReforgedLite.HooksMod.hook("scripts/ui/screens/world/world_event_screen", function(q) {
	q.convertEventToUIData = @(__original) { function convertEventToUIData( _event )
	{
		if (_event == null)
			return __original(_event);

		local ret = __original(_event);
		ret.characterLeftTooltipID <- _event.RF_getUICharacterTooltipID(0);
		ret.characterRightTooltipID <- _event.RF_getUICharacterTooltipID(1);
		return ret;
	}}.convertEventToUIData;
});
