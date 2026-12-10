// Тултип-хуки mod_Jurchen — активные навыки оружия чжурчжэней + эффект.
// Названия приёмов («Удар», «Рубящий удар») намеренно НЕ в словаре — слишком общие.
if (::mods_getRegisteredMod("mod_jin") != null)
{
    local scope = "mod_jurchen";

    ::ReforgedLite.ModSkillTooltips.addSkills([
        // Активные
        "scripts/skills/actives/changji_01",
        "scripts/skills/actives/jinweapon01_01",
        "scripts/skills/actives/jinweapon02_01",
        "scripts/skills/actives/jinweapon02_02",
        "scripts/skills/actives/jinweapon03_01",
        "scripts/skills/actives/jinweapon03_02",
        "scripts/skills/actives/jinweapon04_01",
        "scripts/skills/actives/jinweapon04_02",
        "scripts/skills/actives/jinweapon05_01",
        "scripts/skills/actives/jinweapon06_01",
        "scripts/skills/actives/jinweapon06_02",
        "scripts/skills/actives/jinweapon07_01",
        "scripts/skills/actives/jinweapon08_01",
        "scripts/skills/actives/jinweapon08_02",
        "scripts/skills/actives/jinweapon09_01",
        "scripts/skills/actives/jinweapon09_02",
        "scripts/skills/actives/jinweapon11_01",
        "scripts/skills/actives/jinweapon12_01",
        "scripts/skills/actives/jinweapon12_02",
        "scripts/skills/actives/jinweapon13_01",
        "scripts/skills/actives/jinweapon13_02",
        "scripts/skills/actives/jinweapon14_01",
        "scripts/skills/actives/jinweapon15_01",
        "scripts/skills/actives/jinweapon15_02",
        "scripts/skills/actives/jinweapon18_01",
        "scripts/skills/actives/jinweapon18_02",
        "scripts/skills/actives/jinweapon19_01",
        "scripts/skills/actives/jinweapon19_02",
        "scripts/skills/actives/jinweapon20_01",
        "scripts/skills/actives/jinweapon20_02",
        "scripts/skills/actives/jinweapon99_01",
        "scripts/skills/actives/jinweapon99_02",
        "scripts/skills/actives/jinweapon99_03",

        // Эффекты
        "scripts/skills/effects/sizhanbutui",
    ], scope);

}
