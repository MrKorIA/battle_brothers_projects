this.xxmob_rogue <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M71;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.Knight.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/xxmonster_a_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.Greatsword);
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInAxes = true;
		b.Hitpoints += 160;
		b.Bravery += 30;
		b.Stamina += 70;
		b.MeleeDefense += 5;
		b.RangedDefense += 10;
		b.Initiative += -15;
		b.MovementAPCostAdditional += 10;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local skilla = this.new("scripts/skills/actives/darkflight");
		skilla.m.ActionPointCost = 3;
		this.m.Skills.add(skilla);
		skilla = this.new("scripts/skills/actives/round_swing");
		skilla.m.Overlay = "active_06";
		skilla.m.DirectDamageMult = 0.2;
		skilla.m.ActionPointCost = 5;
		skilla.m.FatigueCost = 20;
		skilla.m.SoundOnUse = [
			"sounds/combat/swing_01.wav",
			"sounds/combat/swing_02.wav",
			"sounds/combat/swing_03.wav"
		];
		skilla.m.SoundOnHit = [
			"sounds/combat/swing_hit_01.wav",
			"sounds/combat/swing_hit_02.wav",
			"sounds/combat/swing_hit_03.wav"
		];
		this.m.Skills.add(skilla);
		this.m.Skills.add(this.new("scripts/skills/actives/ai_noteamkill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_anticipation"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_duelist"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_head_hunter"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_adrenalin"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		if (this.Math.rand(0, 2) == 1)
		{
			this.getSprite("hair").setBrush("bust_helmet_38");
		}
		else
		{
			this.getSprite("hair").setBrush("bust_helmet_" + this.Math.rand(19, 20));
		}
		this.getSprite("beard").setBrush("bust_helmet_4" + this.Math.rand(5, 6));
		this.getSprite("tattoo_head").setBrush("bust_head_darkeyes_01");
		this.getSprite("tattoo_head").Visible = true;
		this.getSprite("body").setBrush("bust_body_13");
		this.getSprite("tattoo_body").setBrush("bust_body_0" + this.Math.rand(1, 2));
		this.getSprite("tattoo_body").Visible = true;
		this.getSprite("surcoat").setBrush("bust_body_noble_07");
	}

	function assignRandomEquipment()
	{
		local itt = this.new("scripts/items/armor/named/black_leather_armor");
		itt.m.ShowOnCharacter = false;
		itt.m.StaminaModifier = -10;
		itt.m.Condition = 200;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
		itt = this.new("scripts/items/helmets/named/wolf_helmet");
		itt.m.ShowOnCharacter = false;
		itt.m.StaminaModifier = 0;
		itt.m.Condition = 100;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
		itt = this.new("scripts/items/weapons/noble_sword");
		itt.m.ArmamentIcon = "icon_xx_weapon_01";
		itt.m.ArmorDamageMult = 0.9;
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
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

