::ReforgedLite.HooksMod.hook("scripts/items/shields/shield", function(q) {
	q.applyShieldDamage = @(__original) function( _damage, _playHitSound = true )
	{
		::ReforgedLite.TacticalStats.beginShieldDamage(this);
		try
		{
			local result = __original(_damage, _playHitSound);
			::ReforgedLite.TacticalStats.endShieldDamage(this);
			return result;
		}
		catch (error)
		{
			::ReforgedLite.TacticalStats.endShieldDamage(this);
			throw error;
		}
	};
});
