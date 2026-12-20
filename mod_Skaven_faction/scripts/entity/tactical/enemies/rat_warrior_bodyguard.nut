this.rat_warrior_bodyguard <- this.inherit("scripts/entity/tactical/enemies/rat_warrior", {
	m = {},
	function create()
	{
		this.rat_warrior.create();
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/rat_warrior_bodyguard_agent");
		this.m.AIAgent.setActor(this);
	}

	function assignRandomEquipment()
	{
		local weapons = [
			"weapons/rat_warrior_sword",
			"weapons/rat_warrior_cleaver"
		];
		this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		this.m.Items.equip(this.new("scripts/items/shields/rat_warrior_shield"));
		this.m.Items.equip(this.new("scripts/items/armor/rat_warrior_armor"));
		this.m.Items.equip(this.new("scripts/items/helmets/rat_warrior_helmet"));
	}

});
