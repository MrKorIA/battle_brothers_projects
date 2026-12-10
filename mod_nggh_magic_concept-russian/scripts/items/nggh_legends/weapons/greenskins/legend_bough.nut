this.legend_bough <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_bough";
		this.m.Name = "Древесный ствол";
		this.m.Description = "Почти целое вырванное с корнем дерево, наугад укреплённое торчащими железными заклёпками. Слишком тяжёлое, чтобы обычный человек мог эффективно им пользоваться.";
		this.m.IconLarge = "weapons/melee/legend_bough_01.png";
		this.m.Icon = "weapons/melee/legend_bough_01_70x70.png";
		this.m.Categories = "Булава";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAoE = true;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_bough_01";
		this.m.Value = 1600;
		this.m.ShieldDamage = 32;
		this.m.Condition = 68.0;
		this.m.ConditionMax = 68.0;
		this.m.StaminaModifier = -32;
		this.m.RegularDamage = 80;
		this.m.RegularDamageMax = 110;
		this.m.ArmorDamageMult = 1.35;
		this.m.DirectDamageMult = 0.5;
		this.m.ChanceToHitHead = 0;
		this.m.FatigueOnSkillUse = 5;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/cudgel_skill");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/strike_down_skill");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/split_shield", function (_skill) {
			_skill.m.IsHammer = true;
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 10); // 10 because 2h weapons should get +5 on split shield (see 2h mace), and then +5 because of being orc weapon.
		}.bindenv(this));
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
	}

});
