this.sb_great_skill <- this.inherit("scripts/skills/skill", {
	m = {
		SkillFire = 0,
		Skillcharge = 1,
		SkillchargeMax = 1
	},
	function create()
	{
		this.m.ID = "actives.sb_great_skill";
		this.m.Name = "31. Великое пробуждение";
		this.m.Description = "51% вероятность того, что заклинатель получит следующие эффекты: наносит урон от навыков дальнего боя ближайшим врагам. Стоимость навыков снижена вдвое на 1 ход.";
		this.m.Icon = "ui/xx42.png";
		this.m.IconDisabled = "ui/xx42_sw.png";
		this.m.SoundOnUse = [
			"sounds/combat/rage_01.wav",
			"sounds/combat/rage_02.wav"
		];
		this.m.SoundOnHit = [
			"sounds/enemies/lindwurm_tail_slam_hit_01.wav",
			"sounds/enemies/lindwurm_tail_slam_hit_03.wav"
		];
		this.m.SoundVolume = 1.1;
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsAOE = true;
		this.m.IsRanged = true;
		this.m.IsUsingHitchance = false;
		this.m.InjuriesOnBody = this.Const.Injury.BluntBody;
		this.m.InjuriesOnHead = this.Const.Injury.BluntHead;
		this.m.DirectDamageMult = 0.5;
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 25;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function getTooltip()
	{
		local ret = this.getDefaultTooltip();
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Lone Wolf (perk) : Each perk increases the usage limit and range of this skill by +1."
		});
		if (this.Tactical.isActive())
		{
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle."
			});
		}
		else
		{
			local rr = 1;
			if (this.getContainer().getActor().getSkills().hasSkill("perk.lone_wolf"))
			{
				rr = rr + 1;
			}
			ret.push({
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Can be used [color=#8f1e1e]" + rr + "[/color] more times in this battle."
			});
		}
		return ret;
	}

	function onUpdate( _properties )
	{
		local rr = 1;
		if (this.getContainer().getActor().getSkills().hasSkill("perk.lone_wolf"))
		{
			rr = rr + 1;
		}
		this.m.SkillchargeMax = rr;
	}

	function onUse( _user, _targetTile )
	{
		this.m.Skillcharge = this.m.Skillcharge - 1;
		this.m.SkillFire = 1;
		this.getContainer().getActor().setActionPoints(0);
		return true;
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		if (actor.isAlive() && this.m.SkillFire == 1)
		{
			local ownTile = actor.getTile();
			this.m.SkillFire = 0;
			this.m.Container.add(this.new("scripts/skills/effects/sb_great_effect"));
			for( local i = 0; i < this.Const.Tactical.MortarImpactParticles2.len(); i = ++i )
			{
				this.Tactical.spawnParticleEffect(false, this.Const.Tactical.MortarImpactParticles2[i].Brushes, ownTile, this.Const.Tactical.MortarImpactParticles2[i].Delay, this.Const.Tactical.MortarImpactParticles2[i].Quantity * 0.5, this.Const.Tactical.MortarImpactParticles2[i].LifeTimeQuantity * 0.5, this.Const.Tactical.MortarImpactParticles2[i].SpawnRate, this.Const.Tactical.MortarImpactParticles2[i].Stages, this.createVec(0, 10));
			}
			for( local i = 5; i >= 0; i = --i )
			{
				if (!ownTile.hasNextTile(i))
				{
				}
				else
				{
					local tile = ownTile.getNextTile(i);
					for( local i = 0; i < this.Const.Tactical.DustParticles.len(); i = ++i )
					{
						this.Tactical.spawnParticleEffect(false, this.Const.Tactical.DustParticles[i].Brushes, tile, this.Const.Tactical.DustParticles[i].Delay, this.Const.Tactical.DustParticles[i].Quantity * 0.5, this.Const.Tactical.DustParticles[i].LifeTimeQuantity * 0.5, this.Const.Tactical.DustParticles[i].SpawnRate, this.Const.Tactical.DustParticles[i].Stages, this.createVec(0, -30));
					}
					if (tile.IsOccupiedByActor && tile.getEntity().isAttackable() && !tile.getEntity().isAlliedWith(actor))
					{
						this.attackEntity(actor, tile.getEntity());
						if (!actor.isAlive() || actor.isDying())
						{
							break;
						}
					}
				}
			}
			this.Sound.play("sounds/combat/poison_applied_0" + this.Math.rand(1, 2) + ".wav", 1.5, ownTile.Pos);
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == this)
		{
			_properties.HitChanceMult[this.Const.BodyPart.Head] = 0;
			_properties.HitChanceMult[this.Const.BodyPart.Body] = 1;
			_properties.DamageDirectAdd = 0;
			_properties.DamageDirectMeleeAdd = 0;
			_properties.DamageDirectRangedAdd = 0;
			_properties.DamageDirectMult = 1;
			_properties.DamageRegularMin = 50;
			_properties.DamageRegularMax = 50;
			_properties.DamageArmorMult = 1.0;
		}
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}
		else if (this.m.Skillcharge <= 0)
		{
			return false;
		}
		return true;
	}

	function isHidden()
	{
		if (this.m.Skillcharge > 0)
		{
			return false;
		}

		return true;
	}

	function onCombatStarted()
	{
		this.m.SkillFire = 0;
		this.m.Skillcharge = this.m.SkillchargeMax;
	}

	function onCombatFinished()
	{
		this.m.SkillFire = 0;
		this.m.Skillcharge = this.m.SkillchargeMax;
	}

});

