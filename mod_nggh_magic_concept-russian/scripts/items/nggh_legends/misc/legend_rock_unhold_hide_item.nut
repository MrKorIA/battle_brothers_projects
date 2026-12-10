this.legend_rock_unhold_hide_item <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.legend_rock_unhold_hide";
		this.m.Name = "Шкура каменного тролля";
		this.m.Description = "Толстая шкура тролля сочетает лучшие свойства кожи и камня: она гибкая, но почти неразрушимая.";
		this.m.Icon = "misc/inventory_rock_unhold_hide.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Misc | this.Const.Items.ItemType.Crafting;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 3500;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/combat/armor_leather_impact_03.wav", this.Const.Sound.Volume.Inventory);
	}

});

