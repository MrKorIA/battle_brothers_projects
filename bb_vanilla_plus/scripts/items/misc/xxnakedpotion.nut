this.xxnakedpotion <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.xxnakedpotion";
		this.m.Name = "Naked Potion";
		this.m.Description = "Increases the user\'s max Hitpoints by 150. The user can no longer wear helmets or armor.\n\n[color=" + this.Const.UI.Color.NegativeValue + "]Warning : Any helmet and armor currently equipped will be lost.[/color]";
		this.m.Icon = "consumables/potion_04.png";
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
			text = "Use by right-clicking or dragging on the currently selected character slot. This item will be consumed in the process."
		});
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse( _actor, _item = null )
	{
		this.Sound.play("sounds/combat/drink_03.wav", this.Const.Sound.Volume.Inventory);
		_actor.getBaseProperties().Hitpoints += 150;
		local helmet = _actor.getItems().getItemAtSlot(this.Const.ItemSlot.Head);
		local armor = _actor.getItems().getItemAtSlot(this.Const.ItemSlot.Body);
		if (helmet != null)
		{
			_actor.getItems().unequip(helmet);
		}
		if (armor != null)
		{
			_actor.getItems().unequip(armor);
		}
		_actor.getSkills().add(this.new("scripts/skills/actives/xxitem_xxnakedpotion_skill"));
		return true;
	}

});

