this.xxsc_armor <- this.inherit("scripts/items/item", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.xxsc_armor";
		this.m.Name = "Случайный доспех";
		this.m.Description = "Копирует облик доспеха выбранного персонажа и создаёт доспех со случайными характеристиками. Если доспеха нет, создаёт невидимое одеяние.";
		this.m.Icon = "xx_item_02_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
		this.m.Value = 12000;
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
			id = 64,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Возможные характеристики: [color=" + this.Const.UI.Color.PositiveValue + "]100–400 к прочности, от -40 до -10 к максимальной усталости[/color]"
		});
		result.push({
			id = 65,
			type = "text",
			text = "Используйте, щёлкнув правой кнопкой мыши или перетащив на нужный слот снаряжения выбранного персонажа. Этот предмет будет израсходован."
		});
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse( _actor, _item = null )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
		local mitem = _item == null ? _actor.getItems().getItemAtSlot(this.Const.ItemSlot.Body) : _item;
		local citem = this.new("scripts/items/armor/xxsc_armor_out");
		if (mitem == null)
		{
		}
		else
		{
			citem.m.Sprite = mitem.m.Sprite;
			citem.m.SpriteDamaged = mitem.m.SpriteDamaged;
			citem.m.SpriteCorpse = mitem.m.SpriteCorpse;
			citem.m.IconLarge = mitem.m.IconLarge;
			citem.m.Icon = mitem.m.Icon;
		}
		this.World.Assets.getStash().add(citem);
		return true;
	}

});

