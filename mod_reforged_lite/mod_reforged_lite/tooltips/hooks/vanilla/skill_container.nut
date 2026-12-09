::ReforgedLite.HooksMod.hook("scripts/skills/skill_container", function(q) {
	q.onQueryTooltip = @(__original) { function onQueryTooltip( _skill, _tooltip )
	{
		local ret = __original(_skill, _tooltip);
		if (!::ReforgedLite.getTooltipSetting("TacticalTooltip_MoveWarningsToEnd")) return ret;
		local warnings = [];
		for (local i = _tooltip.len() - 1; i >= 0; i--)
		{
			local entry = _tooltip[i];
			if ("icon" in entry && (entry.icon == "ui/icons/warning.png" || entry.icon == "ui/tooltips/warning.png"))
			{
				warnings.push(_tooltip.remove(i));
			}
		}

		if (warnings.len() > 0)
		{
			_tooltip.push({
				id = 111,
				type = "text",
				text = "rf_divider"
			});
			_tooltip.extend(warnings);
		}

		return ret;
	}}.onQueryTooltip;
});
