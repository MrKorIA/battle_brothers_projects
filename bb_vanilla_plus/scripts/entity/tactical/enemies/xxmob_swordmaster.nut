this.xxmob_swordmaster <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Type = this.Const.EntityType.Swordmaster;
		this.m.Name = this.Const.Strings.EntityName[this.m.Type] + " " + this.Const.Strings.SwordmasterTitles[0];
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.Swordmaster.XP;
		this.human.create();
		this.m.Bodies = this.Const.Bodies.SouthernMale;
		this.m.Faces = this.Const.Faces.SouthernMale;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Hairs = null;
		this.m.Beards = this.Const.Beards.SouthernOnly;
		this.m.BeardChance = 100;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.Swordmaster);
		b.IsSpecializedInSwords = true;
		b.Hitpoints += 70;
		b.Bravery += 20;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local R = [
			"hair_grey_southern_03",
			"hair_grey_southern_05",
			"hair_grey_19",
			"hair_grey_21",
			""
		];
		this.getSprite("hair").setBrush(R[this.Math.rand(0, R.len() - 1)]);
		this.getSprite("tattoo_head").setBrush("scar_02_head");
		local bandage_1 = this.getSprite("bandage_1");
		bandage_1.Visible = true;
		bandage_1.setBrush("sleep_eyes");
		if (this.Math.rand(3, 4) == 3)
		{
			bandage_1.setBrush("bust_xxhairband_99");
			if (this.Math.rand(7, 8) == 8)
			{
				bandage_1.Saturation = 0;
			}
			this.setSpriteOffset("bandage_1", this.createVec(0, -15));
			this.setAlwaysApplySpriteOffset(true);
		}
		this.m.Skills.add(this.new("scripts/skills/perks/perk_relentless"));
		this.m.Skills.add(this.new("scripts/skills/racial/champion_racial"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_flow"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_duelist"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_underdog"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_steel_brow"));
		this.m.Skills.add(this.new("scripts/skills/effects/dodge_effect"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_berserk"));
		this.m.Skills.add(this.new("scripts/skills/actives/footwork"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
	}

	function assignRandomEquipment()
	{
		local weapons = [
			"weapons/named/named_sword",
			"weapons/named/named_shamshir"
		];
		this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		local armor = [
			"armor/named/black_leather_armor",
			"armor/named/blue_studded_mail_armor",
			"armor/named/named_noble_mail_armor"
		];
		this.m.Items.equip(this.new("scripts/items/" + armor[this.Math.rand(0, armor.len() - 1)]));
		this.m.Items.equip(this.new("scripts/items/accessory/sergeant_badge_item"));
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

