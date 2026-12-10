this.legend_conscript_ranged_background <- this.inherit("scripts/skills/nggh_legends/backgrounds/legend_conscript_background", {
	m = {},
	function create()
	{
		this.legend_conscript_background.create();
		this.m.Name = "Ополченец-канонир";
		this.m.Icon = "ui/backgrounds/background_ranged_conscript.png";
		this.m.HiringCost = 100; //this is less than normal (300) because the handgonne is 3k value and that is being added to the recruit cost along with other equipment. Combined with extra levels and other recruiting rules they are being generated with a ~20k hire cost.
		this.m.DailyCost = 35;
		this.m.DailyCostMult = 1.0;

		
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				8,
				8
			],
			Bravery = [
				6,
				2
			],
			Stamina = [
				5,
				5
			],
			MeleeSkill = [
				5,
				3
			],
			RangedSkill = [
				15,
				12
			],
			MeleeDefense = [
				2,
				0
			],
			RangedDefense = [
				6,
				8
			],
			Initiative = [
				10,
				10
			]
		};
		return c;
	}

	function onAdded()
	{
		this.character_background.onAdded();
		::Nggh_MagicConcept.grantSkill(this, "scripts/skills/nggh_legends/perks/perk_legend_throw_sand");
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r;
		r = this.Math.rand(0, 1);

		if (r == 0)
		{
			items.addToBag(this.new("scripts/items/weapons/oriental/light_southern_mace"));
		}
		else if (r == 1)
		{
			items.addToBag(this.new("scripts/items/weapons/oriental/saif"));
		}

		items.equip(this.new("scripts/items/weapons/oriental/handgonne"));
		items.equip(this.new("scripts/items/ammo/powder_bag"));
		items.equip(::new(::MSU.Class.WeightedContainer([
			[1, "scripts/items/armor/oriental/padded_vest"]
		]).roll()));
		local helmScript = ::MSU.Class.WeightedContainer([
			[1, "scripts/items/helmets/oriental/nomad_head_wrap"],
			[1, "scripts/items/helmets/oriental/gunner_hat"],
			[1, false]
		]).roll();
		if (helmScript != false)
			items.equip(::new(helmScript));
	}
});

