this.legend_witch_leader_hair_item <- ::inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.legend_witch_leader_hair";
		this.m.Name = "Волосы ведьмы-старейшины";
		this.m.Description = "Длинные ломкие пряди светящихся волос ведьмы-старейшины. Говорят, её волосы обладают мощными свойствами при создании зелий и эликсиров.";
		this.m.Icon = "misc/inventory_hexe_leader_hair.png";
		this.m.SlotType = ::Const.ItemSlot.None;
		this.m.ItemType = ::Const.Items.ItemType.Misc | ::Const.Items.ItemType.Crafting;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 5000;
	}

	function playInventorySound( _eventType )
	{
		::Sound.play("sounds/cloth_01.wav", ::Const.Sound.Volume.Inventory);
	}
});
