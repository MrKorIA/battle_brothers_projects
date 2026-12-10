this.legend_redback_poison_gland_item <- ::inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.legend_redback_poison_gland";
		this.m.Name = "Ядовитая железа красноспинного паука";
		this.m.Description = "Ядовитая железа красноспинного паука. Не стоит держать её рядом с едой или питьём.";
		this.m.Icon = "misc/inventory_redback_poison.png";
		this.m.SlotType = ::Const.ItemSlot.None;
		this.m.ItemType = ::Const.Items.ItemType.Misc | ::Const.Items.ItemType.Crafting;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 2500;
	}

	function playInventorySound( _eventType )
	{
		::Sound.play("sounds/combat/armor_leather_impact_03.wav", ::Const.Sound.Volume.Inventory);
	}
});
