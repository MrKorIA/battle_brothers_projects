this.location_map_legendary_item <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.location_map_legendary";
		this.m.Name = ::LocationMaps.Text.Legendary.Name;
		this.m.Icon = "misc/map_legendary.png";
		this.m.Description = ::LocationMaps.Text.Legendary.Description;
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsUsable = true;
		this.m.Value = 1000;
	}

	function onUse( _actor, _item = null )
	{
		local location = ::LocationMaps.rollLocation(::LocationMaps.getLegendaryCandidates());

		if (location == null)
		{
			::World.State.getMenuStack().popAll(true);
			::World.Events.fire("event.location_map_fake");
			return true;
		}

		::LocationMaps.revealLocation(location);
		this.Sound.play("sounds/scribble.wav", this.Const.Sound.Volume.Inventory);
		return true;
	}
});
