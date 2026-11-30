this.xxmob_horseman_a <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M44;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.BarbarianMarauder.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.AllMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/xxmonster_a_agent");
		this.m.AIAgent.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_darkflight"));
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Spearwall);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Riposte);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInSpears = true;
		b.IsAffectedByFleeingAllies = false;
		b.IsAffectedByDyingAllies = false;
		b.Hitpoints += 100;
		b.MeleeSkill += this.Math.rand(15, 20);
		b.RangedSkill += this.Math.rand(5, 10);
		b.MeleeDefense += 10;
		b.RangedDefense += 1;
		b.Bravery += 50;
		b.Stamina += 50;
		b.Initiative += 120;
		b.Vision += 2;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_relentless"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_bonushit"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_horsecharge"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_horsejump"));
	}

	function assignRandomEquipment()
	{
		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 122)
		{
			if (this.Math.rand(1, 5) == 1)
			{
				this.getSprite("surcoat").setBrush("surcoat_0" + this.Math.rand(1, 9));
				this.m.Items.equip(this.new("scripts/items/weapons/noble_sword"));
			}
			else
			{
				this.m.Items.equip(this.new("scripts/items/weapons/fighting_spear"));
			}
			local w;
			w = this.new("scripts/items/helmets/nasal_helmet_with_mail");
			w.setVariant(3);
			this.m.Items.equip(w);
			this.m.Items.equip(this.new("scripts/items/armor/mail_shirt"));
		}
		else
		{
			this.m.Items.equip(this.new("scripts/items/weapons/boar_spear"));
			this.m.Items.equip(this.new("scripts/items/helmets/nasal_helmet"));
			this.m.Items.equip(this.new("scripts/items/armor/worn_mail_shirt"));
		}
		this.m.Items.equip(this.new("scripts/items/shields/xxhorse_shield"));
	}

	function onTurnStart()
	{
		this.actor.onTurnStart();
		if (!this.m.Skills.hasSkill("effects.xxitem_horse_skill") && this.m.Skills.hasSkill("actives.wolf_bite"))
		{
			this.m.Skills.removeByID("actives.wolf_bite");
			this.m.Skills.removeByID("actives.horrific_scream");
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
			if (this.Math.rand(1, 100) <= 20)
			{
				loot = this.new("scripts/items/supplies/money_item");
				loot.m.IsDroppedAsLoot = true;
				loot.setAmount(this.Math.rand(50, 200));
				loot.drop(_tile);
			}
		}
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

