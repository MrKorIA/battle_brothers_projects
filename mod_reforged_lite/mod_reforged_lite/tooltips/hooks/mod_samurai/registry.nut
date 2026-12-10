// Тултип-хуки mod_Samurai — активные навыки оружия самураев/ниндзя (предыстории не трогаются).
// Названия приёмов общие («Укол», «Размашистый удар») — в словарь не добавляем.
if (::mods_getRegisteredMod("mod_wushi") != null)
{
    local scope = "mod_samurai";

    ::ReforgedLite.ModSkillTooltips.addSkills([
        // Активные
        "scripts/skills/actives/tudun",
        "scripts/skills/actives/wushiweapon03_01",
        "scripts/skills/actives/wushiweapon04_01",
        "scripts/skills/actives/wushiweapon05_01",
        "scripts/skills/actives/wushiweapon05_02",
        "scripts/skills/actives/wushiweapon08_01",
        "scripts/skills/actives/wushiweapon08_02",
        "scripts/skills/actives/wushiweapon19_01",
        "scripts/skills/actives/wushiweapon21_01",
        "scripts/skills/actives/wushiweapon22_01",
        "scripts/skills/actives/wushiweapon25_01",
        "scripts/skills/actives/wushiweapon32_01",
        "scripts/skills/actives/wushiweapon32_02",
        "scripts/skills/actives/wushiweapon39_01",
        "scripts/skills/actives/wushiweapon39_02",
    ], scope);

}
