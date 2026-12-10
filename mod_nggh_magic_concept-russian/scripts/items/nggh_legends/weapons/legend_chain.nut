this.legend_chain <- ::inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_chain";
		this.m.Name = "Цепь";
		this.m.Description = "Отрезок переплетённых металлических звеньев. Как оружие неудобна и довольно непредсказуема, но её можно раскручивать, наносить удары в обход щита и притягивать врагов.";
		this.m.IconLarge = "weapons/melee/legend_chain_01.png";
		this.m.Icon = "weapons/melee/legend_chain_01_70x70.png";
		this.m.Categories = "Кистень, двуручное";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded | ::Const.Items.ItemType.Cultist;
		this.m.ItemProperty = ::Const.Items.Property.IgnoresShieldwall;
		this.m.IsAgainstShields = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_chain_01";
		this.m.Value = 400;
		this.m.ShieldDamage = 0;
		this.m.Condition = 48.0;
		this.m.ConditionMax = 48.0;
		this.m.StaminaModifier = -12;
		this.m.RangeMin = 1;
		this.m.RangeMax = 3;
		this.m.RangeIdeal = 1;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 45;
		this.m.ArmorDamageMult = 0.3;
		this.m.DirectDamageMult = 0.2;
		this.m.ChanceToHitHead = 10;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/flail");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/thresh");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/hook");
	}
});
