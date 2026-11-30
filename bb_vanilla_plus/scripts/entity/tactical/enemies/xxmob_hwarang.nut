this.xxmob_hwarang <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M48;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.BanditPoacher.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/goblin_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsSpecializedInPolearms = true;
		b.IsSpecializedInSpears = true;
		b.Hitpoints += 45;
		b.MeleeSkill += 10;
		b.HitChance[this.Const.BodyPart.Head] += this.Math.rand(10, 20);
		b.Bravery += 30;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.getSprite("tattoo_head").setBrush("xxheadtattoo_101");
		local rrr_type;
		rrr_type = [
			"bust_head_01",
			"bust_head_01",
			"bust_head_05",
			"bust_head_06",
			"bust_head_07",
			"bust_head_12",
			"bust_head_13",
			"bust_head_13",
			"bust_head_13",
			"bust_head_15"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("head").setBrush(rrr_type);

		rrr_type = [
			"hair_black_8012",
			"hair_black_8013",
			"hair_black_8015"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("hair").setBrush(rrr_type);

		local wtt = this.new("scripts/items/weapons/pike");
		if (this.Math.rand(1, 2) == 1)
		{
			wtt.m.ArmamentIcon = "icon_named_pike_02";
		}
		this.m.Items.equip(wtt);
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_spearwall_fake"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_bonushit"));
		local bh = this.new("scripts/skills/actives/footwork");
		bh.m.ActionPointCost = 2;
		this.m.Skills.add(bh);
	}

	function assignRandomEquipment()
	{
		if (this.Math.rand(1, 2) == 2)
		{
			this.m.Items.equip(this.new("scripts/items/helmets/xxhat_hwaranghat"));
			this.getSprite("hair").setBrush("");
			this.getSprite("beard").setBrush("hair_black_8015");
		}
		else
		{
			local htt = this.new("scripts/items/helmets/xxhat_hairband");
			htt.setVariant(99);
			this.m.Items.equip(htt);
		}
		this.m.Items.equip(this.new("scripts/items/armor/padded_leather"));
	}

	function onTurnEnd()
	{
		this.actor.onTurnEnd();
		if (this.Tactical.Entities.isEnemyRetreating() || this.Tactical.State.isAutoRetreat() || !this.m.IsAlive || this.m.IsDying)
		{
			return;
		}
		if (this.Math.rand(1, 3) != 2)
		{
			this.actor.getSkills().add(this.new("scripts/skills/effects/spearwall_effect"));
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
					loot = this.new("scripts/items/helmets/xxhat_hwaranghat");
					loot.drop(_tile);
				}
			}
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

