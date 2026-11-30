this.xxmob_ddancer <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Type = this.Const.EntityType.Swordmaster;
		this.m.Name = this.Const.Strings.FT.M92;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.Swordmaster.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.SmartMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
		this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived] = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived] = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Death] = [
			"sounds/enemies/ghost_death_01.wav",
			"sounds/enemies/ghost_death_02.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Flee] = [
			"sounds/enemies/ghastly_touch_01.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Fatigue] = [
			"sounds/enemies/ghastly_touch_01.wav"
		];
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.DesertDevil);
		b.IsSpecializedInSwords = true;
		b.IsImmuneToDisarm = true;
		b.Hitpoints += 90;
		b.Bravery += 20;
		b.RangedSkill += 40;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local xbody = this.getSprite("body");
		local xhead = this.getSprite("head");
		local xhair = this.getSprite("hair");
		xbody.setBrush("bust_naked_body_78" + this.Math.rand(69, 70));
		xhead.setBrush("bust_head_78" + this.Math.rand(63, 71));
		xhair.setBrush("hair_black_78" + this.Math.rand(70, 76));
		xbody.varyColor(0.05, 0.05, 0.05);
		xbody.varySaturation(0.1);
		xhead.Color = xbody.Color;
		xhead.Saturation = xbody.Saturation;
		xhair.Color = xbody.Color;
		xhair.Saturation = xbody.Saturation;

		local wtt = this.new("scripts/items/weapons/named/xx_mob_fakeweapon15");
		wtt.m.RangeMax = 3;
		wtt.m.RangeIdeal = 3;
		wtt.m.RegularDamage = 120;
		wtt.m.RegularDamageMax = 140;
		wtt.m.ArmorDamageMult = 1.0;
		wtt.m.DirectDamageMult = 0.4;
		this.m.Items.equip(wtt);

		this.m.Skills.add(this.new("scripts/skills/perks/perk_quick_hands"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_relentless"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_flow"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_underdog"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_steel_brow"));
		this.m.Skills.add(this.new("scripts/skills/effects/dodge_effect"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_berserk"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		local bh = this.new("scripts/skills/actives/ai_punch_hybrid");
		bh.setFireName("xxprojectile_01", 1.0);
		bh.m.SoundOnUse = [
			"sounds/combat/slash_01.wav",
			"sounds/combat/slash_02.wav",
			"sounds/combat/slash_03.wav"
		];
		bh.m.SoundOnHit = [
			"sounds/combat/slash_hit_01.wav",
			"sounds/combat/slash_hit_02.wav",
			"sounds/combat/slash_hit_03.wav"
		];
		bh.m.Overlay = "active_06";
		bh.m.Name = "Slash";
		bh.m.MaxRange = 3;
		bh.m.ActionPointCost = 5;
		this.m.Skills.add(bh);

		this.addSprite("weapona").setHorizontalFlipping(true);
		this.getSprite("weapona").setBrush("icon_xx_weapon_05");
		this.setSpriteOffset("weapona", this.createVec(-25, 5));
		this.addSprite("weaponb").setHorizontalFlipping(true);
		this.getSprite("weaponb").setBrush("icon_xx_weapon_05");
		this.setSpriteOffset("weaponb", this.createVec(25, 5));
		this.setAlwaysApplySpriteOffset(true);
	}

	function assignRandomEquipment()
	{
		local ww = this.new("scripts/items/armor/xxdress");
		ww.setVariant(101);
		this.m.Items.equip(ww);
		local rr = this.Math.rand(1, 2)
		if (rr == 1)
		{
			ww = this.new("scripts/items/helmets/mouth_piece");
			ww.setVariant(45);
		}
		else
		{
			ww = this.new("scripts/items/helmets/headscarf");
			ww.setVariant(44);
		}
		this.m.Items.equip(ww);
	}

	function onAppearanceChanged( _appearance, _setDirty = true )
	{
		this.actor.onAppearanceChanged(_appearance, _setDirty);
		local a = this.getSprite("armor");
		local h = this.getSprite("helmet");
		a.varyColor(0.5, 0.5, 0.5);
		h.Color = a.Color;
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

