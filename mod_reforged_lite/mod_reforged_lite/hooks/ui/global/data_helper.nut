::ReforgedLite.HooksMod.hook("scripts/ui/global/data_helper", function(q) {
	q.addStatsToUIData = @(__original) { function addStatsToUIData( _entity, _target )
	{
		__original(_entity, _target);
		if (::MSU.isKindOf(_entity, "player"))
		{
			_target.rflPotential <- _entity.RFL_getPotentialData();
			_target.rflBasePotential <- _entity.RFL_getPotentialData(false);
		}
	}}.addStatsToUIData;
});
