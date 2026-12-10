this.legend_mystic_staff <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_mystic_staff";
		this.m.Name = "Мистический посох";
		this.m.Description = "Прочный посох с хрустальным шаром в навершии, который загадочным образом улавливает свет.";
		this.m.IconLarge = "weapons/melee/legend_staff_03.png";
		this.m.Icon = "weapons/melee/legend_staff_03_70x70.png";
		this.m.Categories = "Древковое оружие/посох/магический посох, двуручное";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_staff_03";
		this.m.Value = 1000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 100.0;
		this.m.ConditionMax = 100.0;
		this.m.StaminaModifier = -4;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 40;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 0.3;
		this.m.DirectDamageMult = 0.4;
		this.m.DirectDamageAdd = -0.1;
	}

	function onEquip()
	{
		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/bash", function (_skill) {
			_skill.m.Icon = "skills/staff_bash_mystic.png";
			_skill.m.IconDisabled = "skills/staff_bash_mystic_bw.png";
			_skill.m.IsStaffBash = true;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/knock_out", function (_skill) {
			_skill.m.Icon = "skills/staff_knock_out_mystic.png";
			_skill.m.IconDisabled = "skills/staff_knock_out_mystic_bw.png";
			_skill.m.IsStaffKnockOut = true;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/actives/legend_staff_riposte_skill");
	}

});

