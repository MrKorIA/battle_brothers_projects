this.fd_tower_shield_2 <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.fd_tower_shield_2";
		this.m.Name = "Башенный щит";
		this.m.Description = "Башенный щит с синей полосой и золотой геометрической росписью для щитоносцев клановой гвардии. Чуть тяжелее и прочнее стандартного башенного щита.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.Variant = 9;
		this.updateVariant();
		// \\TODO [BALANCE] Защита, прочность, выносливость и стоимость щита фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 260;
		this.m.MeleeDefense = 17;
		this.m.RangedDefense = 29;
		this.m.StaminaModifier = -20;
		this.m.Condition = 62;
		this.m.ConditionMax = 62;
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
