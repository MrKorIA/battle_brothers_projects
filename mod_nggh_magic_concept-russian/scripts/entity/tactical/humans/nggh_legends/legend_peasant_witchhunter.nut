this.legend_peasant_witchhunter <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create() {
		this.m.Type = ::Const.EntityType.LegendPeasantWitchHunter;
		this.m.BloodType = ::Const.BloodType.Red;
		this.m.XP = ::Const.Tactical.Actor.LegendPeasantWitchHunter.XP;
		this.human.create();
		this.m.Faces = ::Const.Faces.AllMale;
		this.m.Hairs = ::Const.Hair.AllMale;
		this.m.HairColors = ::Const.HairColors.All;
		this.m.Beards = ::Const.Beards.All;
		this.getFlags().add("peasant");
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/military_ranged_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit() {
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor.LegendPeasantWitchHunter);
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		local dirt = this.getSprite("dirt");
		dirt.Visible = true;
		dirt.Alpha = ::Math.rand(0, 255);
		this.m.Skills.add(::new("scripts/skills/perks/perk_fearsome"));
		this.m.Skills.add(::new("scripts/skills/perks/perk_bullseye"));
		this.m.Skills.add(::new("scripts/skills/perks/perk_mastery_crossbow"));
		this.getSprite("socket").setBrush("bust_base_militia");
	}

	function assignRandomEquipment() {
		this.getItems().equip(::new("scripts/items/weapons/light_crossbow"));
		this.getItems().equip(::new("scripts/items/ammo/quiver_of_bolts"));
		this.getItems().addToBag(::new("scripts/items/weapons/shortsword"));
		this.getItems().equip(::new("scripts/items/armor/thick_tunic"));
		if (::Math.rand(1, 100) <= 66) {
			local helmet = ::Math.rand(1, 100) <= 25 ? "witchhunter_hat" : "hood";
			this.getItems().equip(::new("scripts/items/helmets/" + helmet));
		}
	}
});
