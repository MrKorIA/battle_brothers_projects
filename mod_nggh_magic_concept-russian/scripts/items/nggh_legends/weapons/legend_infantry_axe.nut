this.legend_infantry_axe <- this.inherit("scripts/items/weapons/weapon", {
	m = {},
	function create()
	{
		this.weapon.create();
		this.m.ID = "weapon.legend_infantry_axe";
		this.m.Name = "Пехотный топор";
		this.m.Description = "Длинный двуручный топор, которым пехотинцы пользовались в войнах дворянских домов.";
		this.m.IconLarge = "weapons/melee/legend_footman_axe_01.png";
		this.m.Icon = "weapons/melee/legend_footman_axe_01_70x70.png";
		this.m.Categories = "Топор";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.IsAgainstShields = true;
		this.m.IsAoE = false;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_legend_footman_axe_01";
		this.m.Value = 1950;
		this.m.ShieldDamage = 24;
		this.m.Condition = 64.0;
		this.m.ConditionMax = 64.0;
		this.m.StaminaModifier = -14;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 70;
		this.m.ArmorDamageMult = 1.25;
		this.m.DirectDamageMult = 0.4;
		this.m.ChanceToHitHead = 0;
	}

	function onEquip()
	{

		this.weapon.onEquip();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/chop", function (_skill) {
			_skill.m.IsHack = true;
		}.bindenv(this));
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/actives/legend_haftstrike");
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/actives/split_shield", function (_skill) {
			_skill.setApplyAxeMastery(true);
			_skill.m.ActionPointCost = 4;
			_skill.setFatigueCost(_skill.getFatigueCostRaw() + 5);
		}.bindenv(this));
	}

});
