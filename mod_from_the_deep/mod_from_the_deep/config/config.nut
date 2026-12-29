::FromTheDeep.Config <- {
	ScriptPrefix = "fd_",
	DebugScenarioPath = "scripts/scenarios/tactical/scenario_fd_debug"
};

::FromTheDeep.Integrations <- {
	BackgroundBonuses = ::Hooks.hasMod("backgroundBonuses"),
	ReforgedLite = ::Hooks.hasMod("mod_reforged_lite"),
	AnimalCompanions = ::Hooks.hasMod("mod_AC")
};
