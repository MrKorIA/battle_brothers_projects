this.perk_legend_second_wind <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendSecondWind);
	}

	function onDamageReceived ( _attacker, _damageHitpoints, _damageArmor )
	{
		local actor = this.getContainer().getActor();
		if (!actor.isPlacedOnMap() || ("State" in this.Tactical) && this.Tactical.State.isBattleEnded())
			return;

		if (_damageHitpoints > 0 && actor.isAlive() && !actor.isDying())
		{
			if (!actor.getSkills().hasSkill("effects.legend_second_wind") && actor.getHitpointsPct() < 0.5)
			{
				::Nggh_MagicConcept.grantSkill(actor, "scripts/skills/nggh_legends/effects/legend_second_wind_effect");
			}
		}
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("actives.legend_second_wind"))
		{
			::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/actives/legend_second_wind_skill");
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.legend_second_wind");
	}
});
