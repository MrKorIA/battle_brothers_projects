this.ai_rat_paralysis <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			"actives.rat_paralysis"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = this.Const.AI.Behavior.ID.RatParalysis;
		this.m.Order = this.Const.AI.Behavior.Order.Root;
		this.behavior.create();
	}

	function onEvaluate( _entity )
	{
		this.m.TargetTile = null;
		this.m.Skill = null;
		local score = this.getProperties().BehaviorMult[this.m.ID];

		if (_entity.getActionPoints() < this.Const.Movement.AutoEndTurnBelowAP || _entity.getMoraleState() == this.Const.MoraleState.Fleeing || !this.getAgent().hasKnownOpponent())
		{
			return this.Const.AI.Behavior.Score.Zero;
		}

		this.m.Skill = this.selectSkill(this.m.PossibleSkills);

		if (this.m.Skill == null)
		{
			return this.Const.AI.Behavior.Score.Zero;
		}

		score = score * this.getFatigueScoreMult(this.m.Skill);
		local myTile = _entity.getTile();
		local bestScore = 0.0;

		foreach (opponent in this.getAgent().getKnownOpponents())
		{
			local target = opponent.Actor;
			local targetTile = target.getTile();

			if (!this.m.Skill.isUsableOn(targetTile))
			{
				continue;
			}

			local targetScore = this.Math.maxf(0.1, this.queryTargetValue(_entity, target, this.m.Skill));

			if (targetTile.hasZoneOfControlOtherThan(target.getAlliedFactions()))
			{
				targetScore *= 4.0;
			}

			if (myTile.getDistanceTo(targetTile) == 1)
			{
				targetScore *= 1.5;
			}

			if (!target.isTurnDone())
			{
				targetScore *= 1.25;
			}

			if (targetScore > bestScore)
			{
				bestScore = targetScore;
				this.m.TargetTile = targetTile;
			}
		}

		if (this.m.TargetTile == null)
		{
			return this.Const.AI.Behavior.Score.Zero;
		}

		return this.Const.AI.Behavior.Score.Root * score * bestScore;
	}

	function onExecute( _entity )
	{
		if (this.m.IsFirstExecuted)
		{
			this.getAgent().adjustCameraToTarget(this.m.TargetTile);
			this.m.IsFirstExecuted = false;

			if (this.m.TargetTile.IsVisibleForPlayer && _entity.isHiddenToPlayer())
			{
				_entity.setDiscovered(true);
				_entity.getTile().addVisibilityForFaction(this.Const.Faction.Player);
			}

			return false;
		}

		this.m.Skill.use(this.m.TargetTile);

		if (_entity.isAlive() && !_entity.isHiddenToPlayer())
		{
			this.getAgent().declareAction();
			this.getAgent().declareEvaluationDelay(500);
		}

		this.m.Skill = null;
		this.m.TargetTile = null;
		return true;
	}

});
