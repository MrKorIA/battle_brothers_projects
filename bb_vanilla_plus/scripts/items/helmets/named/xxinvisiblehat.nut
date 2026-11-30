this.xxinvisiblehat <- this.inherit("scripts/items/helmets/named/named_helmet", {
	m = {},
	function create()
	{
		this.named_helmet.create();
		this.m.ID = "armor.head.xxinvisiblehat";
		this.m.Name = "Невидимый капюшон";
		this.m.Description = "Это прозрачный капюшон, созданный с помощью древней магии.";
		this.m.ShowOnCharacter = false;
		this.m.HideHair = false;
		this.m.HideBeard = false;
		this.m.Icon = "helmets/inventory_xxinvihat.png";
		this.m.ImpactSound = this.Const.Sound.ArmorLeatherImpact;
		this.m.InventorySound = this.Const.Sound.JesterImpact;
		this.m.Value = 5000;
		this.m.Condition = 150;
		this.m.ConditionMax = 150;
		this.m.StaminaModifier = 0;
		this.m.UseRandomName = false;
		this.xxnameditem();
	}

	function updateVariant()
	{
	}

	function xxnameditem()
	{
		this.m.Condition = this.Math.rand(150, 300);
		this.m.ConditionMax = this.m.Condition;
	}

});

