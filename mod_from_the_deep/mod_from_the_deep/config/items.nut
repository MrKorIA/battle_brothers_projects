::FromTheDeep.Config.Armor <- {
	Items = [
		{ Script = "scripts/items/armor/fd_apron_tunic", Variants = [1, 2, 3, 4], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_tunic", Variants = [5, 6, 7, 8, 9, 10], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_padded_surcoat", Variants = [11, 12], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_leather_vest", Variants = [13], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_leather_armor", Variants = [14], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_leather_armor_2", Variants = [15], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_mail_shirt", Variants = [16], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_mail_armor", Variants = [17, 18], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_engineer_apron", Variants = [19, 20], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_engineer_mail", Variants = [21], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_plate_armor", Variants = [22], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_coat_of_plates", Variants = [24], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_rune_smith_armor", Variants = [23], Kind = "regular" },
		{ Script = "scripts/items/armor/fd_adorned_coat_of_plates", Variants = [25, 26], Kind = "regular" },
		{ Script = "scripts/items/armor/named/fd_named_marauder_armor", Variants = [27], Kind = "named" },
		{ Script = "scripts/items/armor/fd_rebel_leader_armor", Variants = [28], Kind = "boss" },
		{ Script = "scripts/items/armor/fd_high_thane_armor", Variants = [29], Kind = "boss" },
		{ Script = "scripts/items/armor/named/fd_named_regular_armor", Variants = [30], Kind = "named" }
	],
	AllScripts = [],
	RegularScripts = [],
	NamedScripts = [],
	BossScripts = [],
	// Номер спрайта шлема dp_helmet_NNN для каждого боссового доспеха (полные пути шлемов — в Config.Helmets.BossHelmetScripts).
	BossHelmetVariants = {
		"scripts/items/armor/named/fd_named_marauder_armor": 26,
		"scripts/items/armor/fd_rebel_leader_armor": 28,
		"scripts/items/armor/fd_high_thane_armor": 29,
		"scripts/items/armor/named/fd_named_regular_armor": 27
	}
};

local armorConfig = ::FromTheDeep.Config.Armor;
local itemsPrefix = "scripts/items/";

foreach (entry in armorConfig.Items)
{
	armorConfig.AllScripts.push(entry.Script);

	if (entry.Kind == "regular")
	{
		armorConfig.RegularScripts.push(entry.Script);
	}
	else if (entry.Kind == "named")
	{
		armorConfig.NamedScripts.push(entry.Script);

		if ("Items" in ::Const && "NamedArmors" in ::Const.Items)
		{
			local relativePath = entry.Script.slice(itemsPrefix.len());
			if (::Const.Items.NamedArmors.find(relativePath) == null)
				::Const.Items.NamedArmors.push(relativePath);
		}
	}
	else if (entry.Kind == "boss")
	{
		armorConfig.BossScripts.push(entry.Script);
	}
}

