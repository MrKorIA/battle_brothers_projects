this.uq_xxmagicstaff <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},
	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.xxmagicstaff";
		this.m.Name = "Магический посох (именной)";
		this.m.Description = "Деревянный посох, наделённый таинственной силой. В руках чародея он становится ещё мощнее.";
		this.m.Categories = "Булава, двуручное";
		this.m.IconLarge = "uq_xx_weapon_14.png";
		this.m.Icon = "uq_xx_weapon_14_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.BlockedSlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.TwoHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowQuiver = false;
		this.m.ShowArmamentIcon = true;
		this.m.ArmamentIcon = "icon_xx_weapon_14";
		this.m.Value = 3000;
		this.m.ShieldDamage = 0;
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.m.StaminaModifier = -5;
		this.m.RegularDamage = 70;
		this.m.RegularDamageMax = 90;
		this.m.ArmorDamageMult = 1.5;
		this.m.DirectDamageMult = 0.6;
		this.randomizeValues();
	}

	function onEquip()
	{
		this.named_weapon.onEquip();
		local sk = this.new("scripts/skills/actives/xxitem_magicstaffaa_skill");
		sk.m.DirectDamageMult = 0.6;
		sk.m.ActionPointCost = 6;
		this.addSkill(sk);
		sk = this.new("scripts/skills/actives/knock_out");
		sk.m.DirectDamageMult = 0.6;
		sk.m.ActionPointCost = 6;
		this.addSkill(sk);
	}

	function onUpdateProperties( _properties )
	{
		this.weapon.onUpdateProperties(_properties);
		local gg = this.getContainer().getActor().getCurrentProperties().getBravery();
		if (gg >= 80)
		{
			_properties.DamageRegularMax += this.Math.min(gg * 0.5, 60);
		}
		_properties.MeleeSkill += 10;
	}

	function getTooltip()
	{
		local ret = this.weapon.getTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "При решимости 80 или выше: максимальный урон увеличивается на 50% от текущей решимости (максимум +60)"
		});
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=" + this.Const.UI.Color.PositiveValue + "]+10[/color] к навыку ближнего боя"
		});
		return ret;
	}

});

