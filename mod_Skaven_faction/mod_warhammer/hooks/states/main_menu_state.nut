::TheSkaven.HooksMod.hook("scripts/states/main_menu_state", function (q) {
	q.m.SkavenScenarioID <- null;

	q.scenario_menu_module_onQueryData = @(__original) function ()
	{
		local result = __original();

		local taken = {};
		local maxID = 22;
		foreach (entry in result)
		{
			if (!("id" in entry) || typeof entry.id != "integer")
				continue;

			taken[entry.id] <- true;
			if (entry.id >= maxID && entry.id < 100)
				maxID = entry.id;
		}

		local scenarioID = maxID + 1;
		if (scenarioID >= 100)
		{
			for (local id = 23; id < 100; id++)
			{
				if (!(id in taken))
				{
					scenarioID = id;
					break;
				}
			}
		}

		this.m.SkavenScenarioID = scenarioID;
		result.push({
			id = scenarioID,
			name = "Битва со скавенами",
			description = "[p=c][img]gfx/ui/events/rat_event_14.png[/img][/p]\n[p=c]Возможный вариант поздней игры в окружении врагов. Высокая сложность.[/p]"
		});
		return result;
	}

	q.onSiblingAdded = @(__original) function (_stateName)
	{
		if (this.m.SkavenScenarioID != null && this.m.SelectedScenarioID == this.m.SkavenScenarioID)
		{
			if (_stateName == "TacticalState")
			{
				local tacticalState = this.RootState.get(_stateName);
				if (tacticalState != null)
				{
					tacticalState.setScenario(this.new("scripts/scenarios/tactical/scenario_skaven"));
				}
			}
			return;
		}

		__original(_stateName);
	}
});
