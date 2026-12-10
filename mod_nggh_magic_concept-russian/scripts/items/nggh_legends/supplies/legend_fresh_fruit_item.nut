this.legend_fresh_fruit_item <- this.inherit("scripts/items/supplies/food_item", {
	m = {},
	function create()
	{
		this.food_item.create();
		this.m.ID = "supplies.legend_fresh_fruit";
		this.m.Name = "Свежие фрукты";
		this.m.Description = "Провизия. Свежесобранные фрукты очень вкусны, но долго не хранятся. Их можно съесть в бою, чтобы восстанавливать здоровье и выносливость в течение десяти ходов — до 1 единицы в зависимости от оставшегося количества. Если оставить их в запасах отряда, они постепенно будут расходоваться как провизия.";
		this.m.Icon = "supplies/legend_fresh_fruit.png";
		this.m.Value = 20;
		this.m.Amount = 15.0;
		this.m.GoodForDays = 2;
		this.m.IsUndesirable = false;
	}

	function getBuyPrice()
	{
		if (this.m.IsSold)
		{
			return this.getSellPrice();
		}

		if (("State" in this.World) && this.World.State != null && this.World.State.getCurrentTown() != null)
		{
			return this.Math.max(this.getSellPrice(), this.Math.ceil(this.getValue() * this.getPriceMult() * this.World.State.getCurrentTown().getFoodPriceMult() * this.World.State.getCurrentTown().getBuyPriceMult()));
		}

		return this.item.getBuyPrice();
	}

	function getSellPrice()
	{
		if (this.m.IsBought)
		{
			return this.getBuyPrice();
		}

		if (("State" in this.World) && this.World.State != null && this.World.State.getCurrentTown() != null)
		{
			return this.Math.floor(this.getValue() * this.World.State.getCurrentTown().getFoodPriceMult() * this.World.State.getCurrentTown().getSellPriceMult());
		}

		return this.item.getSellPrice();
	}

});
