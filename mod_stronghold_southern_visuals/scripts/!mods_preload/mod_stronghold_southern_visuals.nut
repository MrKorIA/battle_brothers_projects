::StrongholdSouthernVisuals <- {
	ID = "mod_stronghold_southern_visuals",
	Name = "Stronghold Southern Visuals",
	Version = "1.0.0"
};

::StrongholdSouthernVisuals.HooksMod <- ::Hooks.register(::StrongholdSouthernVisuals.ID, ::StrongholdSouthernVisuals.Version, ::StrongholdSouthernVisuals.Name);
::StrongholdSouthernVisuals.HooksMod.require(["mod_modern_hooks"]);

::StrongholdSouthernVisuals.HooksMod.queue(">mod_modern_hooks", ">mod_stronghold", function() {
	if (!::Const.DLC.Desert || ::mods_getRegisteredMod("mod_stronghold") == null)
		return;

	::include("mod_stronghold_southern_visuals/const/southern_visuals.nut");
	::include("mod_stronghold_southern_visuals/hooks/stronghold_player_base.nut");
	::include("mod_stronghold_southern_visuals/hooks/stronghold_hamlet.nut");
});
