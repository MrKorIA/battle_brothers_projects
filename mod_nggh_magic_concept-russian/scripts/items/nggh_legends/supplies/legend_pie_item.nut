this.legend_pie_item <- ::inherit("scripts/items/supplies/food_item", {
	m = {},
	function create()
	{
		this.food_item.create();
		this.m.ID = "supplies.legend_pie";
		this.m.Name = "Пирог";
		this.m.Description = "Большой пирог из свежих ингредиентов. Если оставить его в запасах отряда, он будет использован как провизия.";
		this.m.Icon = "supplies/legend_pie.png";
		this.m.Value = 250;
		this.m.GoodForDays = 11;
		this.m.Amount = 40.0;
		this.m.IsAllowedInBag = true;
		this.m.IsDroppedAsLoot = true;
		this.m.SlotType = ::Const.ItemSlot.Bag;
	}
});
