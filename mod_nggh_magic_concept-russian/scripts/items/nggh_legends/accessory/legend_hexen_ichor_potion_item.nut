this.legend_hexen_ichor_potion_item <- this.inherit("scripts/items/accessory/accessory", {
	m = {},
	function create()
	{
		this.accessory.create();
		this.m.ID = "accessory.legend_hexen_ichor_potion";
		this.m.Name = "Зелье ихора ведьмы";
		this.m.Description = "Отвратительное варево ведьмы. Лечит и снимает усталость в течение 8 ходов, но отравляет на 3 хода.";
		this.m.SlotType = this.Const.ItemSlot.Bag;
		this.m.ItemType = ::Const.Items.ItemType.Usable;
		this.m.IsUsable = true;
		this.m.IsAllowedInBag = true;
		this.m.IsDroppedAsLoot = true;
		this.m.ShowOnCharacter = false;
		this.m.IconLarge = "";
		this.m.Icon = "consumables/potion_ichor.png";
		this.m.StaminaModifier = -2;
		this.m.Value = 7000;
	}

	function getTooltip()
	{
		local result = this.accessory.getTooltip();
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/bottle_01.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse(_actor, _item = null) {
		this.Sound.play("sounds/combat/drink_0" + ::Math.rand(1, 3) + ".wav", ::Const.Sound.Volume.Inventory);
		_actor.getSkills().add(::new("scripts/skills/nggh_legends/effects/legend_hexe_ichor_potion_effect"));
		_actor.getSkills().add(::new("scripts/skills/effects/goblin_poison_effect"));
		return true;
	}

});

