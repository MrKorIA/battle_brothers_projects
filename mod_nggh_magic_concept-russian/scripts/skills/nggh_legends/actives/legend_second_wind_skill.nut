this.legend_second_wind_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.legend_second_wind";
		this.m.Name = "Второе дыхание";;
		this.m.Description = "\'Я ещё не выдохся\'. Полностью восстанавливает выносливость и даёт [color=%positive%]+5[/color] к восстановлению выносливости на 3 хода. Также снимает [color=#731f39]оглушение[/color], [color=#731f39]потерю духа[/color], [color=#731f39]ошеломление[/color], [color=#731f39]замешательство[/color], [color=#731f39]очарование[/color] и [color=#731f39]сон[/color]. Можно использовать только один раз за бой и лишь при накопленной усталости выше 50% от максимума.";
		this.m.Icon = "skills/SecondWindSkill.png";
		this.m.IconDisabled = "skills/SecondWindSkill_bw.png";
		this.m.Overlay = "perk_54_active";
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsUsingHitchance = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 0;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		ret.extend([
			{
				id = 9,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "Полностью восстанавливает выносливость"
			},
			{
				id = 10,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "[color=%positive%]+5[/color] к восстановлению выносливости за ход в течение [color=%positive%]3[/color] ходов"
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Снимает [color=#731f39]оглушение[/color], [color=#731f39]потерю духа[/color], [color=#731f39]ошеломление[/color] и [color=#731f39]замешательство[/color]"
			}
		]);
		return ret;
	}

	function isUsable()
	{
		local actor = this.getContainer().getActor();
		return this.skill.isUsable() && actor.getFatiguePct() > 0.5 && !this.getContainer().hasSkill("effects.legend_second_wind");
	}

	function isHidden()
	{
		local canUse = this.getContainer().hasSkill("effects.legend_second_wind") ? null : true;
		return !(!this.Tactical.isActive() || canUse == null);
	}

	function onUse( _user, _targetTile )
	{
		::Nggh_MagicConcept.grantSkill(_user, "scripts/skills/nggh_legends/effects/legend_second_wind_effect");
		_user.getSkills().update();
		return true;
	}
});
