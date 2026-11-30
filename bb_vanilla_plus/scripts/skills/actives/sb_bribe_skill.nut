this.sb_bribe_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sb_bribe_skill";
		this.m.Name = "10. Взятка";
		this.m.Description = "Подкупите противника. Получивший взятку противник имеет шанс отказаться от боя или дезертировать. \n[color=#8f1e1e]Требования:[/color] 149 Крон";
		this.m.Icon = "ui/xx24.png";
		this.m.IconDisabled = "ui/xx25_sw.png";
		this.m.Overlay = "active_99";
		this.m.SoundOnUse = [
			"sounds/combat/taunt_01.wav",
			"sounds/combat/taunt_02.wav",
			"sounds/combat/taunt_03.wav",
			"sounds/combat/taunt_04.wav",
			"sounds/combat/taunt_05.wav"
		];
		this.m.SoundVolume = 2.2;
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsUsingHitchance = false;
		this.m.ActionPointCost = 8;
		this.m.FatigueCost = 20;
		this.m.MinRange = 1;
		this.m.MaxRange = 2;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "[color=#135213]77%[/color] шанс на успех"
		});
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Его нельзя использовать на существах, которые не заинтересованы в деньгах или обладают высокой храбростью."
		});
		if (this.Tactical.isActive())
		{
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/icons/asset_money.png",
				text = "Собственный [color=#e6b71e]" + this.World.Assets.getMoney() + "[/color] Крон"
			});
		}
		return ret;
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}
		else if (this.World.Assets.getMoney() < 149)
		{
			return false;
		}

		return true;
	}

	function onUse( _user, _targetTile )
	{
		local target = _targetTile.getEntity();
		local rr = 77;
		this.World.Assets.addMoney(-149);
		if (target.getBaseProperties().Bravery > 75)
		{
			rr = 47;
		}
		if (this.Math.rand(1, 100) <= rr)
		{
			this.Tactical.spawnIconEffect("status_effect_107", _targetTile, this.Const.Tactical.Settings.SkillIconOffsetX, this.Const.Tactical.Settings.SkillIconOffsetY, this.Const.Tactical.Settings.SkillIconScale, this.Const.Tactical.Settings.SkillIconFadeInDuration, this.Const.Tactical.Settings.SkillIconStayDuration, this.Const.Tactical.Settings.SkillIconFadeOutDuration, this.Const.Tactical.Settings.SkillIconMovement);
			target.checkMorale(-100, -100, this.Const.MoraleCheckType.MentalAttack);
			target.checkMorale(-100, -100, this.Const.MoraleCheckType.MentalAttack);
			target.checkMorale(-100, -100, this.Const.MoraleCheckType.MentalAttack);
			target.checkMorale(-100, -100, this.Const.MoraleCheckType.MentalAttack);
			target.checkMorale(-100, -100, this.Const.MoraleCheckType.MentalAttack);
			if (!target.getCurrentProperties().IsImmuneToStun)
			{
				local stun = this.new("scripts/skills/effects/stunned_effect");
				target.getSkills().add(stun);
				stun.setTurns(3);
			}
			if (_targetTile.IsVisibleForPlayer)
			{
				this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is bribed");
			}
		}
		else if (_targetTile.IsVisibleForPlayer)
		{
			this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(target) + " A is not bribed");
		}
		return true;
	}

});

