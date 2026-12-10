// Тултип-хуки mod_necro-russian — активы, перки, расовый навык (предыстория не трогается).
if (::mods_getRegisteredMod("mod_necro") != null)
{
    local scope = "mod_necro";

    ::ReforgedLite.ModSkillTooltips.addSkills([
        // Активные
        "scripts/skills/actives/necro_raise_undead",

        // Перки (дерево — scripts/config/z_necro.nut)
        "scripts/skills/perks/perk_necro_blood_sucking",
        "scripts/skills/perks/perk_necro_flesh_of_iron",
        "scripts/skills/perks/perk_necro_mastery",
        "scripts/skills/perks/perk_necro_mind_meld",
        "scripts/skills/perks/perk_necro_possess",
        "scripts/skills/perks/perk_necro_range",
        "scripts/skills/perks/perk_necro_regeneration",
        "scripts/skills/perks/perk_necro_soul_link",

        // Расовый
        "scripts/skills/racial/necro_regeneration",
    ], scope);

}
