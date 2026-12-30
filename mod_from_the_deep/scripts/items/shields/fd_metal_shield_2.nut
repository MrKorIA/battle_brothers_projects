this.fd_metal_shield_2 <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.fd_metal_shield_2";
		this.m.Name = "Металлический щит";
		this.m.Description = "Металлический щит с синим полем и золотым узором, выкованный в мастерских клановой гвардии. Толстый стальной лист делает его чуть прочнее обычного металлического щита — и немного тяжелее.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.SoundOnHit = this.Const.Sound.ShieldHitMetal;
		this.m.Variant = 7;
		this.updateVariant();
		// \\TODO [BALANCE] Защита, прочность, выносливость и стоимость щита фазы 04, окончательная настройка в фазе 61.
		this.m.Value = 320;
		this.m.MeleeDefense = 20;
		this.m.RangedDefense = 21;
		this.m.StaminaModifier = -22;
		this.m.Condition = 74;
		this.m.ConditionMax = 74;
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
