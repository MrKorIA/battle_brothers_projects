::ReforgedLite <- {
	ID = "mod_reforged_lite",
	Name = "Reforged Lite",
	Version = "0.2.0",
	__IsDuringGetRumor = false,
    QueueBucket = {
        Late = [],
        VeryLate = [], // For experimental modules only
        AfterHooks = [],
        FirstWorldInit = []
    }
}

local requiredMods = [
	"vanilla >= 1.5.1-8",
	"mod_msu >= 1.8.0",
	"mod_modern_hooks >= 0.4.10",
	"dlc_lindwurm",
	"dlc_unhold",
	"dlc_wildmen",
	"dlc_desert",
	"dlc_paladins"
];

local queueLoadOrder = [];
foreach (requirement in requiredMods)
{
	local idx = requirement.find(" ");
	queueLoadOrder.push(">" + (idx == null ? requirement : requirement.slice(0, idx)));
}

::ReforgedLite.HooksMod <- ::Hooks.register(::ReforgedLite.ID, ::ReforgedLite.Version, ::ReforgedLite.Name);
::ReforgedLite.HooksMod.require(["mod_msu", "mod_modern_hooks", "mod_nested_tooltips"]);
::ReforgedLite.HooksMod.conflictWith("mod_extra_keybinds");

::ReforgedLite.HooksMod.queue(">mod_msu", ">mod_modern_hooks", ">mod_nested_tooltips", function() {
	::ReforgedLite.Mod <- ::MSU.Class.Mod(::ReforgedLite.ID, ::ReforgedLite.Version, ::ReforgedLite.Name);
	::include("mod_reforged_lite/load");
});

::ReforgedLite.HooksMod.queue(queueLoadOrder, function() {
	foreach (func in ::ReforgedLite.QueueBucket.Late)
	{
		func();
	}
}, ::Hooks.QueueBucket.Late);

::ReforgedLite.HooksMod.queue(queueLoadOrder, function() {
	foreach (func in ::ReforgedLite.QueueBucket.VeryLate)
	{
		func();
	}
}, ::Hooks.QueueBucket.VeryLate);
