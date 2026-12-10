this.nggh_mod_poisoned_apple_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.poisoned_apple";
		this.m.PreviewCraftable = ::new("scripts/items/misc/poisoned_apple_item");
		this.m.Cost = 100;
		local ingredients = [
			{
				Script = "scripts/items/nggh_legends/supplies/legend_fresh_fruit_item",
				Num = 1,
			},
			{
				Script = "scripts/items/accessory/spider_poison_item",
				Num = 1,
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/misc/poisoned_apple_item"));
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

