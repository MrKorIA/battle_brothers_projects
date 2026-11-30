this.xxmob_berserkguts <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M14;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/barbarian_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.HedgeKnight);
		b.IsSpecializedInSwords = true;
		b.Hitpoints += 300;
		b.Bravery += 500;
		b.Stamina += 200;
		b.MeleeSkill += 5;
		b.MeleeDefense += 5;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_devastating_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_sundering_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_flow"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_killing_frenzy"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/actives/rotation"));
		this.m.Skills.add(this.new("scripts/skills/actives/adrenaline_skill"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_psv_berserkguts"));
		local rrr = this.Math.rand(1, 4);
		if (rrr == 1) // guts
		{
			this.getSprite("head").setBrush("bust_head_13");
			this.getSprite("hair").setBrush("hair_black_08");
		}
		else if (rrr == 2) // hood
		{
			this.getSprite("hair").setBrush("bust_helmet_63");
		}
		else if (rrr == 3) // skinhead
		{
			this.getSprite("hair").setBrush("bust_head_darkeyes_01");
			this.getSprite("tattoo_head").setBrush("bust_head_tattoo_01");
		}
		else // wolfhelm
		{
			this.getSprite("hair").setBrush("bust_helmet_48");
			this.getSprite("hair").Saturation = 0.5;
		}
		this.getSprite("body").setBrush("bust_body_53");
		this.getSprite("tattoo_body").setBrush("bust_body_62");
		this.getSprite("tattoo_body").Saturation = 0.1;
		this.getSprite("surcoat").setBrush("bust_body_noble_07");
		this.getSprite("surcoat").Saturation = 0.1;
		this.getSprite("surcoat").Color = this.createColor("#d4d4d4");
	}

	function assignRandomEquipment()
	{
		local itt = this.new("scripts/items/weapons/greatsword");
		itt.m.ArmamentIcon = "icon_xx_weapon_08";
		itt.m.Condition = 7777;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
		itt = this.new("scripts/items/armor/named/black_leather_armor");
		itt.m.ShowOnCharacter = false;
		itt.m.Condition = 400;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
		itt = this.new("scripts/items/helmets/named/wolf_helmet");
		itt.m.ShowOnCharacter = false;
		itt.m.Condition = 400;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.onDeathB(_killer, _skill, _tile, _fatalityType);
	}

});

