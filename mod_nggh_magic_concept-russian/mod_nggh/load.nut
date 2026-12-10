// these files need to be loaded in a specific order
::include("mod_nggh/config/vanilla_compat.nut")
::include("mod_nggh/config/names.nut")
::include("mod_nggh/config/config.nut")
::include("mod_nggh/config/champions.nut")
::include("mod_nggh/config/projectiles.nut")
::include("mod_nggh/config/ai.nut")
::include("mod_nggh/config/corpse.nut")
::include("mod_nggh/config/mount.nut")
::include("mod_nggh/config/hex.nut")
::include("mod_nggh/config/hexe_origin.nut")
::include("mod_nggh/config/simp_levels.nut")
::include("mod_nggh/config/charmed_utilities.nut")
::include("mod_nggh/config/excluded_traits.nut")
::include("mod_nggh/config/attributes_levelup.nut")
::include("mod_nggh/config/entity_types.nut")
::include("mod_nggh/config/spawnlist_witchhunter.nut")

// perk stuffs
::include("mod_nggh/config/perk_registry.nut")
::include("mod_nggh/config/perk_strings.nut")
::include("mod_nggh/config/legend_perk_defs.nut")
::include("mod_nggh/config/perk_defs.nut")
::include("mod_nggh/config/perk_trees.nut")
::include("mod_nggh/config/perk_tree_templates.nut")

foreach (file in ::IO.enumerateFiles("mod_nggh/register"))
{
	::include(file);
}

// load the hooks
::include("mod_nggh/hook_helper.nut")
foreach (file in ::IO.enumerateFiles("mod_nggh/hooks"))
{
	local filename = split(file, "/").pop();
	if (filename.find("legend_") == 0 || filename.find("z_mods_legend_") == 0)
		continue;
	::include(file);
}

if (::Is_PTR_Exist)
{
	foreach (file in ::IO.enumerateFiles("mod_nggh/tweak_ptr"))
	{
		::include(file);
	}
}

if (::Is_AccessoryCompanions_Exist)
{
	foreach (file in ::IO.enumerateFiles("mod_nggh/tweak_ac"))
	{
		::include(file);
	}
}