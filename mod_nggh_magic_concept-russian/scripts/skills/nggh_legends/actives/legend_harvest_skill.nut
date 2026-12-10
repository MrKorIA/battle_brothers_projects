this.legend_harvest_skill <- ::inherit("scripts/skills/actives/cleave", {
	m = {},
	function create()
	{
		this.cleave.create();
		this.m.ID = "actives.legend_harvest";
		this.m.Name = "Жатва";
		this.m.Description = "Взмах оружием по дуге, поражающий две соседние клетки против часовой стрелки. Будьте осторожны рядом со своими, если не хотите сократить расходы на жалованье!";
		this.m.Icon = "skills/active_06.png";
		this.m.IconDisabled = "skills/active_06_sw.png";
		this.m.Overlay = "active_06";
		this.m.IsIgnoredAsAOO = true;
		this.m.IsAOE = true;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 25;
		this.m.ChanceDecapitate = 99;
		this.m.ChanceDisembowel = 50;
	}

	function getTooltip()
	{
		local ret = this.cleave.getTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Может поразить до 2 целей"
		});
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		local ownTile = _user.getTile();
		local dir = ownTile.getDirectionTo(_targetTile);
		local success = this.cleave.onUse(_user, _targetTile);

		if (!_user.isAlive() || _user.isDying())
			return success;

		local nextDir = dir - 1 >= 0 ? dir - 1 : ::Const.Direction.COUNT - 1;
		if (ownTile.hasNextTile(nextDir))
		{
			local nextTile = ownTile.getNextTile(nextDir);
			if (nextTile.IsOccupiedByActor && nextTile.getEntity().isAttackable() && ::Math.abs(nextTile.Level - ownTile.Level) <= 1)
				success = this.cleave.onUse(_user, nextTile) || success;
		}
		return success;
	}

	function onTargetSelected( _targetTile )
	{
		local ownTile = this.getContainer().getActor().getTile();
		local dir = ownTile.getDirectionTo(_targetTile);
		::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, _targetTile, _targetTile.Pos.X, _targetTile.Pos.Y);
		local nextDir = dir - 1 >= 0 ? dir - 1 : ::Const.Direction.COUNT - 1;
		if (ownTile.hasNextTile(nextDir))
		{
			local nextTile = ownTile.getNextTile(nextDir);
			if (::Math.abs(nextTile.Level - ownTile.Level) <= 1)
				::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, nextTile, nextTile.Pos.X, nextTile.Pos.Y);
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_targetEntity != null && _skill == this && _targetEntity.getSkills().hasSkill("effects.bleeding"))
			_properties.DamageTotalMult *= 1.2;
	}
});
