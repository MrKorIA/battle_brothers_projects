this.location_map_camp_choose_event <- this.inherit("scripts/events/event", {
	m = {
		ChosenLocation = null,
		MapOpened = false
	},
	function create()
	{
		this.m.ID = "event.location_map_camp_choose";
		this.m.Title = ::LocationMaps.Text.CampChoose.Title;
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = ::LocationMaps.Text.CampChoose.Text,
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start( _event )
			{
				_event.m.MapOpened = true;
			}
		});
	}

	function onPrepare()
	{
		this.m.Title = ::LocationMaps.Text.CampChoose.Title;
		this.m.ChosenLocation = null;
		local options = [];

		foreach (choice in ::LocationMaps.CampChoiceOptions)
		{
			options.push({
				Text = choice.Label + " (" + choice.Candidates.len() + ")",
				Candidates = choice.Candidates,
				function getResult( _event )
				{
					local location = ::LocationMaps.rollLocation(this.Candidates);
					if (location != null)
						_event.m.ChosenLocation = location;
					return 0;
				}
			});
		}

		options.push({
			Text = ::LocationMaps.Text.CampChoose.Cancel,
			function getResult( _event )
			{
				_event.m.ChosenLocation = null;
				return 0;
			}
		});

		this.m.Screens[0].Options = options;
	}

	function onClear()
	{
		if (!this.m.MapOpened)
			return;

		this.m.MapOpened = false;

		if (this.m.ChosenLocation != null)
		{
			local location = this.m.ChosenLocation;
			this.m.ChosenLocation = null;
			::LocationMaps.CampChoiceMapItem = null;
			::LocationMaps.revealLocation(location);
			this.Sound.play("sounds/scribble.wav", this.Const.Sound.Volume.Inventory);
		}
		else if (::LocationMaps.CampChoiceMapItem != null)
		{
			::World.Assets.getStash().add(::LocationMaps.CampChoiceMapItem);
			::LocationMaps.CampChoiceMapItem = null;
		}
	}
});
