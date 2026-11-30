this.uq_xxshuriken <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function isAmountShown()
	{
		return true;
	}

	function getAmountString()
	{
		return this.m.Ammo + "/" + this.m.AmmoMax;
	}

	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxshuriken";
		this.m.Name = "Shuriken (Named)";
		this.m.Description = "Shuriken is a throwing weapon used by the warriors of the East. The damage to armor is weak, but it is very light and can be thrown multiple times.";
		this.m.Categories = "Dagger/Throwing, One-Handed";
		this.m.IconLarge = "uq_xx_weapon_12.png";
		this.m.Icon = "uq_xx_weapon_12_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Ammo | this.Const.Items.ItemType.Defensive;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_12";
		this.m.Value = 300;
		this.m.Ammo = 20;
		this.m.AmmoMax = 20;
		this.m.RangeMin = 1;
		this.m.RangeMax = 4;
		this.m.RangeIdeal = 4;
		this.m.StaminaModifier = 0;
		this.m.RegularDamage = 5;
		this.m.RegularDamageMax = 100;
		this.m.ArmorDamageMult = 0.5;
		this.m.DirectDamageMult = 0.2;
		this.m.ShieldDamage = 0;
		this.m.ChanceToHitHead = 5;
		this.m.IsDroppedAsLoot = true;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "When the left hand is empty: When hitting, inflicts an \'Overwhelming\' debuff on the target."
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_shurikenaa_skill"));
	}

	function setAmmo( _a )
	{
		this.weapon.setAmmo(_a);

		if (this.m.Ammo > 0)
		{
			this.m.ShowArmamentIcon = true;
		}
		else
		{
			this.m.ShowArmamentIcon = false;
		}

		this.updateAppearance();
	}

	function onDamageDealt( _target, _skill, _hitInfo )
	{
		this.weapon.onDamageDealt(_target, _skill, _hitInfo);
		if (!_target.isAlive() || _target.isDying())
		{
			return;
		}
		if (_skill.getID() == "actives.stab")
		{
			local offh = this.getContainer().getActor().getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
			if (offh == null)
			{
				_target.getSkills().add(this.new("scripts/skills/effects/overwhelmed_effect"));
			}
		}
	}

});

