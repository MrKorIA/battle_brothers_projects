::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/deliver_item_contract", function(q) {
	q.onPrepareVariables = @(__original) { function onPrepareVariables( _vars )
	{
		__original(_vars);
		foreach (var in _vars)
		{
			if (var[0] != "days") continue;
			local seconds = this.getSecondsRequiredToTravel(this.m.Flags.get("Distance"), ::Const.World.MovementSettings.Speed, true);
			var[1] = "[color=#f6eedb]" + ::ReforgedLite.Text.getDaysAndHalf(seconds) + "[/color]";
			break;
		}
	}}.onPrepareVariables;
});
