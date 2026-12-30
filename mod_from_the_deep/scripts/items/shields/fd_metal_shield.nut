this.fd_metal_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.fd_metal_shield";
		this.m.Name = "Металлический щит";
		this.m.Description = "Кованый металлический щит с гранёной поверхностью и железным умбоном. Тяжёлый для носителя, но прочно защищает и в стене щитов, и в дуэли.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.SoundOnHit = this.Const.Sound.ShieldHitMetal;
		this.m.Variant = 6;
		this.updateVariant();
		// \\TODO [BALANCE] Защита, прочность, выносливость и стоимость щита фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 300;
		this.m.MeleeDefense = 20;
		this.m.RangedDefense = 20;
		this.m.StaminaModifier = -21;
		this.m.Condition = 70;
		this.m.ConditionMax = 70;
	}

	function updateVariant()
	{
		local variant = this.m.Variant < 10 ? "00" + this.m.Variant : (this.m.Variant < 100 ? "0" + this.m.Variant : "" + this.m.Variant);
		this.m.Sprite = "dp_shield_" + variant;
		this.m.SpriteDamaged = "dp_shield_" + variant + "_damaged";
		this.m.ShieldDecal = "dp_shield_" + variant + "_destroyed";
		this.m.IconLarge = "shields/dp_inventory_shield_" + variant + ".png";
		this.m.Icon = "shields/dp_icon_shield_" + variant + ".png";
	}

	function onEquip()
	{
		this.shield.onEquip();
		this.addSkill(this.new("scripts/skills/actives/shieldwall"));
		this.addSkill(this.new("scripts/skills/actives/knock_back"));
	}

});
