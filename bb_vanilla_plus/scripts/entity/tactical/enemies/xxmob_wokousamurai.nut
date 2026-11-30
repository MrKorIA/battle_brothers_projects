this.xxmob_wokousamurai <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M79;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
		this.getFlags().add("riposter");
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsSpecializedInSwords = true;
		b.Hitpoints += 170;
		b.MeleeSkill += 25;
		b.MeleeDefense += 30;
		b.RangedDefense += 20;
		b.Bravery += 50;
		b.Stamina += 50;
		b.Initiative += 20;
		b.Vision += 2;
		b.DamageTotalMult += 0.2;
		b.HitChance[this.Const.BodyPart.Head] += 15;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local rrr_type;
		rrr_type = [
			"",
			"",
			"beard_black_03",
			"beard_black_05",
			"beard_black_06",
			"beard_black_07",
			"beard_black_09",
			"beard_black_10",
			"beard_black_11",
			"beard_black_16"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("beard").setBrush(rrr_type);

		rrr_type = [
			"",
			"hair_black_16",
			"hair_black_19",
			"hair_black_8012",
			"hair_black_8013",
			"hair_black_8014",
			"hair_black_8014",
			"hair_black_8014",
			"hair_black_8014",
			"hair_black_8014"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("hair").setBrush(rrr_type);

		if (this.Math.rand(1, 100) <= 15)
		{
			if (this.Math.rand(1, 100) <= 50)
			{
				this.getSprite("head").setBrush("bust_head_787" + this.Math.rand(6, 7));
				this.getSprite("beard").setBrush("");
			}
			else
			{
				rrr_type = [
					"bust_helmet_41",
					"bust_helmet_45"
				];
				this.getSprite("beard").setBrush(rrr_type[this.Math.rand(0, rrr_type.len() - 1)]);
			}
			this.m.Skills.add(this.new("scripts/skills/perks/perk_fortified_mind"));
			this.m.Skills.add(this.new("scripts/skills/perks/perk_steel_brow"));
			this.m.Skills.add(this.new("scripts/skills/perks/perk_colossus"));
		}
		else
		{
			this.getSprite("head").Color = this.createColor("#d6b074");
			this.getSprite("body").Color = this.getSprite("head").Color;
		}
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_head_hunter"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_forged"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_damaged_passive"));
		local bh = this.new("scripts/skills/actives/ai_bonushit");
		bh.m.HitChanceBonus = 7;
		this.m.Skills.add(bh);
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/helmets/xxhat_samurai"));
		this.m.Items.equip(this.new("scripts/items/armor/xxsamuraiarmor"));
		this.m.Items.equip(this.new("scripts/items/weapons/named/xx_mob_katana"));
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 9)
			{
				if ("LegendMod" in this.Const) {}	else {
					loot = [
						"armor/xxsamuraiarmor",
						"helmets/xxhat_samurai"
					];
					loot = this.new("scripts/items/" + loot[this.Math.rand(0, loot.len() - 1)]);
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

