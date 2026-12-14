::ReforgedLite.HooksMod.hook("scripts/items/item_container", function(q) {
	q.equip = @(__original) function( _item )
	{
		local result = __original(_item);
		if (result == true && ::ReforgedLite.TacticalStats.isWeaponLoadoutItem(_item))
		{
			::ReforgedLite.TacticalStats.requestBaselineReset(this.m.Actor);
		}
		return result;
	};

	q.unequip = @(__original) function( _item )
	{
		if (_item == null || _item == -1) return __original(_item);
		local preserve = ::ReforgedLite.TacticalStats.isShieldDamage(_item);
		local result = __original(_item);
		if (result == true && !preserve && ::ReforgedLite.TacticalStats.isWeaponLoadoutItem(_item))
		{
			::ReforgedLite.TacticalStats.requestBaselineReset(this.m.Actor);
		}
		return result;
	};
});
