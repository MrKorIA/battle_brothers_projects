this.nggh_mod_mysterious_herbs_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.mysterious_herbs";
		this.m.PreviewCraftable = ::new("scripts/items/misc/mysterious_herbs_item");
		this.m.Cost = 100;
		local ingredients = [
			{
				Script = "scripts/items/supplies/roots_and_berries_item",
				Num = 1
			},
			{
				Script = "scripts/items/nggh_legends/misc/legend_mistletoe_item",
				Num = 1
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/misc/mysterious_herbs_item"));
	}
	
	function isQualified()
	{
		if (!this.isCraftable())
			return false;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (bro.getSkills().hasSkill("spells.hex") || bro.getSkills().hasSkill("perk.legend_potion_brewer"))
				return true;
		}
		return false;
	}

});

