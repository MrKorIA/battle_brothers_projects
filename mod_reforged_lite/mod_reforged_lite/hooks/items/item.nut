::ReforgedLite.HooksMod.hookTree("scripts/items/item", function(q) {
	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();

		if (::ReforgedLite.getTooltipSetting("Items_ShowCraftingRecipes") && "State" in ::World && !::MSU.isNull(::World.State))
		{
			local names = [];
			local blueprints = [];
			foreach (b in ::World.State.m.Crafting.m.Blueprints)
			{
				if (names.find(b.getName()) != null)
					continue;

				foreach (item in b.m.PreviewComponents)
				{
					if (item.Instance.getID() == this.getID())
					{
						blueprints.push(b);
						names.push(b.getName());
						break;
					}
				}
			}

			if (blueprints.len() != 0)
			{
				blueprints.sort(@(_a, _b) _a.getName() <=> _b.getName());
				local childrenEntry = blueprints.map(@(_b) {
					id = 10, type = "text", icon = ::ReforgedLite.Mod.Tooltips.parseString(::ReforgedLite.NestedTooltips.getNestedItemImage(_b.m.PreviewCraftable)),
					text = ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Item+%s]", _b.getName(), _b.m.PreviewCraftable.ClassName))
				});

				if (this.isItemType(::Const.Items.ItemType.Crafting))
				{
					foreach (entry in ret)
					{
						if (entry.id == 50 && entry.type == "hint")
						{
							entry.children <- childrenEntry;
							break;
						}
					}
				}
				else
				{
					ret.push({
						id = 50, type = "hint", icon = "ui/icons/plus.png",
						text = "Можно использовать для создания предметов",
						children = childrenEntry
					});
				}
			}
		}

		return ret;
	}}.getTooltip;
});
