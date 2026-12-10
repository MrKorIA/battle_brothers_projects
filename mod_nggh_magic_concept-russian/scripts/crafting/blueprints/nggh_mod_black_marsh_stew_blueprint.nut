this.nggh_mod_black_marsh_stew_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.Cost = 40;
		this.m.ID = "blueprint.black_marsh_stew";
		this.m.PreviewCraftable = ::new("scripts/items/supplies/black_marsh_stew_item");
		this.init([
			{
				Script = "scripts/items/supplies/ground_grains_item",
				Num = 1,
			},
		]);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/supplies/black_marsh_stew_item"));
	}
	
	function isQualified()
	{
		if (!this.isCraftable())
			return false;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (bro.getSkills().hasSkill("spells.hex"))
				return true;
		}
		return false;
	}

});

