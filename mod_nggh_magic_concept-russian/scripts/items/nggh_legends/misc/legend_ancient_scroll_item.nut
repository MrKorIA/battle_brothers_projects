this.legend_ancient_scroll_item <- this.inherit("scripts/items/item", {
	m = {},
	function create() {
		this.item.create();
		this.m.ID = "misc.legend_ancient_scroll";
		this.m.Name = "Древний свиток";
		this.m.Description = "Обрывок свитка с редкими знаниями. Ценен для коллекционеров и историков.";
		this.m.Icon = "trade/scroll.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.IsDroppedAsLoot = true;
		this.m.IsUsable = false;
		this.m.Value = 5000;
	}
});
