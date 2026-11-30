this.xxmob_dullahan <- this.inherit("scripts/entity/tactical/human", {
	m = {
		BackupFaction = 0,
		DistortTargetA = null,
		DistortTargetPrevA = this.createVec(0, 0),
		DistortAnimationStartTimeA = 0,
		IsFlipping = false
	},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M30;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.None;
		this.m.MoraleState = this.Const.MoraleState.Ignore;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = null;
		this.m.Hairs = null;
		this.m.HairColors = null;
		this.m.Beards = null;
		this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived] = [
			"sounds/enemies/zombie_hurt_01.wav",
			"sounds/enemies/zombie_hurt_02.wav",
			"sounds/enemies/zombie_hurt_03.wav",
			"sounds/enemies/zombie_hurt_04.wav",
			"sounds/enemies/zombie_hurt_05.wav",
			"sounds/enemies/zombie_hurt_06.wav",
			"sounds/enemies/zombie_hurt_07.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Death] = [
			"sounds/enemies/zombie_death_01.wav",
			"sounds/enemies/zombie_death_02.wav",
			"sounds/enemies/zombie_death_03.wav",
			"sounds/enemies/zombie_death_04.wav",
			"sounds/enemies/zombie_death_05.wav",
			"sounds/enemies/zombie_death_06.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Flee] = this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
		this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived] = this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
		this.m.Sound[this.Const.Sound.ActorEvent.Fatigue] = this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived];
		this.getFlags().add("undead");
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Flee);
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
		this.m.ConfidentMoraleBrush = "icon_confident_orcs";
	}

	function onInit()
	{
		this.human.onInit();
		this.setRenderCallbackEnabled(true);
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsImmuneToBleeding = true;
		b.IsImmuneToPoison = true;
		b.IsImmuneToFire = true;
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInAxes = true;
		b.IsSpecializedInMaces = true;
		b.IsSpecializedInFlails = true;
		b.IsSpecializedInThrowing = true;
		b.IsSpecializedInHammers = true;
		b.IsSpecializedInSpears = true;
		b.IsSpecializedInCleavers = true;
		b.IsAffectedByLosingHitpoints = false;
		b.IsAffectedByFleeingAllies = false;
		b.IsAffectedByDyingAllies = false;
		b.IsAffectedByFreshInjuries = false;
		b.IsAffectedByInjuries = false;
		b.IsAffectedByNight = false;
		b.Hitpoints += 245;
		b.Bravery += 100;
		b.Stamina += 200;
		b.MeleeSkill += 20;
		b.RangedSkill += 20;
		b.MeleeDefense += 5;
		b.Initiative += -50;
		b.Armor[this.Const.BodyPart.Body] += 400;
		b.ArmorMax[this.Const.BodyPart.Body] += 400;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local xxtype = [
			"bust_body_48",
			"bust_body_51",
			"bust_body_54",
			"bust_body_57"
		];
		xxtype = xxtype[this.Math.rand(0, xxtype.len() - 1)]
		this.getSprite("body").setBrush(xxtype);
		this.getSprite("body").Color = this.createColor("#edeeff");
		this.getSprite("body").varySaturation(0.2);
		this.getSprite("body").varyColor(0.05, 0.05, 0.05);
		this.getSprite("injury_body").setBrush(this.getSprite("body").getBrush().Name + "_damaged");
		this.getSprite("injury_body").Color = this.getSprite("body").Color;
		this.getSprite("injury_body").Saturation = this.getSprite("body").Saturation;
		this.getSprite("surcoat").setBrush("bust_body_7" + this.Math.rand(4, 7));
		this.getSprite("head").setBrush("zombify_no_head");
		this.getSprite("head").Scale = 0.9;
		this.getSprite("hair").setBrush("bust_ghosthead_01");
		this.getSprite("hair").varySaturation(0.2);
		this.getSprite("hair").varyColor(0.05, 0.05, 0.05);
		this.getSprite("hair").Alpha = 200;
		this.setSpriteOffset("arms_icon", this.createVec(10, 0));
		this.setAlwaysApplySpriteOffset(true);
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_steel_brow"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fearsome"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_bonushit"));
	}

	function onUpdateInjuryLayer()
	{
		local p = this.m.Hitpoints / this.getHitpointsMax();
		this.getSprite("hair").Alpha = this.Math.max(p * 200, 20);
		if (p < 0.5)
		{
			this.getSprite("injury_body").Visible = true;
		}
	}

	function onRender()
	{
		this.actor.onRender();
		if (this.m.DistortTargetA == null)
		{
			this.m.DistortTargetA = this.m.IsFlipping ? this.createVec(0, 1.0) : this.createVec(0, -1.0);
			this.m.DistortAnimationStartTimeA = this.Time.getVirtualTimeF() - this.Math.rand(10, 100) * 0.01;
		}
		if (this.moveSpriteOffset("hair", this.m.DistortTargetPrevA, this.m.DistortTargetA, 2.0, this.m.DistortAnimationStartTimeA))
		{
			this.m.DistortAnimationStartTimeA = this.Time.getVirtualTimeF();
			this.m.DistortTargetPrevA = this.m.DistortTargetA;
			this.m.DistortTargetA = this.m.IsFlipping ? this.createVec(0, 1.0) : this.createVec(0, -1.0);
			this.m.IsFlipping = !this.m.IsFlipping;
		}
	}

	function assignRandomEquipment()
	{
		local weapons = [
			"weapons/named/named_cleaver",
			"weapons/named/named_mace",
			"weapons/named/named_warhammer",
			"weapons/named/named_spear",
			"weapons/named/named_three_headed_flail",
			"weapons/named/named_sword",
			"weapons/named/named_flail",
			"weapons/named/named_axe"
		];
		this.m.Items.equip(this.new("scripts/items/" + weapons[this.Math.rand(0, weapons.len() - 1)]));
		this.m.Items.equip(this.new("scripts/items/shields/named/xxmob_shield_elemental"));
		local ii = this.new("scripts/items/weapons/named/named_throwing_axe");
		ii.m.Ammo = 10;
		this.m.Items.addToBag(ii);
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.m.BackupFaction = this.getFaction();
		this.Sound.play("sounds/enemies/horrific_scream_01.wav", this.Const.Sound.Volume.Skill * 0.8, this.getTile().Pos);
		if (_tile != null)
		{
			this.m.BloodType = this.Const.BloodType.Ash;
			local flip = this.Math.rand(0, 100) < 50;
			this.m.IsCorpseFlipped = flip;
			local decal = _tile.spawnDetail("bust_naked_body_00_dead", this.Const.Tactical.DetailFlag.Corpse, flip);
			decal.Scale = 0.95;
			decal.setBrightness(0.1);

			decal = _tile.spawnDetail(this.getSprite("body").getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip);
			decal.Color = this.getSprite("body").Color;
			decal.Saturation = this.getSprite("body").Saturation;
			decal.Scale = 0.9;
			this.spawnTerrainDropdownEffect(_tile);
			local corpse = clone this.Const.Corpse;
			corpse.Faction = this.getFaction();
			corpse.CorpseName = "A " + this.getName();
			corpse.Tile = _tile;
			corpse.Armor = this.m.BaseProperties.Armor;
			corpse.Items = this.getItems();
			corpse.IsHeadAttached = true;
			corpse.IsConsumable = true;
			corpse.IsResurrectable = false;
			_tile.Properties.set("Corpse", corpse);
			this.Tactical.Entities.addCorpse(_tile);
		}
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
		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
	}

	function onAfterDeath( _tile )
	{
		if (_tile != null && _tile.IsEmpty)
		{
			local rock = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/ghost", _tile.Coords);
			rock.setFaction(this.m.BackupFaction);
		}
	}

	function onTurnStart()
	{
		this.actor.onTurnStart();
		if (this.Tactical.Entities.isEnemyRetreating() || this.Tactical.State.isAutoRetreat() || !this.m.IsAlive || this.m.IsDying || this.m.Skills.hasSkill("perk.head_hunter"))
		{
			return;
		}
		if (this.Math.rand(1, 100) <= 50)
		{
			return;
		}
		this.m.Items.equip(this.new("scripts/items/shields/named/xxmob_shield_elemental"));
		this.m.Skills.add(this.new("scripts/skills/effects/stunned_effect"));
		this.actor.setHitpoints(this.Math.max(this.actor.getHitpoints() - 30, 1));
		if (this.actor.getTile().IsVisibleForPlayer)
		{
			for( local i = 0; i < this.Const.Tactical.RaiseUndeadParticles.len(); i = ++i )
			{
				this.Tactical.spawnParticleEffect(false, this.Const.Tactical.RaiseUndeadParticles[i].Brushes, this.actor.getTile(), this.Const.Tactical.RaiseUndeadParticles[i].Delay, this.Const.Tactical.RaiseUndeadParticles[i].Quantity, this.Const.Tactical.RaiseUndeadParticles[i].LifeTimeQuantity, this.Const.Tactical.RaiseUndeadParticles[i].SpawnRate, this.Const.Tactical.RaiseUndeadParticles[i].Stages);
			}
			this.actor.getSprite("shield_icon").Alpha = 0;
			this.actor.getSprite("shield_icon").fadeIn(900);
			this.Sound.play("sounds/enemies/zombie_rise_0" + this.Math.rand(1, 4) + ".wav", 1.0, this.actor.getTile().Pos);
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(this.actor) + " restored the broken shield");
		}
	}

});

