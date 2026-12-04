this.uq_xxruneblade <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxruneblade";
		this.m.Name = "Рунная глефа (именная)";
		this.m.Description = "Оружие с клинком, покрытым магическими рунами.";
		this.m.Categories = "Тесак, двуручное";
		this.m.IconLarge = "uq_xx_weapon_06.png";
		this.m.Icon = "uq_xx_weapon_06_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_06";
		this.m.Value = 5000;
		this.m.Condition = 80;
		this.m.ConditionMax = 80;
		this.m.StaminaModifier = -10;
		this.m.RangeMin = 1;
		this.m.RangeMax = 2;
		this.m.RangeIdeal = 2;
		this.m.RegularDamage = 50;
		this.m.RegularDamageMax = 80;
		this.m.ArmorDamageMult = 1.4;
		this.m.DirectDamageMult = 0.3;
		this.randomizeValues();
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Бонус к максимальному урону: защита в дальнем бою × 1 (максимум +100)"
		});
		return ret;
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local ww = this.new("scripts/skills/actives/cleave");
		ww.m.FatigueCost = 15;
		ww.m.MaxRange = 2;
		ww.m.ActionPointCost = 6;
		ww.m.DirectDamageMult = 0.3;
		ww.m.SoundOnUse = [
			"sounds/combat/strike_01.wav",
			"sounds/combat/strike_02.wav",
			"sounds/combat/strike_03.wav"
		];
		ww.m.SoundOnHit = [
			"sounds/combat/strike_hit_01.wav",
			"sounds/combat/strike_hit_02.wav",
			"sounds/combat/strike_hit_03.wav"
		];
		this.addSkill(ww);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		local gg = this.getContainer().getActor().getBaseProperties().RangedDefense * 1;
		if (gg >= 1)
		{
			_properties.DamageRegularMax += this.Math.min(gg, 100);
		}
	}

});

