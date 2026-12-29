::FromTheDeep <- {
	ID = "mod_from_the_deep",
	Name = "From the Deep",
	Version = "0.1.0"
}

::FromTheDeep.HooksMod <- ::Hooks.register(::FromTheDeep.ID, ::FromTheDeep.Version, ::FromTheDeep.Name);
::FromTheDeep.HooksMod.require([
	"vanilla",
	"mod_msu",
	"mod_modern_hooks",
	"dlc_lindwurm",
	"dlc_unhold",
	"dlc_wildmen",
	"dlc_desert",
	"dlc_paladins"
]);

::FromTheDeep.HooksMod.queue(">mod_msu", ">mod_modern_hooks", function() {
	::FromTheDeep.Mod <- ::MSU.Class.Mod(::FromTheDeep.ID, ::FromTheDeep.Version, ::FromTheDeep.Name);
	::include("mod_from_the_deep/load");
});
