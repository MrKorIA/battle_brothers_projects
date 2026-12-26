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
		::LocationMaps.CampChoiceOptions = ::LocationMaps.getCampFactionChoices();
		::LocationMaps.CampChoiceMapItem = this;

		::World.State.getMenuStack().popAll(true);

		if (::LocationMaps.CampChoiceOptions.len() == 0)
		{
			::LocationMaps.CampChoiceMapItem = null;
			::World.Events.fire("event.location_map_fake");
			return true;
		}

		if (!::World.Events.fire("event.location_map_camp_choose") && ::LocationMaps.CampChoiceMapItem != null)
		{
			::World.Assets.getStash().add(::LocationMaps.CampChoiceMapItem);
			::LocationMaps.CampChoiceMapItem = null;
		}

		return true;
	}
});
