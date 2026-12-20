this.rat_paralysis_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Cooldown = 0
	},
	function create()
	{
		this.m.ID = "actives.rat_paralysis";
		this.m.Name = "Варп-паралич";
		this.m.Description = "Сковывает противника варп-энергией, лишая его возможности действовать на один ход.";
		this.m.Icon = "skills/active_102.png";
		this.m.IconDisabled = "skills/active_102.png";
		this.m.Overlay = "active_102";
		this.m.SoundOnUse = [
			"sounds/enemies/horror_spell_01.wav",
			"sounds/enemies/horror_spell_02.wav",
			"sounds/enemies/horror_spell_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.UtilityTargeted;
		this.m.Delay = 0;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsRanged = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsShowingProjectile = false;
		this.m.IsUsingHitchance = false;
		this.m.IsDoingForwardMove = false;
		this.m.IsVisibleTileNeeded = true;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 15;
		this.m.MinRange = 1;
		this.m.MaxRange = 2;
		this.m.MaxLevelDifference = 4;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Парализует цель на [color=" + this.Const.UI.Color.NegativeValue + "]1[/color] ход"
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/vision.png",
			text = "Дальность [color=" + this.Const.UI.Color.PositiveValue + "]2[/color] клетки"
		});

		if (this.m.Cooldown > 0)
		{
			ret.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "Перезарядка: ещё [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.Cooldown + "[/color] ход(а,ов)"
			});
		}

		return ret;
	}

	function isUsable()
	{
		return this.skill.isUsable() && this.m.Cooldown == 0;
	}

	function isViableTarget( _user, _target )
	{
		return !_target.isAlliedWith(_user) && !_target.getCurrentProperties().IsStunned && !_target.getCurrentProperties().IsImmuneToStun;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		return this.skill.onVerifyTarget(_originTile, _targetTile) && _targetTile.IsOccupiedByActor && this.isViableTarget(this.getContainer().getActor(), _targetTile.getEntity());
	}

	function onUse( _user, _targetTile )
	{
		local target = _targetTile.getEntity();

		if (!this.isViableTarget(_user, target))
		{
			return false;
		}

		this.m.Cooldown = 2;
		target.getSkills().add(this.new("scripts/skills/effects/rat_paralysis_effect"));
		this.Tactical.spawnSpriteEffect("effect_skull_03", this.createColor("#ffffff"), target.getTile(), 0, 40, 1.0, 0.25, 0, 400, 300);

		if (!_user.isHiddenToPlayer() && !target.isHiddenToPlayer())
		{
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " парализует " + this.Const.UI.getColorizedEntityName(target));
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
