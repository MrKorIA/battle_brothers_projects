// Тултип-хуки mod_Scourge_of_God — активные навыки фракции Mgl и эффекты named-сета Хана.
if (::mods_getRegisteredMod("mod_mgl") != null)
{
    local scope = "mod_scourge_of_god";

    ::ReforgedLite.ModSkillTooltips.addSkills([
        // Активные
        "scripts/skills/actives/cunmin01",
        "scripts/skills/actives/cunmin02",
        "scripts/skills/actives/lang",
        "scripts/skills/actives/lingmu01_01",
        "scripts/skills/actives/mgl_13_01",
        "scripts/skills/actives/mgl_13_02",
        "scripts/skills/actives/wang01_01",
        "scripts/skills/actives/wang01_02",
        "scripts/skills/actives/wang01_03",

        // Эффекты
        "scripts/skills/effects/mgl_khan_armor_effect",
        "scripts/skills/effects/mgl_khan_helmet_effect",
        "scripts/skills/effects/wang01_01_effect",
    ], scope);
}
