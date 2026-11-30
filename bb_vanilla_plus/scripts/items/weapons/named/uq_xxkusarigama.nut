this.uq_xxkusarigama <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxkusarigama";
		this.m.Name = "Kusarigama (Named)";
		this.m.Description = "It is a weapon for self-defense that has been modified from agricultural equipment. It is difficult to handle, but very powerful when used by professionals.";
		this.m.Categories = "Cleaver/Flail, Two-Handed";
		this.m.IconLarge = "uq_xx_weapon_17.png";
		this.m.Icon = "uq_xx_weapon_17_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_17";
		this.m.Value = 2000;
		this.m.Condition = 70.0;
		this.m.ConditionMax = 70.0;
		this.m.StaminaModifier = -12;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 100;
		this.m.ArmorDamageMult = 1.0;
		this.m.DirectDamageMult = 0.2;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "On Hit: 15% chance to inflict 150 Pain (non-lethal, counts as bleeding)"
		});
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=" + this.Const.UI.Color.PositiveValue + "]+30%[/color] Experience Gain"
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local ttt = this.new("scripts/skills/actives/flail_skill");
		ttt.m.ActionPointCost = 6;
		ttt.m.FatigueCost = 22;
		ttt.m.MaxRange = 2;
		ttt.m.DirectDamageMult = 0.2;
		this.addSkill(ttt);
		ttt = this.new("scripts/skills/actives/decapitate");
		ttt.m.ID = "actives.xxkusarigama";
		ttt.m.ActionPointCost = 6;
		ttt.m.FatigueCost = 15;
		ttt.m.DirectDamageMult = 0.5;
		this.addSkill(ttt);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		_properties.XPGainMult *= 1.3;
	}

	function onDamageDealt( _target, _skill, _hitInfo )
	{
		this.weapon.onDamageDealt(_target, _skill, _hitInfo);
		if (!_target.isAlive() || _target.isDying())
		{
			return;
		}
		if (_skill.getID() == "actives.flail" || _skill.getID() == "actives.xxkusarigama")
		{
			if (this.Math.rand(1, 100) <= 15)
			{
				local dmg = this.new("scripts/skills/effects/ai_pain_effect");
				dmg.setDamage(150);
				_target.getSkills().add(dmg);
			}
		}
	}

});

