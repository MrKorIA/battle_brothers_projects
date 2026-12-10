this.legend_second_wind_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Counter = 3,
		ApplicableEffects = [
			"effects.stunned",
			"effects.dazed",
			"effects.staggered",
			"effects.legend_baffled",
			"effects.charmed",
			"effects.sleeping"
		]
	},

	function create()
	{
		this.m.ID = "effects.legend_second_wind";
		this.m.Name = "Второе дыхание";;
		this.m.Icon = "ui/perks/SecondWindPerk.png";
		this.m.IconMini = "mini_second_wind";
		this.m.Overlay = "perk_54_active";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getDescription()
	{
		return "У этого персонажа уже открылось второе дыхание, и в этом бою оно больше не повторится.";
	}

	function getTooltip()
	{
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		if (this.m.Counter >= 0)
		{
			ret.push({
				id = 11,
				type = "text",
				icon = "ui/icons/fatigue.png",
				text = "[color=%positive%]+5[/color] к восстановлению выносливости за ход ещё [color=%positive%]" + this.m.Counter +"[/color] ход(ов)"
			});
		}
		return ret;
	}

	function onUpdate( _properties )
	{
		if (this.m.Counter >= 0)
			_properties.FatigueRecoveryRate += 5;
	}

	function onTurnStart()
	{
		this.m.Counter -= 1;
	}

	function onAdded()
	{
		local actor = this.getContainer().getActor();

		if (actor == null || !actor.isAlive() || actor.isDying())
			return;

		actor.setFatigue(0);
		foreach (effect in this.m.ApplicableEffects) {
			if (this.getContainer().hasSkill(effect)) {
				actor.getSkills().removeByID(effect);
			}
		}

		if (!actor.isHiddenToPlayer()) {
			actor.playSound(this.Const.Sound.ActorEvent.Fatigue, this.Const.Sound.Volume.Actor * actor.getSoundVolume(this.Const.Sound.ActorEvent.Fatigue));
		}
	}
});

