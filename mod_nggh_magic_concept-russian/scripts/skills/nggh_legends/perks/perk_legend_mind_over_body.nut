this.perk_legend_mind_over_body <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendMindOverBody);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Last;
	}

	function getBonus( _actor = null )
	{
		if (_actor == null && this.getContainer() == null)
		{
			return 0;
		}

		local actor = _actor != null ? _actor : this.getContainer().getActor();

		if (actor == null)
		{
			return 0;
		}

		local resolve = actor.getCurrentProperties().getBravery();
		local fraction = resolve / 60.0;
		local normal = this.Math.floor(fraction * 100);
		local bonus = normal * 0.01;

		return bonus;
	}

	function getTooltip()
	{
		local bonus = this.getBonus();
		if (bonus > 1)
		{
			bonus = this.Math.pow(bonus, 0.5);
		}
		local reduction = this.Math.round((1 - 1 / bonus) * 100);
		local tooltip = this.skill.getTooltip();

		if (bonus > 1)
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Все затраты выносливости снижены на [color=%positive%]" + reduction + "%[/color]"
			});
		}
		else
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "У этого персонажа недостаточно решимости, чтобы получить преимущество от \'Разума над телом\'."
			});
		}

		return tooltip;
	}

	function getUnactivatedPerkTooltipHints(_actor = null)
	{
		local bonus = this.getBonus(_actor);
		if (bonus > 1)
		{
			bonus = this.Math.pow(bonus, 0.5);
		}
		local reduction = this.Math.round((1 - 1 / bonus) * 100);
		local tooltip = [];
		if (bonus > 1)
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Все затраты выносливости снижены на [color=%positive%]" + reduction + "%[/color]"
			});
		}
		else
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "У этого персонажа недостаточно решимости, чтобы получить преимущество от \'Разума над телом\'."
			});
		}

		return tooltip;
	}

	function onUpdate( _properties )
	{
		local bonus = this.getBonus();
		if (bonus > 1)
		{
			bonus = this.Math.pow(bonus, 0.5);
			_properties.FatigueEffectMult *= 1.0 / bonus;
		}
	}

});

