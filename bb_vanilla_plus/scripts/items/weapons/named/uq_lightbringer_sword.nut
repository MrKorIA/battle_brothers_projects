this.uq_lightbringer_sword <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.lightbringer_sword";
		this.m.Name = "Кара древних богов (именная)";
		this.m.Description = "По тусклому лезвию пробегают пурпурные и оранжевые огоньки, словно в нём заключён сам закат. На ощупь меч одновременно обжигает и студит. Создан ли он волшебством или искусством кузнеца — в нём таится великая сила, готовая вырваться при первом взмахе.";
		this.m.Categories = "Меч, одноручное";
		this.m.IconLarge = "uq_sword_legendary_01.png";
		this.m.Icon = "uq_sword_legendary_01_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded | this.Const.Items.ItemType.Legendary;
		this.m.IsDoubleGrippable = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_sword_legendary_01";
		this.m.Condition = 90.0;
		this.m.ConditionMax = 90.0;
		this.m.StaminaModifier = -8;
		this.m.Value = 20000;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 55;
		this.m.ArmorDamageMult = 0.9;
		this.m.DirectDamageMult = 0.2;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local result = this.weapon.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Наносит дополнительно [color=" + this.Const.UI.Color.DamageValue + "]10[/color]–[color=" + this.Const.UI.Color.DamageValue + "]20[/color] урона, игнорирующего броню, максимум трём целям"
		});
		return result;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/slash_lightning"));
		this.addSkill(this.new("scripts/skills/actives/riposte"));
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
	}

});

