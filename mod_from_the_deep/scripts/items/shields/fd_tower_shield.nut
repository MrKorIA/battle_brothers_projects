this.fd_tower_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.fd_tower_shield";
		this.m.Name = "Башенный щит";
		this.m.Description = "Длинный башенный щит в железной окантовке, закрывающий бойца от плеча до колена. Особенно хорош против стрел и болтов, но громоздок в ближней схватке.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variant = 8;
		this.updateVariant();
		// \\TODO [BALANCE] Защита, прочность, выносливость и стоимость щита фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 240;
		this.m.MeleeDefense = 16;
		this.m.RangedDefense = 28;
		this.m.StaminaModifier = -19;
		this.m.Condition = 58;
		this.m.ConditionMax = 58;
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
