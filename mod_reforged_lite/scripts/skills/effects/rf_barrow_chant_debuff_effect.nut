this.rf_barrow_chant_debuff_effect <- ::inherit("scripts/skills/skill", {
	m = {
		DamageMultPerMoraleStateAdd = -0.15,
		PreviousMaxMoraleState = null
	},
	function create()
	{
		this.m.ID = "effects.rf_barrow_chant_debuff";
		this.m.Name = "Под воздействием курганного пения";
		// TODO: Placeholder icons
		this.m.Icon = "ui/perks/perk_32.png";
		// this.m.IconMini = "TODO";
		// this.m.Overlay = "TODO";
		this.m.Description = "В ушах этого персонажа звенит песнопение, вызывая ужас.";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsSerialized = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function isHidden()
	{
		return this.getContainer().getActor().getMoraleState() == ::Const.MoraleState.Ignore;
	}

	function getTooltip()
	{
		local ret = this.skill.getTooltip();
		ret.push({
			id = 10,
			type = "text",
			icon = "ui/icons/special.png",
			text = ::ReforgedLite.Mod.Tooltips.parseString("Не может иметь уверенный [боевой дух|Concept.Morale]")
		});

		if (this.m.DamageMultPerMoraleStateAdd != 0.0)
		{
			if (::MSU.isEqual(this.getContainer().getActor(), ::MSU.getDummyPlayer()))
			{
				ret.push({
					id = 11,
					type = "text",
					icon = "ui/icons/regular_damage.png",
					text = ::ReforgedLite.Mod.Tooltips.parseString("Наносит на " + ::MSU.Text.colorizeMultWithText(1.0 + this.m.DamageMultPerMoraleStateAdd) + " урона за каждое состояние [боевого духа|Concept.Morale] ниже уверенного")
				});
			}
			else
			{
				local damageMult = this.getDamageMult();
				if (damageMult != 1.0)
				{
					ret.push({
						id = 11,
						type = "text",
						icon = "ui/icons/regular_damage.png",
						text = "Наносит на " + ::MSU.Text.colorizeMultWithText(damageMult) + " урона"
					});
				}
			}
		}

		return ret;
	}

	function onAdded()
	{
		local actor = this.getContainer().getActor();
		this.m.PreviousMaxMoraleState = actor.m.MaxMoraleState;
		this.onUpdate(actor.getCurrentProperties());
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		if (actor.getMoraleState() == ::Const.MoraleState.Ignore)
		{
			return;
		}

		actor.setMaxMoraleState(::Math.min(actor.m.MaxMoraleState, ::Const.MoraleState.Steady));
		if (actor.getMoraleState() > ::Const.MoraleState.Steady)
		{
			actor.setMoraleState(::Const.MoraleState.Steady);
			actor.setDirty(true);
		}
	}

	function onRemoved()
	{
		local actor = this.getContainer().getActor();
		if (this.m.PreviousMaxMoraleState != null && actor.m.MaxMoraleState == ::Math.min(this.m.PreviousMaxMoraleState, ::Const.MoraleState.Steady))
		{
			actor.setMaxMoraleState(this.m.PreviousMaxMoraleState);
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		_properties.DamageTotalMult *= this.getDamageMult();
	}

	function getDamageMult()
	{
		return ::Math.maxf(0.0, 1.0 + this.m.DamageMultPerMoraleStateAdd * (::Const.MoraleState.Confident - this.getContainer().getActor().getMoraleState()));
	}
});
