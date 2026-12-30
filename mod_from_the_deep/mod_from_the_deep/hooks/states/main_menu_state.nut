::FromTheDeep.HooksMod.hook("scripts/states/main_menu_state", function(q) {
	q.m.FromTheDeepScenarioID <- null;

	q.scenario_menu_module_onQueryData = @(__original) function ()
	{
		local result = __original();

		local taken = {};
		foreach (entry in result)
		{
			if (!("id" in entry) || typeof entry.id != "integer")
				continue;

			taken[entry.id] <- true;
		}

		// ID < 100 обязателен: main_menu_state.loading_screen_onScreenShown выбирает TacticalState по этому порогу
		local scenarioID = -1;
		if (this.m.FromTheDeepScenarioID != null && !(this.m.FromTheDeepScenarioID in taken))
		{
			scenarioID = this.m.FromTheDeepScenarioID;
		}
		else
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

		if (scenarioID < 0)
			return result;

		this.m.FromTheDeepScenarioID = scenarioID;
		result.push({
			id = scenarioID,
			// \\TODO [ASSET] Заменить временную ванильную иллюстрацию отладочного сценария на иллюстрацию сценариев мода (фаза 24).
			name = "Из глубин: отладочный бой",
			description = "[p=c][img]gfx/ui/events/event_133.png[/img][/p]\n[p=c]Временный отладочный бой фаз 02–23: цверги против цвергов с бронёй, шлемами, щитами и оружием мода, проверка вариантов спрайтов, иконок, пулов внешности, имён и новых черт. Состав пополняется снаряжением и существами по мере реализации фаз; в фазе 24 запись заменяется четырьмя сценариями.[/p]"
		});
		return result;
	}

	q.onSiblingAdded = @(__original) function (_stateName)
	{
		if (this.m.FromTheDeepScenarioID != null && this.m.SelectedScenarioID == this.m.FromTheDeepScenarioID)
		{
			if (_stateName == "TacticalState")
			{
				local tacticalState = this.RootState.get(_stateName);
				if (tacticalState != null)
				{
					tacticalState.setScenario(this.new(::FromTheDeep.Config.DebugScenarioPath));
				}
			}
			return;
		}

		__original(_stateName);
	}
});
