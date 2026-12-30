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
	// Номер спрайта шлема dp_helmet_NNN для каждого боссового доспеха (скрипт шлема подключается в фазе 04).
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
