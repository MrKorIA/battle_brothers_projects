this.legend_grappled_effect <- this.inherit("scripts/skills/skill", {
	m = {
		TurnsLeft = 2
	},
	function create()
	{
		this.m.ID = "effects.legend_grappled";
		this.m.Name = "Схвачен";;
		this.m.Icon = "ui/perks/grapple_circle.png";
		this.m.IconMini = "mini_grapple";
		this.m.Overlay = "grapple_circle";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getDescription()
	{
		return "Этот персонаж был повален на землю и запыхался в борьбе. Он переведёт дух через [color=%negative%]" + this.m.TurnsLeft + "[/color] ход(ов).";
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/fatigue.png",
				// Changed from fatigue to MD. Surprisingly the original didn't mention MD even though it had a whopping 50% MD debuff.
				text = "[color=%negative%]-12[/color] к защите в ближнем бою"
			},
			{
				id = 12,
				type = "text",
				icon = "ui/icons/fatigue.png",
				// Changed from fatigue to init
				text = "[color=%negative%]-30%[/color] к инициативе"
				//text = "[color=%negative%]-50%[/color] к максимальной выносливости"
			}
		];
	}

	function onAdded()
	{
		this.m.TurnsLeft = this.Math.max(1, 2 + this.getContainer().getActor().getCurrentProperties().NegativeStatusEffectDuration);
	}

	function onRefresh()
	{
		this.m.TurnsLeft = this.Math.max(1, 2 + this.getContainer().getActor().getCurrentProperties().NegativeStatusEffectDuration);
		this.spawnIcon("status_effect_87", this.getContainer().getActor().getTile());
	}

	function onRemoved()
	{
		local actor = this.getContainer().getActor();

		if (actor.hasSprite("status_stunned") && !this.getContainer().hasSkill("effects.stunned"))
		{
			actor.getSprite("status_stunned").Visible = false;
		}

		actor.setDirty(true);
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		// Very different in design document. Flat MD debuff and 30% initiative debuff.
		_properties.MeleeDefense -= 12;
		_properties.Initiative *= 0.7;

		// _properties.StaminaMult *= 0.5;
		// _properties.MeleeDefense *= 0.5;
		// _properties.FatigueRecoveryRate -= 20;

		if (!actor.hasSprite("status_stunned") && !this.getContainer().hasSkill("effects.stunned"))
		{
			actor.getSprite("status_stunned").setBrush("bust_dazed");
			actor.getSprite("status_stunned").Visible = true;
			actor.setDirty(true);
		}
	}

	function onTurnEnd()
	{
		if (--this.m.TurnsLeft <= 0)
		{
			this.removeSelf();
		}
	}

});

