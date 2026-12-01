this.longbug_shell_upgrade_blueprint_01 <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.longbug_shell_upgrade_01";
		this.m.PreviewCraftable = this.new("scripts/items/armor_upgrades/longbug_shell_upgrade");
		this.m.Cost = 300;
		local ingredients = [
			{
				Script = "scripts/items/misc/ankheg_shell_item",
				Num = 1
			},
			{
				Script = "scripts/items/misc/inventory_ghoul_teeth_01",
				Num = 1
			},
			{
				Script = "scripts/items/misc/serpent_skin_item",
				Num = 1
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(this.new("scripts/items/armor_upgrades/longbug_shell_upgrade"));
	}

});

