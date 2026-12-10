this.legend_peasant_monk <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create() {
		this.m.Type = ::Const.EntityType.LegendPeasantMonk;
		this.m.BloodType = ::Const.BloodType.Red;
		this.m.XP = ::Const.Tactical.Actor.LegendPeasantMonk.XP;
		this.human.create();
		this.m.Faces = ::Const.Faces.AllMale;
		this.m.Hairs = ::Const.Hair.AllMale;
		this.m.HairColors = ::Const.HairColors.All;
		this.m.Beards = ::Const.Beards.All;
		this.getFlags().add("peasant");
		this.m.AIAgent = ::new("scripts/ai/tactical/agents/military_standard_bearer_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit() {
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(::Const.Tactical.Actor.LegendPeasantMonk);
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		local dirt = this.getSprite("dirt");
		dirt.Visible = true;
		dirt.Alpha = ::Math.rand(0, 255);
		this.m.Skills.add(::new("scripts/skills/actives/rally_the_troops"));
		this.m.Skills.add(::new("scripts/skills/nggh_legends/perks/perk_legend_push_the_advantage"));
		this.m.Skills.add(::new("scripts/skills/perks/perk_hold_out"));
		this.m.Skills.add(::new("scripts/skills/perks/perk_fortified_mind"));
		this.m.Skills.add(::new("scripts/skills/traits/fearless_trait"));
		this.getSprite("socket").setBrush("bust_base_militia");
	}

	function assignRandomEquipment() {
		this.getItems().equip(::new("scripts/items/nggh_legends/weapons/legend_staff"));
		this.getItems().equip(::new("scripts/items/armor/thick_tunic"));
		if (::Math.rand(1, 100) <= 50)
			this.getItems().equip(::new("scripts/items/helmets/hood"));
	}
});