::FromTheDeep.Config.Helmets <- {
	Items = [
		{ Script = "scripts/items/helmets/fd_engineer_helmet", Variants = [1, 2, 3], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_hood", Variants = [24, 25], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_helmet", Variants = [4], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_rune_smith_helmet", Variants = [5], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_adorned_rune_smith_helmet", Variants = [6], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_masked_rune_smith_helmet", Variants = [7], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_leather_helmet", Variants = [8], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_leather_helmet_2", Variants = [9], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_cheek_guard_helmet", Variants = [12, 13], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_cheek_guard_nasal_helmet", Variants = [10, 11], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_full_helm", Variants = [14, 15, 17, 18, 20, 21], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_crested_full_helm", Variants = [16, 19, 22], Kind = "regular" },
		{ Script = "scripts/items/helmets/fd_crested_full_helm_2", Variants = [23], Kind = "regular" },
		{ Script = "scripts/items/helmets/named/fd_named_marauder_helmet", Variants = [26], Kind = "named" },
		{ Script = "scripts/items/helmets/fd_rebel_leader_helmet", Variants = [28], Kind = "boss" },
		{ Script = "scripts/items/helmets/fd_high_thane_helmet", Variants = [29], Kind = "boss" },
		{ Script = "scripts/items/helmets/named/fd_named_regular_helmet", Variants = [27], Kind = "named" }
	],
	AllScripts = [],
	RegularScripts = [],
	NamedScripts = [],
	BossScripts = [],
	// Полный путь скрипта шлема для каждого боссового доспеха: строгие пары комплектов (не случайный выбор из NamedHelmets).
	BossHelmetScripts = {
		"scripts/items/armor/named/fd_named_marauder_armor": "scripts/items/helmets/named/fd_named_marauder_helmet",
		"scripts/items/armor/fd_rebel_leader_armor": "scripts/items/helmets/fd_rebel_leader_helmet",
		"scripts/items/armor/fd_high_thane_armor": "scripts/items/helmets/fd_high_thane_helmet",
		"scripts/items/armor/named/fd_named_regular_armor": "scripts/items/helmets/named/fd_named_regular_helmet"
	},
	// Номер спрайта dp_helmet_NNN (integer) -> полный путь скрипта шлема этого варианта.
	ScriptByVariant = {}
};

::FromTheDeep.Config.Shields <- {
	Items = [
		{ Script = "scripts/items/shields/fd_round_shield", Variants = [1, 2, 3, 4], Kind = "regular" },
		{ Script = "scripts/items/shields/fd_round_shield_2", Variants = [5], Kind = "regular" },
		{ Script = "scripts/items/shields/fd_metal_shield", Variants = [6], Kind = "regular" },
		{ Script = "scripts/items/shields/fd_metal_shield_2", Variants = [7], Kind = "regular" },
		{ Script = "scripts/items/shields/fd_tower_shield", Variants = [8], Kind = "regular" },
		{ Script = "scripts/items/shields/fd_tower_shield_2", Variants = [9], Kind = "regular" }
	],
	AllScripts = [],
	RegularScripts = [],
	NamedScripts = [],
	BossScripts = []
};

local helmetConfig = ::FromTheDeep.Config.Helmets;

foreach (entry in helmetConfig.Items)
{
	helmetConfig.AllScripts.push(entry.Script);
	foreach (variant in entry.Variants)
	{
		helmetConfig.ScriptByVariant[variant] <- entry.Script;
	}

	if (entry.Kind == "regular")
	{
		helmetConfig.RegularScripts.push(entry.Script);
	}
	else if (entry.Kind == "named")
	{
		helmetConfig.NamedScripts.push(entry.Script);

		if ("Items" in ::Const && "NamedHelmets" in ::Const.Items)
		{
			local relativePath = entry.Script.slice(itemsPrefix.len());
			if (::Const.Items.NamedHelmets.find(relativePath) == null)
				::Const.Items.NamedHelmets.push(relativePath);
		}
	}
	else if (entry.Kind == "boss")
	{
		helmetConfig.BossScripts.push(entry.Script);
	}
}

local shieldConfig = ::FromTheDeep.Config.Shields;

foreach (entry in shieldConfig.Items)
{
	shieldConfig.AllScripts.push(entry.Script);

	if (entry.Kind == "regular")
	{
		shieldConfig.RegularScripts.push(entry.Script);
	}
	else if (entry.Kind == "named")
	{
		shieldConfig.NamedScripts.push(entry.Script);
	}
	else if (entry.Kind == "boss")
	{
		shieldConfig.BossScripts.push(entry.Script);
	}
}

::FromTheDeep.Config.Weapons <- {
	Items = [
		{ Script = "scripts/items/weapons/fd_dagger", Variants = [1], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_sword", Variants = [2], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_greatsword", Variants = [4], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_spear", Variants = [5], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_billhook", Variants = [6], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_two_handed_hammer", Variants = [7], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_military_pick", Variants = [8], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_hand_axe", Variants = [9, 10], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_hammer", Variants = [13], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_flail", Variants = [15], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_greataxe", Variants = [19], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_longaxe", Variants = [25, 26], Kind = "regular" },
		{ Script = "scripts/items/weapons/fd_polehammer", Variants = [27], Kind = "regular" }
	],
	AllScripts = [],
	RegularScripts = [],
	NamedScripts = [],
	BossScripts = [],
	// Номер спрайта dp_weapon_NNN (integer) -> полный путь скрипта оружия этого варианта.
	ScriptByVariant = {}
};

local weaponConfig = ::FromTheDeep.Config.Weapons;

foreach (entry in weaponConfig.Items)
{
	weaponConfig.AllScripts.push(entry.Script);
	foreach (variant in entry.Variants)
	{
		weaponConfig.ScriptByVariant[variant] <- entry.Script;
	}

	if (entry.Kind == "regular")
	{
		weaponConfig.RegularScripts.push(entry.Script);
	}
	else if (entry.Kind == "named")
	{
		weaponConfig.NamedScripts.push(entry.Script);
	}
	else if (entry.Kind == "boss")
	{
		weaponConfig.BossScripts.push(entry.Script);
	}
}
