::ReforgedLite.HooksMod.hook("scripts/ui/screens/tooltip/tooltip_events", function(q) {
	q.general_queryUIElementTooltipData = @(__original) function( _entityId, _elementId, _elementOwner )
	{
		local characterReductionTooltip = ::ReforgedLite.TacticalStats.getCharacterReductionTooltip(_elementId, _entityId);
		if (characterReductionTooltip != null) return characterReductionTooltip;
		local ret = ::ReforgedLite.TacticalStats.getTooltip(_elementId);
		return ret != null ? ret : __original(_entityId, _elementId, _elementOwner);
	};

	q.tactical_queryUIItemTooltipData = @(__original) function( _entityId, _itemId, _itemOwner )
	{
		if (_itemOwner != "ReforgedLiteBag") return __original(_entityId, _itemId, _itemOwner);

		local entity = ::Tactical.getEntityByID(_entityId);
		if (entity == null) return null;
		local item = entity.getItems().getItemByInstanceID(_itemId);
		if (item == null) return null;

		local ret = this.tactical_helper_addHintsToTooltip(entity, entity, item, _itemOwner);
		local currentItem = entity.getItems().getItemAtSlot(item.getSlotType());
		local blockedItem = entity.getItems().getItemAtSlot(item.getBlockedSlotType());
		local exchange = [item, currentItem, blockedItem];
		local cost = entity.getItems().getActionCost(exchange);
		if (entity.getItems().isActionAffordable(exchange))
		{
			ret.push({
				id = 100,
				type = "hint",
				icon = "ui/icons/mouse_left_button.png",
				text = "Надеть предмет ([b][color=" + ::Const.UI.Color.PositiveValue + "]" + cost + "[/color][/b] ОД)"
			});
		}
		else
		{
			ret.push({
				id = 100,
				type = "hint",
				icon = "ui/icons/warning.png",
				text = "Для смены требуется [b][color=" + ::Const.UI.Color.NegativeValue + "]" + cost + "[/color][/b] ОД"
			});
		}
		return ret;
	};
});
