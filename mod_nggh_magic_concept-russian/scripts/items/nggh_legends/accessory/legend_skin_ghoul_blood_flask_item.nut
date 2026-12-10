this.legend_skin_ghoul_blood_flask_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {},
	function create()
	{
		this.accessory.create();
		this.m.ID = "accessory.legend_skin_ghoul_blood_flask";
		this.m.Name = "Фляга крови кожаного упыря";
		this.m.Description = "Во фляге находится кровь кожаного упыря, которая исцеляет любую кожу, к которой прикасается. Если выпить её, она разнесётся по телу, срастая плоть и закрывая раны, и кто знает, что ещё она сделает.";
		this.m.SlotType = this.Const.ItemSlot.Bag;
		this.m.ItemType = ::Const.Items.ItemType.Usable;
		this.m.IsUsable = true;
		this.m.IsAllowedInBag = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = false;
		this.m.IconLarge = "";
		this.m.Icon = "consumables/potion_blood.png";
		this.m.StaminaModifier = -2;
		this.m.Value = 3500;
	}

	function getTooltip()
	{
		local result = this.accessory.getTooltip();
		result.push({
				id = 11,
				type = "text",
				icon = "ui/icons/days_wounded.png",
				text = "Восстанавливает до [color=%positive%]+10%[/color] максимального здоровья"
		});
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		this.Sound.play("sounds/combat/drink_0" + ::Math.rand(1, 3) + ".wav", ::Const.Sound.Volume.Inventory);
		_actor.getSkills().add(::new("scripts/skills/nggh_legends/effects/legend_skin_ghoul_blood_effect"));
		return true;
	}

});

