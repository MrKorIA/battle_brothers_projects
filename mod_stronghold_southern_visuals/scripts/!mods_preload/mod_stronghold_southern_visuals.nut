::StrongholdSouthernVisuals <- {
	ID = "mod_stronghold_southern_visuals",
	Name = "Stronghold Southern Visuals",
	Version = "1.0.1",
	NexusURL = "https://www.nexusmods.com/battlebrothers/mods/1348"
};

::StrongholdSouthernVisuals.HooksMod <- ::Hooks.register(::StrongholdSouthernVisuals.ID, ::StrongholdSouthernVisuals.Version, ::StrongholdSouthernVisuals.Name);
::StrongholdSouthernVisuals.HooksMod.require(["mod_modern_hooks"]);

::StrongholdSouthernVisuals.HooksMod.queue(">mod_modern_hooks", ">mod_msu", ">mod_stronghold", function() {
	if (::Hooks.hasMod("mod_msu"))
	{
		local msuMod = ::MSU.Class.Mod(::StrongholdSouthernVisuals.ID, ::StrongholdSouthernVisuals.Version, ::StrongholdSouthernVisuals.Name);
		msuMod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.NexusMods, ::StrongholdSouthernVisuals.NexusURL);
	}
	if (!::Const.DLC.Desert || ::mods_getRegisteredMod("mod_stronghold") == null)
		return;

	::include("mod_stronghold_southern_visuals/const/southern_visuals.nut");
	::include("mod_stronghold_southern_visuals/hooks/stronghold_player_base.nut");
	::include("mod_stronghold_southern_visuals/hooks/stronghold_hamlet.nut");
});
