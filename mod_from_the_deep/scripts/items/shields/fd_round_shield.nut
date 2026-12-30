this.fd_round_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.fd_round_shield";
		this.m.Name = "Круглый щит";
		this.m.Description = "Крепкий круглый щит из дубовых досок с толстой железной окантовкой и умбоном. Чуть тяжелее обычного деревянного щита, но лучше держит удар.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		local variants = [1, 2, 3, 4];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		// \\TODO [BALANCE] Защита, прочность, выносливость и стоимость щита фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 120;
		this.m.MeleeDefense = 16;
		this.m.RangedDefense = 16;
		this.m.StaminaModifier = -12;
		this.m.Condition = 28;
		this.m.ConditionMax = 28;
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
