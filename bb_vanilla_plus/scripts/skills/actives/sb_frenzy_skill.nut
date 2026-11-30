this.sb_frenzy_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Skillcharge = 1
	},
	function create()
	{
		this.m.ID = "actives.sb_frenzy_skill";
		this.m.Name = "Злое безумие";
		this.m.Description = "Похищает силу у союзников, чтобы стать сильнее. Эффект длится до конца боя.";
		this.m.Icon = "ui/xx73.png";
		this.m.IconDisabled = "ui/xx73_sw.png";
		this.m.SoundOnUse = [
			"sounds/enemies/goblin_roots_01.wav",
			"sounds/enemies/goblin_roots_02.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 1;
		this.m.FatigueCost = 1;
		this.m.MinRange = 1;
		this.m.MaxRange = 3;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/vision.png",
			text = "Дальность " + this.getMaxRange() + " клетки"
		});
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=#8f1e1e]Союзник[/color]: -50% ко всем характеристикам. Боевого дух становится \'Сломлен\'."
		});
		ret.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=#135213]Персонаж[/color]: +15% ко всем характеристикам. +30% урона при атаке врагов в радиусе 1 клетки."
		});
		ret.push({
			id = 7,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Можно использовать [color=#8f1e1e]" + this.m.Skillcharge + "[/color] раз в бою."
		});
		return ret;
	}

	function getCursorForTile( _tile )
	{
		return this.Const.UI.Cursor.Drink;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		if (!this.skill.onVerifyTarget(_originTile, _targetTile))
		{
			return false;
		}
		if (!this.m.Container.getActor().isAlliedWith(_targetTile.getEntity()))
		{
			return false;
		}
		if (!_targetTile.getEntity().getFlags().has("human"))
		{
			return false;
		}
		return true;
	}

	function onUse( _user, _targetTile )
	{
		this.m.Skillcharge = this.m.Skillcharge - 1;
		local a = _targetTile.getEntity();
		if (a.getMoraleState() != this.Const.MoraleState.Ignore)
		{
			a.setMoraleState(this.Const.MoraleState.Breaking);
			a.getSkills().add(this.new("scripts/skills/effects/sb_frenzy_target_effect"));
			_user.getSkills().add(this.new("scripts/skills/effects/sb_frenzy_caster_effect"));
		}
		return true;
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}
		else if (this.m.Skillcharge <= 0)
		{
			return false;
		}
		return true;
	}

	function isHidden()
	{
		if (this.m.Skillcharge > 0)
		{
			return false;
		}

		return true;
	}

	function onCombatFinished()
	{
		this.m.Skillcharge = 1;
	}

});

