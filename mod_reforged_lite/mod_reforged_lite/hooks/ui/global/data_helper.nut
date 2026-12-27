::ReforgedLite.HooksMod.hook("scripts/ui/global/data_helper", function(q) {
	q.addStatsToUIData = @(__original) { function addStatsToUIData( _entity, _target )
	{
		__original(_entity, _target);
		local reductions = ::ReforgedLite.TacticalStats.collectReductions(_entity, _entity.getCurrentProperties());
		_target.rflHitpointReduction <- reductions.Hitpoints;
		_target.rflHitpointReductionMax <- 100;
		_target.rflHitpointReductionLabel <- reductions.Hitpoints + "%";
		_target.rflArmorReduction <- reductions.Armor;
		_target.rflArmorReductionMax <- 100;
		_target.rflArmorReductionLabel <- reductions.Armor + "%";
		if (::MSU.isKindOf(_entity, "player"))
		{
			_target.rflPotential <- _entity.RFL_getPotentialData();
			_target.rflBasePotential <- _entity.RFL_getPotentialData(false);
		}
	}}.addStatsToUIData;
});
