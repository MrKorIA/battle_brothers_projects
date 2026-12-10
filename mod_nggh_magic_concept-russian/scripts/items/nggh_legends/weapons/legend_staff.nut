this.legend_staff <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_staff";
		this.m.Name = "Посох";
		this.m.Description = "Прочный посох, хороший и для ходьбы, и для того, чтобы огреть противника.";
		this.m.IconLarge = "weapons/melee/legend_staff_01.png";
		this.m.Icon = "weapons/melee/legend_staff_01_70x70.png";
		this.m.Categories = "Древковое оружие/посох, двуручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_staff_01";
		this.m.Value = 50;
		this.m.ShieldDamage = 0;
		this.m.Condition = 40.0;
		this.m.ConditionMax = 40.0;
		this.m.StaminaModifier = -4;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 20;
		this.m.RegularDamageMax = 30;
		this.m.ArmorDamageMult = 0.3;
		this.m.DirectDamageMult = 0.4;
		this.m.DirectDamageAdd = -0.1;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/bash", function (_skill) {
			_skill.m.IsStaffBash = true;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/knock_out", function (_skill) {
			_skill.m.IsStaffKnockOut = true;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/actives/legend_staff_riposte_skill");
	}

});

