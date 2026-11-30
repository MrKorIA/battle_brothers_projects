this.xxmob_horseman_b <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M45;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.Knight.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/xxmonster_a_agent");
		this.m.AIAgent.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_darkflight"));
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsSpecializedInSwords = true;
		b.IsAffectedByLosingHitpoints = false;
		b.IsAffectedByFleeingAllies = false;
		b.IsAffectedByDyingAllies = false;
		b.Hitpoints += 150;
		b.MeleeSkill += 20;
		b.RangedSkill += this.Math.rand(5, 10);
		b.MeleeDefense += 15;
		b.RangedDefense += 5;
		b.Bravery += 70;
		b.Stamina += 70;
		b.Initiative += 100;
		b.Vision += 2;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.m.Skills.add(this.new("scripts/skills/perks/perk_duelist"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_backstabber"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_relentless"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_forged"));
		local bh = this.new("scripts/skills/actives/ai_bonushit");
		bh.m.HitChanceBonus = 7;
		this.m.Skills.add(bh);
		bh = this.new("scripts/skills/actives/ai_horsecharge");
		bh.m.Delay = 33;
		this.m.Skills.add(bh);
		this.m.Skills.add(this.new("scripts/skills/actives/ai_horsejump"));
	}

	function assignRandomEquipment()
	{
		local hat;
		local rr;
		rr = this.Math.rand(1, 2);
		if (rr == 1)
		{
			hat = this.new("scripts/items/helmets/full_helm");
			hat.setVariant(4);
			this.m.Items.equip(hat);
			this.m.Items.equip(this.new("scripts/items/armor/coat_of_scales"));
		}
		else
		{
			this.m.Items.equip(this.new("scripts/items/helmets/xxknighthelm"));
			this.m.Items.equip(this.new("scripts/items/armor/coat_of_plates"));
		}
		this.m.Items.equip(this.new("scripts/items/shields/xxheavyhorse_shield"));
		this.m.Items.equip(this.new("scripts/items/weapons/xxheavylance"));
	}

	function onTurnStart()
	{
		this.actor.onTurnStart();
		if (!this.m.Skills.hasSkill("effects.xxitem_horse_skill") && this.m.Skills.hasSkill("actives.wolf_bite"))
		{
			this.m.Skills.removeByID("actives.wolf_bite");
			this.m.Skills.removeByID("actives.horrific_scream");
			this.m.Items.unequip(this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
			this.m.Items.equip(this.new("scripts/items/weapons/noble_sword"));
			local b = this.m.BaseProperties;
			b.MeleeDefense -= 5;
			this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Terror);
			this.m.AIAgent.onUpdate = function()
			{
				this.m.Properties.EngageRangeIdeal = 1;
				this.m.Properties.EngageRangeMax = 1;
			};
		}
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 9)
			{
				if ("LegendMod" in this.Const) {}	else {
					loot = this.new("scripts/items/helmets/xxknighthelm");
					loot.drop(_tile);
				}
			}
			if (this.Math.rand(1, 100) <= 30)
			{
				loot = this.new("scripts/items/supplies/money_item");
				loot.m.IsDroppedAsLoot = true;
				loot.setAmount(this.Math.rand(100, 500));
				loot.drop(_tile);
			}
		}
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

