this.nggh_mod_spiritual_reward_blueprint <- ::inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.spiritual_reward";
		this.m.PreviewCraftable = ::new("scripts/items/special/spiritual_reward_item");
		this.m.Cost = 1000;
		local ingredients = [
			{
				Script = "scripts/items/misc/potion_of_knowledge_item",
				Num = 1,
			},
			{
				Script = "scripts/items/misc/mysterious_herbs_item",
				Num = 1,
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(::new("scripts/items/special/spiritual_reward_item"));
	}
	
	function isQualified()
	{
		if (!this.isCraftable())
			return false;
		foreach (bro in ::World.getPlayerRoster().getAll())
		{
			if (bro.getSkills().hasSkill("background.hexe_commander") || bro.getSkills().hasSkill("perk.legend_potion_brewer"))
				return true;
		}
		return false;
	}

});

