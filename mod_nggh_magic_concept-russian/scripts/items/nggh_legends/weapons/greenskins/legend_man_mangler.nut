this.legend_man_mangler <- ::inherit("scripts/items/weapons/weapon", {
	m = { StunChance = 0 },
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_man_mangler";
		this.m.Name = "Человекодробилка";
		this.m.Description = "Массивный, грубо заточенный кусок металла, компенсирующий небольшую длину чудовищным весом. Обычный человек не сможет эффективно им пользоваться.";
		this.m.IconLarge = "weapons/melee/legend_man_mangler_01.png";
		this.m.Icon = "weapons/melee/legend_man_mangler_01_70x70.png";
		this.m.Categories = "Меч, двуручное";
		this.m.SlotType = ::Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = ::Const.ItemSlot.Offhand;
		this.m.ItemType = ::Const.Items.ItemType.Weapon | ::Const.Items.ItemType.MeleeWeapon | ::Const.Items.ItemType.TwoHanded;
		this.m.IsDoubleGrippable = false;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_man_mangler_01";
		this.m.Value = 1600;
		this.m.ShieldDamage = 32;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -26;
		this.m.RegularDamage = 60;
		this.m.RegularDamageMax = 95;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.35;
		this.m.ChanceToHitHead = 5;
		this.m.FatigueOnSkillUse = 5;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/overhead_strike", function (_skill) {
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
			_skill.setStunChance(this.m.StunChance);
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/slash", function (_skill) {
			_skill.m.DirectDamageMult = this.m.DirectDamageMult;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/split_shield", function (_skill) {
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 5);
		}.bindenv(this));
	}
});
