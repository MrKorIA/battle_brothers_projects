this.xxuscroll <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.xxuscroll";
		this.m.Name = "Свиток усиления";
		this.m.Description = "Улучшает надетый именной предмет. Урон оружия повышается на 5–10%, прочность доспехов и шлемов — на 1–10% от текущего значения. Шанс успеха — 70%. При неудаче есть 7% шанс, что предмет будет уничтожен. Улучшать можно только [color=#a13600]именное оружие, доспехи и шлемы[/color].";
		this.m.Icon = "xx_item_07_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
		this.m.Value = 2500;
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});

		if (this.getIconLarge() != null)
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIconLarge(),
				isLarge = true
			});
		}
		else
		{
			result.push({
				id = 3,
				type = "image",
				image = this.getIcon()
			});
		}
		result.push({
			id = 65,
			type = "text",
			text = "Используйте, щёлкнув правой кнопкой мыши или перетащив на выбранного персонажа. Этот предмет будет израсходован."
		});
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/combat/armor_leather_impact_03.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse( _actor, _item = null )
	{
		_actor.getSkills().add(this.new("scripts/skills/actives/xxzzcheck_skill"));
	        ::World.State.getMenuStack().popAll(true);
		::World.Events.fire("event.xxzzuscroll_event");
		return true;
	}

});

