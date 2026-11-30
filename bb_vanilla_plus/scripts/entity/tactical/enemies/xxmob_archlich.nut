this.xxmob_archlich <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M6;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Bones;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = null;
		this.m.Hairs = null;
		this.m.HairColors = null;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/skeleton_priest_agent");
		this.m.AIAgent.setActor(this);
		this.m.ConfidentMoraleBrush = "icon_confident_orcs";
		this.m.MoraleState = this.Const.MoraleState.Ignore;
		this.m.Sound[this.Const.Sound.ActorEvent.DamageReceived] = [
			"sounds/enemies/skeleton_hurt_01.wav",
			"sounds/enemies/skeleton_hurt_02.wav",
			"sounds/enemies/skeleton_hurt_03.wav",
			"sounds/enemies/skeleton_hurt_04.wav",
			"sounds/enemies/skeleton_hurt_06.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Death] = [
			"sounds/enemies/skeleton_death_01.wav",
			"sounds/enemies/skeleton_death_02.wav",
			"sounds/enemies/skeleton_death_03.wav",
			"sounds/enemies/skeleton_death_04.wav",
			"sounds/enemies/skeleton_death_05.wav",
			"sounds/enemies/skeleton_death_06.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Resurrect] = [
			"sounds/enemies/skeleton_rise_01.wav",
			"sounds/enemies/skeleton_rise_02.wav",
			"sounds/enemies/skeleton_rise_03.wav",
			"sounds/enemies/skeleton_rise_04.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Idle] = [
			"sounds/enemies/skeleton_idle_01.wav",
			"sounds/enemies/skeleton_idle_02.wav",
			"sounds/enemies/skeleton_idle_03.wav",
			"sounds/enemies/skeleton_idle_04.wav",
			"sounds/enemies/skeleton_idle_05.wav",
			"sounds/enemies/skeleton_idle_06.wav"
		];
		this.m.Sound[this.Const.Sound.ActorEvent.Move] = this.m.Sound[this.Const.Sound.ActorEvent.Idle];
		this.m.Sound[this.Const.Sound.ActorEvent.NoDamageReceived] = this.m.Sound[this.Const.Sound.ActorEvent.Idle];
		this.getFlags().add("undead");
		this.getFlags().add("skeleton");
	}

	function playSound( _type, _volume, _pitch = 1.0 )
	{
		if (_type == this.Const.Sound.ActorEvent.Move && this.Math.rand(1, 100) <= 50)
		{
			return;
		}

		this.actor.playSound(_type, _volume, _pitch);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.SkeletonPriest);
		b.TargetAttractionMult = 3.0;
		b.IsAffectedByNight = false;
		b.IsAffectedByInjuries = false;
		b.IsImmuneToBleeding = true;
		b.IsImmuneToPoison = true;
		b.Vision += 20;
		b.Hitpoints += 800;
		b.MeleeDefense += 10;
		b.Bravery += 500;
		b.IsAffectedByNight = false;
		b.IsAffectedByInjuries = false;
		b.IsImmuneToBleeding = true;
		b.IsImmuneToPoison = true;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.m.ActionPointCosts = this.Const.DefaultMovementAPCost;
		this.m.FatigueCosts = this.Const.DefaultMovementFatigueCost;
		this.setAppearance();

		this.getSprite("socket").setBrush("bust_base_undead");
		local body = this.getSprite("body");
		body.setBrush("bust_skeleton_body_03");
		body.Saturation = 0.8;
		if (this.Math.rand(0, 100) < 75)
		{
			body.varySaturation(0.2);
		}
		if (this.Math.rand(0, 100) < 90)
		{
			body.varyColor(0.025, 0.025, 0.025);
		}
		this.m.BloodColor = body.Color;
		this.m.BloodSaturation = body.Saturation;
		local tattoo_body = this.getSprite("tattoo_body");
		tattoo_body.setBrush("bust_desert_noble_03");
		local surcoat = this.getSprite("surcoat");
		surcoat.setBrush("bust_body_72");
		this.getSprite("armor");
		local head = this.getSprite("head");
		head.setBrush("bust_skeleton_head_04");
		head.Color = body.Color;
		head.Saturation = body.Saturation;
		local tattoo_head = this.getSprite("tattoo_head");
		tattoo_head.setBrush("bust_skeleton_face_03");
		tattoo_head.Scale = 0.95;
		local beard = this.getSprite("beard");
		beard.setBrush("bust_skeleton_face_04");
		beard.Scale = 0.95;
		local hair = this.getSprite("hair");
		hair.setBrush("helmet_desert_noble_03");
		hair.Scale = 0.95;
		beard.Visible = true;
		this.getSprite("helmet");
		this.getSprite("helmet_damage");
		local body_dirt = this.getSprite("dirt");
		body_dirt.setBrush("bust_body_dirt_02");
		body_dirt.Visible = this.Math.rand(1, 100) <= 33;
		this.getSprite("status_rooted").Scale = 0.55;
		this.setSpriteOffset("tattoo_head", this.createVec(0, 2));
		this.setSpriteOffset("beard", this.createVec(0, 2));
		this.setSpriteOffset("hair", this.createVec(0, 7));
		this.setAlwaysApplySpriteOffset(true);
		local s = this.new("scripts/skills/actives/horror_skill");
		s.m.MaxRange = 99;
		this.m.Skills.add(s);
		s = this.new("scripts/skills/actives/miasma_skill");
		s.m.MaxRange = 99;
		this.m.Skills.add(s);
		local rrr = 150;
		b.Armor[this.Const.BodyPart.Head] += rrr;
		b.ArmorMax[this.Const.BodyPart.Head] += rrr;
		b.Armor[this.Const.BodyPart.Body] += rrr;
		b.ArmorMax[this.Const.BodyPart.Body] += rrr;
	}

	function onUpdateInjuryLayer()
	{
		local p = this.m.Hitpoints / this.getHitpointsMax();
		if (p < 0.8)
		{
			this.getSprite("body").setBrush("bust_skeleton_body_01");
			this.getSprite("head").setBrush("bust_skeleton_head");
		}
		else
		{
			this.getSprite("body").setBrush("bust_skeleton_body_05");
			this.getSprite("head").setBrush("bust_skeleton_head_04");
		}
		if (p < 0.4)
		{
			this.getSprite("tattoo_body").setBrush("bust_skeleton_body_injured");
			this.getSprite("surcoat").setBrush("bust_body_72_damaged");
		}
		else
		{
			this.getSprite("tattoo_body").setBrush("bust_desert_noble_03");
			this.getSprite("surcoat").setBrush("bust_body_72");
		}
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		this.m.BloodType = this.Const.BloodType.Ash;
		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);

		local flip = this.Math.rand(0, 100) < 50;
		this.m.IsCorpseFlipped = flip;
		if (_tile != null)
		{
			local decal = _tile.spawnDetail("bust_skeleton_vampire_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
			this.spawnTerrainDropdownEffect(_tile);
			local corpse = clone this.Const.Corpse;
			corpse.Faction = this.getFaction();
			corpse.CorpseName = "A " + this.getName();
			corpse.Tile = _tile;
			corpse.IsHeadAttached = true;
			corpse.IsConsumable = true;
			corpse.IsResurrectable = false;
			_tile.Properties.set("Corpse", corpse);
			this.Tactical.Entities.addCorpse(_tile);
		}
	}

	function onTurnEnd()
	{
		this.actor.onTurnEnd();
		if (this.Tactical.Entities.isEnemyRetreating() || this.Tactical.State.isAutoRetreat() || !this.m.IsAlive || this.m.IsDying)
		{
			return;
		}

		local xxtile = this.actor.getTile();
		if (!xxtile.IsOccupiedByActor || xxtile.IsEmpty)
		{
			return;
		}

		// summon undead
		for( local i = 0; i < 2; i = ++i )
		{
			local tiles = [];
			this.Tactical.queryTilesInRange(this.getTile(), 1, 3, false, [], this.onQueryTargetTile, tiles);
			if (tiles.len() > 0)
			{
				local tile = tiles.remove(this.Math.rand(0, tiles.len() - 1));
				local sounds = [
					"sounds/enemies/gruesome_feast_01.wav",
					"sounds/enemies/gruesome_feast_02.wav",
					"sounds/enemies/gruesome_feast_03.wav"
				];
				local spawn;
				if (i == 1)
				{
					spawn = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/xxmob_skull", tile.Coords);
				}
				else
				{
					spawn = this.Tactical.spawnEntity("scripts/entity/tactical/enemies/skeleton_heavy", tile.Coords);
					spawn.m.Items.unequip(this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
					local wps = [
						"pike",
						"longaxe",
						"scimitar",
						"shamshir",
						"oriental/two_handed_saif",
						"oriental/two_handed_scimitar"
					];
					wps = this.new("scripts/items/weapons/" + wps[this.Math.rand(0, wps.len() - 1)]);
					wps.m.IsDroppedAsLoot = false;
					spawn.m.Items.equip(wps);
					wps = [
						"oriental/assassin_robe",
						"oriental/plated_nomad_mail",
						"oriental/stitched_nomad_armor",
						"oriental/leather_nomad_robe",
						"oriental/nomad_robe",
						"oriental/thick_nomad_robe"
					];
					wps = this.new("scripts/items/armor/" + wps[this.Math.rand(0, wps.len() - 1)]);
					wps.m.IsDroppedAsLoot = false;
					spawn.m.Items.equip(wps);
					wps = [
						"oriental/assassin_head_wrap",
						"oriental/nomad_leather_cap",
						"oriental/nomad_light_helmet",
						"oriental/nomad_reinforced_helmet",
						"oriental/leather_head_wrap",
						"oriental/nomad_head_wrap",
						"oriental/nomad_head_wrap"
					];
					wps = this.new("scripts/items/helmets/" + wps[this.Math.rand(0, wps.len() - 1)]);
					wps.m.IsDroppedAsLoot = false;
					spawn.m.Items.equip(wps);
					spawn.getSkills().add(this.new("scripts/skills/effects/adrenaline_effect"));
					spawn.m.Name = this.Const.Strings.FT.M82;
					for( local i = 0; i < this.Const.Tactical.RaiseUndeadParticles2.len(); i = ++i )
					{		
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.RaiseUndeadParticles2[i].Brushes, tile, this.Const.Tactical.RaiseUndeadParticles2[i].Delay, this.Const.Tactical.RaiseUndeadParticles2[i].Quantity, this.Const.Tactical.RaiseUndeadParticles2[i].LifeTimeQuantity, this.Const.Tactical.RaiseUndeadParticles2[i].SpawnRate, this.Const.Tactical.RaiseUndeadParticles2[i].Stages);
					}
				}
				spawn.setFaction(this.getFaction());
				spawn.m.XP = 0;
				local allies = this.Tactical.Entities.getInstancesOfFaction(this.getFaction());
				local selfkill = this.new("scripts/skills/effects/ai_selfkill_effect");
				spawn.m.Skills.add(selfkill);
				selfkill.setTurns(5);
				this.Sound.play(sounds[this.Math.rand(0, sounds.len() - 1)], 1.5, tile.Pos);
			}
			else
			{
				break;
			}
		}
	}

	function onQueryTargetTile(_tile, _tag)
	{
		if (_tile == null)
		{
			return;
		}
		if (!this.Tactical.isValidTileSquare(_tile.Coords.X, _tile.Coords.Y))
		{
			return;
		}
		if (_tile.Type == this.Const.Tactical.TerrainType.Impassable)
		{
			return;
		}
		if (!_tile.IsEmpty)
		{
			return;
		}
		_tag.push(_tile);
	}

});

