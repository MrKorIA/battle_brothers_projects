this.ai_rat_disarm <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			"actives.disarm"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = this.Const.AI.Behavior.ID.RatDisarm;
		this.m.Order = this.Const.AI.Behavior.Order.Puncture;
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
		local bestScore = 0.0;

		foreach (opponent in this.getAgent().getKnownOpponents())
		{
			local target = opponent.Actor;
			local targetTile = target.getTile();
			local weapon = target.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);

			if (weapon == null || !weapon.isItemType(this.Const.Items.ItemType.Weapon) || target.getCurrentProperties().IsImmuneToDisarm || target.getCurrentProperties().IsStunned || target.getSkills().hasSkill("effects.disarmed") || target.getMoraleState() == this.Const.MoraleState.Fleeing)
			{
				continue;
			}

			if (!this.m.Skill.isUsableOn(targetTile))
			{
				continue;
			}

			local targetScore = this.Math.maxf(0.1, this.queryTargetValue(_entity, target, this.m.Skill));
			targetScore *= 1.0 + this.Math.minf(100.0, target.getCurrentProperties().getRegularDamageAverage()) * 0.01;

			if (targetTile.hasZoneOfControlOtherThan(target.getAlliedFactions()))
			{
				targetScore *= 1.5;
			}

			if (target.isArmedWithRangedWeapon())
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

		return this.Const.AI.Behavior.Score.Attack * score * bestScore;
	}

	function onExecute( _entity )
	{
		if (this.m.IsFirstExecuted)
		{
			this.getAgent().adjustCameraToTarget(this.m.TargetTile);
			this.m.IsFirstExecuted = false;
			return false;
		}

		this.m.Skill.use(this.m.TargetTile);

		if (_entity.isAlive() && !_entity.isHiddenToPlayer())
		{
			this.getAgent().declareAction();
		}

		this.m.Skill = null;
		this.m.TargetTile = null;
		return true;
	}

});
