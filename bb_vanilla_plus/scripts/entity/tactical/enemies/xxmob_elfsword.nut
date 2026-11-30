this.xxmob_elfsword <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M33;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.SmartMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/barbarian_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
		this.m.ConfidentMoraleBrush = "icon_confident_orcs";
		this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived] = [
			"sounds/enemies/ghastly_touch_01.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived] = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Death] = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Flee] = this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived];
		this.m.Sound[this.Const.Sound.ActorEvent.Fatigue] = this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived];
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.HedgeKnight);
		b.IsSpecializedInSwords = true;
		b.IsAffectedByNight = false;
		b.Hitpoints += 50;
		b.MeleeDefense += 8;
		b.RangedDefense += 8;
		b.Stamina += 100;
		b.Bravery += 100;
		b.Initiative += 45;
		b.Vision += 5;
		b.ActionPoints += 1;
		b.DamageTotalMult *= 1.2;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.m.Skills.add(this.new("scripts/skills/actives/ai_noteamkill"));
		this.m.Skills.add(this.new("scripts/skills/actives/adrenaline_skill"));
		this.m.Skills.add(this.new("scripts/skills/actives/rotation"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_relentless"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_underdog"));
		local xhead = this.getSprite("head");
		local xbody = this.getSprite("body");
		local xhair = this.getSprite("hair");
		xhair.setBrush("hair_elf_0" + this.Math.rand(1, 3));
		xhead.setBrush("bust_head_78" + this.Math.rand(68, 71));
		xbody.setBrush("bust_naked_body_7870");
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/weapons/longsword"));
		local itt;
		if (this.Math.rand(1, 2) == 1)
		{
			if (this.Math.rand(1, 2) == 2)
			{
				itt = this.new("scripts/items/armor/named/lindwurm_armor");
				itt.setVariant(113);
				this.getSprite("surcoat").setBrush("bust_body_noble_08");
			}
			else
			{
				itt = this.new("scripts/items/armor/named/named_sellswords_armor");
				itt.setVariant(82);
			}
		}
		else
		{
			itt = this.new("scripts/items/armor/named/named_sellswords_armor");
			itt.setVariant(101);
			if (this.Math.rand(1, 3) == 2)
			{
				this.getSprite("surcoat").setBrush("bust_body_noble_0" + this.Math.rand(7, 8));
			}
		}
		itt.m.StaminaModifier = -1;
		this.m.Items.equip(itt);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 30)
			{
				loot = this.new("scripts/items/supplies/money_item");
				loot.m.IsDroppedAsLoot = true;
				loot.setAmount(this.Math.rand(100, 500));
				loot.drop(_tile);
			}
		}
		this.onDeathB(_killer, _skill, _tile, _fatalityType);
	}

});

