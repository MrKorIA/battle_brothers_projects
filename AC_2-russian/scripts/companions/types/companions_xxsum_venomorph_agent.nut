this.companions_xxsum_venomorph_agent <- this.inherit("scripts/companions/types/companions_wardog_agent", {
	m = {},
	function create()
	{
		this.companions_wardog_agent.create();
		this.m.Properties.EngageRangeMax = 4;
		this.m.Properties.EngageRangeIdeal = 4;
	}
});
