this.rat_warrior_bodyguard_agent <- this.inherit("scripts/ai/tactical/agents/rat_melee_agent", {
	m = {},
	function create()
	{
		this.rat_melee_agent.create();
		this.m.Properties.OverallDefensivenessMult = 0.0;
		this.m.Properties.EngageTargetArmedWithRangedWeaponMult = 0.0;
		this.m.Properties.PreferCarefulEngage = false;
	}

	function onAddBehaviors()
	{
		this.rat_melee_agent.onAddBehaviors();
		this.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_protect"));
	}

});
