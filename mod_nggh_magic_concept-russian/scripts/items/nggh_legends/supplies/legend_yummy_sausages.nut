this.legend_yummy_sausages <- ::inherit("scripts/items/supplies/food_item", {
	m = {},
	function create()
	{
		this.food_item.create();
		this.m.ID = "supplies.legend_yummy_sausages";
		this.m.Name = "Вкусные колбаски";
		this.m.Description = "Провизия. Эти колбаски выглядят очень аппетитно! Если оставить их в запасах отряда, они постепенно будут расходоваться как провизия.";
		this.m.Icon = "supplies/legend_yummy_sausages.png";
		this.m.Value = 50;
		this.m.Amount = 30.0;
		this.m.GoodForDays = 8;
		this.m.IsUndesirable = false;
	}
});
