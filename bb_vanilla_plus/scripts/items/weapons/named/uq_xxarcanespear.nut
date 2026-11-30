this.uq_xxarcanespear <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxarcanespear";
		this.m.Name = "Arcane Staff (Named)";
		this.m.Description = "A ranged weapon of mass destruction that easily destroys armor. It has very low durability and wears down quickly.";
		this.m.Categories = "Weapon, Two-Handed";
		this.m.IconLarge = "uq_xx_weapon_15.png";
		this.m.Icon = "uq_xx_weapon_15_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_15";
		this.m.Value = 12000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 25;
		this.m.ConditionMax = 25;
		this.m.StaminaModifier = -15;
		this.m.RangeMin = 1;
		this.m.RangeMax = 4;
		this.m.RangeIdeal = 4;
		this.m.RegularDamage = 10;
		this.m.RegularDamageMax = 50;
		this.m.ArmorDamageMult = 2.4;
		this.m.DirectDamageMult = 0.4;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_arcanespearaa_skill"));
	}

	function onUse( _skill )
	{
		if (this.getContainer().getActor().isPlayerControlled() && _skill.getID() == "actives.aoe_a" && this.m.ConditionMax > 1)
		{
			this.lowerCondition(3);
		}
	}

	function onDamageDealt( _target, _skill, _hitInfo )
	{
	}

});

