this.location_map_camp_item <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.location_map_camp";
		this.m.Name = ::LocationMaps.Text.Camp.Name;
		this.m.Icon = "misc/map_camp.png";
		this.m.Description = ::LocationMaps.Text.Camp.Description;
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsUsable = true;
		this.m.Value = 500;
	}

	function onUse( _actor, _item = null )
	{
		local location = ::LocationMaps.rollLocation(::LocationMaps.getCampCandidates());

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
