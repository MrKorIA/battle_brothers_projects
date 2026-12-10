// Тултип-хуки mod_stronghold_2-russian — эффект сытых бойцов крепости (мировой эффект отряда).
if (::mods_getRegisteredMod("mod_stronghold") != null)
{
    local scope = "mod_stronghold";

    ::ReforgedLite.ModSkillTooltips.addSkills([
        // Эффекты мира
        "scripts/skills/effects_world/stronghold_well_fed_effect",
    ], scope);

}
