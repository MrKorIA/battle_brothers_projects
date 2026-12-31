this.perk_legend_specialist_shield_skill <- this.inherit("scripts/skills/skill", {
	m = {
			TurnsLeft = 2
		},
	function create()
	{
		::Nggh_MagicConcept.setupPerk(this, ::Const.Perks.PerkDefs.LegendSpecialistShieldSkill);
		this.m.Type = this.Const.SkillType.Perk | this.Const.SkillType.StatusEffect;
	}

	function isHidden()
	{
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
		local hasShield = item != null && item.isItemType(this.Const.Items.ItemType.Shield);
		return (this.m.TurnsLeft == 0 || !::Tactical.isActive() || !hasShield)
	}

	function getDescription()
	{
		return "Этот персонаж мастерски владеет щитом. Даже при попадании по нему он способен частично отклонять удар и уменьшать урон. Благодаря упорным тренировкам строение щитовой стены стало для него таким же естественным, как дыхание.";
	}

	function getTooltip()
	{
		local ret = this.skill.getTooltip();
		ret.push({
					id = 3,
					type = "text",
					icon = "ui/icons/special.png",
					text = "[color=%positive%]"+ this.m.TurnsLeft + "[/color] автоматических применений \'Щитовой стены\' в конце хода"
		});
		ret.push({
					id = 4,
					type = "text",
					icon = "ui/icons/special.png",
					text = "[color=%positive%]+10%[/color] к снижению урона при использовании щита"
		});
		return ret;
	}

	function onCombatStarted()
	{
		this.m.TurnsLeft = 2;
	}
	function onCombatFinished()
	{
		this.m.TurnsLeft = 0;
	}

	function onTurnEnd()
	{
		local actor = this.getContainer().getActor();
		// Check for shield
		if (this.m.TurnsLeft > 0 && !actor.getSkills().hasSkill("effects.shieldwall") && actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand) != null && actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand).isItemType(this.Const.Items.ItemType.Shield))
		{
			// Check if they have regular shield
			if (actor.getSkills().hasSkill("actives.shieldwall"))
			{
				::Nggh_MagicConcept.grantSkill(actor, "scripts/skills/effects/shieldwall_effect");
				this.m.TurnsLeft--;
			}
			else
			{
				// Do nothing if they have nothing.
			}
		}
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);

		if (item != null && item.isItemType(this.Const.Items.ItemType.Shield))
		{
			_properties.DamageReceivedRegularMult *= 0.90;
		}
	}
});
