this.perk_legend_back_to_basics <- this.inherit("scripts/skills/skill", {
	m = {
		BasicsStacks = 0
	},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendBackToBasics);
		this.m.Description = "Многолетняя практика позволяет этому персонажу в экстремальном стрессе возвращаться к инстинктам и основам подготовки.";
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Last;
	}

	function getTooltip()
	{
		local tooltip = this.skill.getTooltip();
		if (this.m.BasicsStacks != 0)
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "Дополнительная защита в ближнем бою: [color=%positive%]" + this.m.BasicsStacks * 5 + "[/color]."
			});
		}
		if (this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Fleeing)
		{
			tooltip.push({
				id = 6,
				type = "text",
				icon = "ui/icons/bravery.png",
				text = "При получении урона этот персонаж имеет шанс восстановить боевой дух. Шанс равен половине его решимости."
			});
		}
		return tooltip;
	}

	function onUpdate( _properties )
	{
		_properties.IsAffectedByLosingHitpoints = false;
		_properties.MeleeDefense += 5 * this.m.BasicsStacks;
		this.m.IsHidden = (this.m.BasicsStacks == 0 || this.getContainer().getActor().getMoraleState() == this.Const.MoraleState.Fleeing);
	}

	function onTurnStart()
	{
		this.m.BasicsStacks = 0;
	}

	function onDamageReceived( _attacker, _damageHitpoints, _damageArmor )
	{
		if (_attacker == null) return;

		this.m.BasicsStacks += 1;

		local a = this.getContainer().getActor();
		if (!a.getSkills().hasSkill("effects.rallied"))
		{
			local difficulty = this.Math.floor(a.getCurrentProperties().getBravery() * 0.5);
			local morale = a.getMoraleState();

			if (a.getMoraleState() == this.Const.MoraleState.Fleeing)
			{
				a.checkMorale(this.Const.MoraleState.Wavering - this.Const.MoraleState.Fleeing, difficulty, this.Const.MoraleCheckType.Default, "status_effect_56");
			}

			if (morale != a.getMoraleState())
			{
				::Nggh_MagicConcept.grantSkill(a, "scripts/skills/effects/rallied_effect");
			}
		}
	}

	function onCombatFinished()
	{
		this.m.BasicsStacks = 0;
	}
});
