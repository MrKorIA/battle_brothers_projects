this.ai_boss <- this.inherit("scripts/skills/skill", {
	//2dragons, ogre, jormungandr
	m = {},
	function create()
	{
		this.m.ID = "effects.ai_boss";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsSerialized = false;
		this.m.IsActive = false;
		this.m.IsHidden = true;
		this.m.IsStacking = false;
	}

	function onTurnStart()
	{
		if (this.Math.rand(1, 100) <= 66)
		{
			local actor = this.getContainer().getActor();
			actor.getSkills().removeByID("effects.dazed");
			actor.getSkills().removeByID("effects.staggered");
			actor.getSkills().removeByID("effects.chilled");
			actor.getSkills().removeByID("effects.charmed");
			actor.getSkills().removeByID("effects.disarmed");
			actor.getSkills().removeByID("effects.distracted");
			actor.getSkills().removeByID("effects.insect_swarm");
			actor.getSkills().removeByID("effects.overwhelmed");
			actor.getSkills().removeByID("effects.withered");
			actor.getSkills().removeByID("effects.ai_soaked_effect");
			actor.getSkills().removeByID("effects.sb_rain_effect");
		}
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		if (actor.getSkills().hasSkill("terrain.swamp"))
		{
			actor.getSkills().removeByID("terrain.swamp");
		}
	}

});

