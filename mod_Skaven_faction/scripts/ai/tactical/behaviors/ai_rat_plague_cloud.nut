this.ai_rat_plague_cloud <- this.inherit("scripts/ai/tactical/behavior", {
	m = {
		TargetTile = null,
		PossibleSkills = [
			"actives.rat_plague_cloud"
		],
		Skill = null
	},
	function create()
	{
		this.m.ID = this.Const.AI.Behavior.ID.RatPlagueCloud;
		this.m.Order = this.Const.AI.Behavior.Order.SwarmOfInsects;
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
		local tiles = [];
		this.Tactical.queryTilesInRange(_entity.getTile(), this.m.Skill.getMinRange(), this.m.Skill.getMaxRange(), false, [], this.onQueryTargetTile, tiles);
		local bestScore = 0.0;

		foreach (tile in tiles)
		{
			if (!this.m.Skill.isUsableOn(tile, _entity.getTile()))
			{
				continue;
			}

			local targetScore = 0.0;
			local numOpponents = 0;

			foreach (affectedTile in this.m.Skill.getAffectedTiles(tile))
			{
				if (!affectedTile.IsOccupiedByActor)
				{
					continue;
				}

				local target = affectedTile.getEntity();

				if (target.getFlags().has("rat") || target.getCurrentProperties().IsImmuneToPlague)
				{
					continue;
				}

				if (target.isAlliedWith(_entity))
				{
					targetScore -= 0.5;
				}
				else
				{
					targetScore += this.Math.maxf(0.1, this.queryTargetValue(_entity, target, this.m.Skill));
					numOpponents = ++numOpponents;
				}
			}

			if (numOpponents == 0)
			{
				continue;
			}

			targetScore *= this.Math.pow(1.5, numOpponents - 1);

			if (tile.Properties.Effect != null && tile.Properties.Effect.Type == "plague")
			{
				targetScore *= 0.25;
			}

			if (targetScore > bestScore)
			{
				bestScore = targetScore;
				this.m.TargetTile = tile;
			}
		}

		if (this.m.TargetTile == null)
		{
			return this.Const.AI.Behavior.Score.Zero;
		}

		return this.Const.AI.Behavior.Score.SwarmOfInsects * score + bestScore * 20.0;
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

	function onQueryTargetTile( _tile, _tag )
	{
		_tag.push(_tile);
	}

});
