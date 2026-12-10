this.legend_heartwood_sap_flask_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {},
	function create()
	{
		this.accessory.create();
		this.m.ID = "accessory.legend_heartwood_sap_flask";
		this.m.Name = "Фляга сока сердцеводного лешего";
		this.m.Description = "Во фляге находится сок сердцеводного лешего. Он дарует необычайную ясность мысли и быстроту. Это ощущение овладевает разумом и телом, погружая вас в состояние полной сосредоточенности на текущем мгновении.";
		this.m.SlotType = this.Const.ItemSlot.Bag;
		this.m.ItemType = ::Const.Items.ItemType.Usable;
		this.m.IsUsable = true;
		this.m.IsAllowedInBag = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = false;
		this.m.IconLarge = "";
		this.m.Icon = "consumables/potion_sap.png";
		this.m.StaminaModifier = -2;
		this.m.Value = 3500;
	}

	function getTooltip()
	{
		local result = this.accessory.getTooltip();
		result.push({
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Дарует полную сосредоточенность: стоимость всех навыков в очках действия уменьшается вдвое на три хода"
			});
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		this.Sound.play("sounds/combat/drink_0" + ::Math.rand(1, 3) + ".wav", ::Const.Sound.Volume.Inventory);
		_actor.getSkills().add(::new("scripts/skills/nggh_legends/effects/legend_greenwood_sap_effect"));
		return true;
	}

});

