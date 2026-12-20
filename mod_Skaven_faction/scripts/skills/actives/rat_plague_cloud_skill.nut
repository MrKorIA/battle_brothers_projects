this.rat_plague_cloud_skill <- this.inherit("scripts/skills/actives/throw_plague_bomb_skill", {
	m = {
		Cooldown = 0
	},
	function create()
	{
		this.throw_plague_bomb_skill.create();
		this.m.ID = "actives.rat_plague_cloud";
		this.m.Name = "Чумное облако";
		this.m.Description = "Создаёт в указанной области облако чумных миазмов. Облако заражает всех, кроме скавенов и невосприимчивых к чуме существ.";
		this.m.SoundOnUse = [
			"sounds/enemies/rat_spell.wav"
		];
		this.m.IsTargetingActor = false;
		this.m.IsOffensiveToolSkill = false;
		this.m.IsShowingProjectile = false;
		this.m.IsVisibleTileNeeded = true;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 5;
		this.m.MaxLevelDifference = 4;
		this.m.ProjectileType = 0;
	}

	function isUsable()
	{
		return this.skill.isUsable() && this.m.Cooldown == 0;
	}

	function getTooltip()
	{
		local ret = this.throw_plague_bomb_skill.getTooltip();

		if (this.m.Cooldown > 0)
		{
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "Перезарядка: ещё [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Cooldown + "[/color] ход(а,ов)"
			});
		}

		return ret;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		return this.skill.onVerifyTarget(_originTile, _targetTile);
	}

	function getAffectedTiles( _targetTile )
	{
		local ret = [
			_targetTile
		];

		for (local i = 0; i < 6; i = ++i)
		{
			if (_targetTile.hasNextTile(i))
			{
				ret.push(_targetTile.getNextTile(i));
			}
		}

		return ret;
	}

	function onTargetSelected( _targetTile )
	{
		foreach (tile in this.getAffectedTiles(_targetTile))
		{
			this.Tactical.getHighlighter().addOverlayIcon(this.Const.Tactical.Settings.AreaOfEffectIcon, tile, tile.Pos.X, tile.Pos.Y);
		}
	}

	function onUse( _user, _targetTile )
	{
		this.m.Cooldown = 2;
		this.Time.scheduleEvent(this.TimeUnit.Real, 250, this.onApply.bindenv(this), {
			Skill = this,
			User = _user,
			TargetTile = _targetTile
		});

		if (!_user.isHiddenToPlayer())
		{
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " создаёт чумное облако");
		}

		return true;
	}

	function onTurnStart()
	{
		this.m.Cooldown = this.Math.max(0, this.m.Cooldown - 1);
	}

	function onCombatFinished()
	{
		this.m.Cooldown = 0;
	}

});
