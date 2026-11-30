this.xxmob_witchhunter <- this.inherit("scripts/entity/tactical/human", {
	m = {
		Rage = 0
	},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M77;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.BanditPoacher.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.CommonMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_attack_bow"));
		this.m.AIAgent.addBehavior(this.new("scripts/ai/tactical/behaviors/ai_reload"));
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 155)
		{
			b.DamageTotalMult += 0.2;
		}
		b.Hitpoints += 70;
		b.MeleeSkill += this.Math.rand(10, 25);
		b.RangedSkill += this.Math.rand(10, 20);
		b.MeleeDefense += 10;
		b.RangedDefense += 10;
		b.Bravery += 30;
		b.Stamina += 20;
		b.Initiative += 20;
		b.Vision += 2;
		b.RangedAttackBlockedChanceMult *= 0.5;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local rrr_type;
		rrr_type = [
			"bust_helmet_28",
			"bust_helmet_45",
			"bust_helmet_46"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("beard").setBrush(rrr_type);
		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 122)
		{
			this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		}
		if (this.Math.rand(1, 100) <= 59)
		{
			this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		}
		if (this.Math.rand(1, 100) <= 59)
		{
			this.m.Skills.add(this.new("scripts/skills/effects/dodge_effect"));
		}
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/traits/insecure_trait"));
		this.m.Skills.add(this.new("scripts/skills/traits/iron_jaw_trait"));
		this.m.Skills.add(this.new("scripts/skills/traits/lucky_trait"));
		this.m.Skills.add(this.new("scripts/skills/traits/weasel_trait"));
	}

	function assignRandomEquipment()
	{		
		this.m.Items.equip(this.new("scripts/items/helmets/witchhunter_hat"));
		local xxitems = [
			"armor/ragged_surcoat",
			"armor/padded_leather",
			"armor/worn_mail_shirt",
			"armor/patched_mail_shirt"
		];
		this.m.Items.equip(this.new("scripts/items/" + xxitems[this.Math.rand(0, xxitems.len() - 1)]));
		local wtt;
		this.m.Items.addToBag(this.new("scripts/items/weapons/arming_sword"));
		wtt = this.new("scripts/items/weapons/crossbow");
		wtt.m.BlockedSlotType = null;
		wtt.m.ItemType = this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.RangedWeapon | this.Const.Items.ItemType.Ammo | this.Const.Items.ItemType.Defensive;
		this.m.Items.equip(wtt);
		this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_bolts"));
		this.m.Items.equip(this.new("scripts/items/tools/throwing_net"));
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

