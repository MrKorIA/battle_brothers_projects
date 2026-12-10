this.perk_legend_lacerate <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendLacerate);
		this.m.SoundOnHitHitpoints = [
			"sounds/combat/cleave_hit_hitpoints_01.wav",
			"sounds/combat/cleave_hit_hitpoints_02.wav",
			"sounds/combat/cleave_hit_hitpoints_03.wav"
		];
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (_targetEntity == null || !_targetEntity.isAlive() || _targetEntity.isDying())
			return false;

		if (_targetEntity.getCurrentProperties().IsImmuneToBleeding)
			return false;

		if (_targetEntity.isNonCombatant())
			return false;

		local user = _skill.getContainer().getActor();
		::Nggh_MagicConcept.grantSkill(_targetEntity, "scripts/skills/nggh_legends/effects/legend_grazed_effect");

		if (!user.isHiddenToPlayer() && _targetEntity.getTile().IsVisibleForPlayer)
		{
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(user) + " наносит глубокую рану " + this.Const.UI.getColorizedEntityName(_targetEntity) + ", вызывая кровотечение");
		}

		return true;

	}

});
