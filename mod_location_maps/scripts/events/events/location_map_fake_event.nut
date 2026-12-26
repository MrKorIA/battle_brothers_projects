this.location_map_fake_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.location_map_fake";
		this.m.Title = ::LocationMaps.Text.FakeEvent.Title;
		this.m.Screens.push({
			ID = "A",
			Text = ::LocationMaps.Text.FakeEvent.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = ::LocationMaps.Text.FakeEvent.Option,
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
			}
		});
	}
});
