this.xxmob_shaolin <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M61;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/direwolf_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		local rrr = this.Math.rand(1, 5);
		if (rrr == 1)
		{
			b.MeleeSkill += 30;
			b.MeleeDefense += 30;
		}
		else if (rrr == 2)
		{
			b.MeleeSkill += 25;
			b.MeleeDefense += 25;
		}
		else
		{
			b.MeleeSkill += 20;
			b.MeleeDefense += 20;
		}
		b.Hitpoints += 200;
		b.RangedDefense += 20;
		b.Bravery += 100;
		b.Stamina += 50;
		b.Initiative += 50;
		b.DamageRegularMin += 15;
		b.DamageRegularMax += 20;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");

		local xxitem = this.new("scripts/items/armor/xxmonkrobe");
		if (rrr == 1)
		{
			xxitem.setVariant(100);
			if (this.Math.rand(1, 2) == 1)
			{
				this.getSprite("beard_top").setBrush("beard_grey_14_top");
				if (this.Math.rand(1, 2) == 1)
				{
					this.getSprite("beard").setBrush("beard_grey_13");
				}				
			}
			else
			{
				this.getSprite("beard_top").setBrush("beard_grey_09");
				if (this.Math.rand(1, 2) == 1)
				{
					this.getSprite("beard").setBrush("beard_grey_01");
				}			
			}
			this.getSprite("surcoat").setBrush("xxcloth_100");
			this.getSprite("surcoat").Saturation = 0.1;
		}
		else
		if (rrr == 2)
		{
			xxitem.setVariant(101);
			this.getSprite("hair").setBrush("tattoo_02_head");
			this.getSprite("tattoo_body").setBrush("tattoo_02_bust_naked_body_00");
			if (this.Math.rand(1, 2) == 1)
			{
				this.getSprite("tattoo_body").setBrush("bust_body_01");
				this.getSprite("tattoo_body").Color = this.createColor("#ae0000");
			}
		}
		else
		{
			xxitem.setVariant(102);
		}
		if (this.Math.rand(1, 2) == 1)
		{
			this.getSprite("tattoo_head").setBrush("xxheadtattoo_100");
		}
		this.m.Items.equip(xxitem);

		this.getSprite("head").Color = this.createColor("#d6b074");
		this.getSprite("body").Color = this.getSprite("head").Color;
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_bonushit"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_nopunch"));
		local bh = this.new("scripts/skills/actives/ai_punch");
		bh.m.DirectDamageMult = 1.0;
		bh.m.InjuriesOnBody = this.Const.Injury.BluntBody;
		bh.m.InjuriesOnHead = this.Const.Injury.BluntHead;
		bh.m.Overlay = "active_08";
		bh.m.SoundOnUse = [
			"sounds/combat/hand_01.wav",
			"sounds/combat/hand_02.wav",
			"sounds/combat/hand_03.wav"
		];
		bh.m.SoundOnHitHitpoints = [
			"sounds/combat/hand_hit_01.wav",
			"sounds/combat/hand_hit_02.wav",
			"sounds/combat/hand_hit_03.wav"
		];
		this.m.Skills.add(bh);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 9)
			{
				if ("LegendMod" in this.Const) {}	else {
					loot = this.new("scripts/items/armor/xxmonkrobe");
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

	function onTurnEnd()
	{
		this.actor.onTurnEnd();
		if (this.Tactical.Entities.isEnemyRetreating() || this.Tactical.State.isAutoRetreat() || !this.m.IsAlive || this.m.IsDying)
		{
			return;
		}
		this.actor.getSkills().add(this.new("scripts/skills/actives/ai_fakebuff"));
		local b = this.m.BaseProperties;
		b.DamageRegularMin += 1;
		b.DamageRegularMax += 1;
		b.MeleeSkill += 1;
	}

});

