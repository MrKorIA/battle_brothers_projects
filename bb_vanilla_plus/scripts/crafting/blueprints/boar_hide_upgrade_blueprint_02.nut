this.boar_hide_upgrade_blueprint_02 <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.boar_hide_upgrade_02";
		this.m.PreviewCraftable = this.new("scripts/items/armor_upgrades/boar_hide_upgrade");
		this.m.Cost = 300;
		local ingredients = [
			{
				Script = "scripts/items/misc/boar_hide_item",
				Num = 1
			},
			{
				Script = "scripts/items/misc/bear_hide_item",
				Num = 1
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(this.new("scripts/items/armor_upgrades/boar_hide_upgrade"));
	}

});

