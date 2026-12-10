this.legend_limb_lopper <- ::inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_limb_lopper";
		this.m.Name = "Рубитель конечностей";
		this.m.Description = "Огромное рубящее оружие из нескольких наложенных друг на друга грубых лезвий, вбитых в древесный ствол. Слишком тяжёлое, чтобы обычный человек мог эффективно им пользоваться.";
		this.m.IconLarge = "weapons/melee/legend_limb_lopper_01.png";
		this.m.Icon = "weapons/melee/legend_limb_lopper_01_70x70.png";
		this.m.Categories = "Тесак, двуручное";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsDoubleGrippable = false;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_limb_lopper_01";
		this.m.Value = 1600;
		this.m.ShieldDamage = 32;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -26;
		this.m.RegularDamage = 70;
		this.m.RegularDamageMax = 90;
		this.m.ArmorDamageMult = 1.3;
		this.m.DirectDamageMult = 0.25;
		this.m.FatigueOnSkillUse = 5;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/cleave");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/actives/legend_harvest_skill");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/decapitate");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/split_shield", function (_skill) {
			_skill.setApplyAxeMastery(true);
			_skill.setFatigueCost(::Math.round(_skill.getFatigueCostRaw() + 10));
		}.bindenv(this));
	}
});
