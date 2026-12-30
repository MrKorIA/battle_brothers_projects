this.fd_cheek_guard_nasal_helmet <- this.inherit("scripts/items/helmets/helmet", {
	m = {},
	function create()
	{
		this.helmet.create();
		this.m.ID = "armor.head.fd_cheek_guard_nasal_helmet";
		this.m.Name = "Шлем с нащёчниками и наносником";
		this.m.Description = "Шлем с усиленными нащёчниками и длинным наносником, защищающим переносицу. Чуть тяжелее и надёжнее обычного шлема с нащёчниками.";
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = true;
		this.m.HideHair = true;
		this.m.HideBeard = false;
		this.m.ReplaceSprite = true;
		local variants = [10, 11];
		this.m.Variant = variants[this.Math.rand(0, variants.len() - 1)];
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorChainmailImpact;
		this.m.InventorySound = this.Const.Sound.ArmorChainmailImpact;
		// \\TODO [BALANCE] Характеристики шлема фазы 04: стартовые значения от ванильной основы, окончательная настройка в фазе 61.
		this.m.Value = 690;
		this.m.Condition = 158;
		this.m.ConditionMax = 158;
		this.m.StaminaModifier = -10;
		this.m.Vision = -1;
	}

	function updateVariant()
	{
		local variant = this.m.Variant < 10 ? "00" + this.m.Variant : (this.m.Variant < 100 ? "0" + this.m.Variant : "" + this.m.Variant);
		this.m.Sprite = "dp_helmet_" + variant;
		this.m.SpriteDamaged = "dp_helmet_" + variant + "_damaged";
		this.m.SpriteCorpse = "dp_helmet_" + variant + "_dead";
		this.m.IconLarge = "";
		this.m.Icon = "helmets/dp_inventory_helmet_" + variant + ".png";
	}

});
