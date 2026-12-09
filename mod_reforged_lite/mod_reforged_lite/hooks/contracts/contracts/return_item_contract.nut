::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/return_item_contract", function(q) {
	q.createScreens = @(__original) { function createScreens()
	{
		__original();
		foreach (screen in this.m.Screens)
		{
			if (screen.ID != "CounterOffer1") continue;
			foreach (option in screen.Options)
			{
				if (option.Text != "Нам платят за возвращение артефакта, так что мы выполним обещанное.") continue;
				option.Text = "Нам платят %reward_completion% за возвращение артефакта, так что мы выполним обещанное.";
				break;
			}
			break;
		}
	}}.createScreens;

	q.onPrepareVariables = @(__original) { function onPrepareVariables( _vars )
	{
		__original(_vars);
		foreach (var in _vars)
		{
			if (var[0] != "bribe") continue;
			var[1] = "[b]" + var[1] + "[/b]";
			break;
		}
	}}.onPrepareVariables;

	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(format("Выследить воров неподалёку от поселения %s", ::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "отсюда" : ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome())));
	}}.RF_getOriginText;
});
