this.sbq23_rebuild_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Skillcharge = 1,
		SkillchargeMax = 1
	},
	function create()
	{
		this.m.ID = "actives.sbq23_rebuild_skill";
		this.m.Name = "130. Rebuild";
		this.m.Description = "Restores your hitpoints, helmet and armor durability to 50% of their maximum. Gain confused for 3 turns.";
		this.m.Icon = "ui/xx88.png";
		this.m.IconDisabled = "ui/xx88_sw.png";
		this.m.SoundOnUse = [
			"sounds/ambience/buildings/temple_bell_00.wav"
		];
		this.m.SoundVolume = 1.9;
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 20;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function getTooltip()
	{
		local ret = this.getDefaultTooltip();
		ret.push({
			id = 4,
			type = "text",
			icon = "ui/icons/special.png",
			text = "When your reputation is Dreaded(0-9) or Saintly(90-100): Fully restores, Reduces confused duration. (Current reputation score: " + this.World.Assets.getMoralReputation() + ")"
		});
		ret.push({
			id = 5,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Can be used [color=#8f1e1e]" + this.m.Skillcharge + "[/color] more times in this battle."
		});
		return ret;
	}


	function onUse( _user, _targetTile )
	{
		this.m.Skillcharge = this.m.Skillcharge - 1;
		local aa = _user.getHitpointsMax() * 0.5;
		local bb = 1;
		local ss = this.new("scripts/skills/effects/ai_confuse_effect");
		if (this.World.Assets.getMoralReputation() <= 9.0 || this.World.Assets.getMoralReputation() >= 90.0)
		{
			bb = 2;
			ss.m.TurnsLeft = 1;
		}
		else
		{
			ss.m.TurnsLeft = 3;
		}
		_user.getSkills().add(ss);
		if (_user.getHitpoints() < aa * bb)
		{
			_user.setHitpoints(aa * bb);
		}
		local items = _user.getItems().getAllItems();
		foreach( item in items )
		{
			local slotType = item.getSlotType();
			if (slotType == this.Const.ItemSlot.Head || slotType == this.Const.ItemSlot.Body)
			{
				aa = item.getConditionMax() * 0.5;
				if (item.getCondition() <  aa * bb)
				{
					item.setCondition(aa * bb);
				}
				aa = item.getArmorMax() * 0.5;
				if (item.getArmor() <  aa * bb)
				{
					item.setArmor(aa * bb);
				}
			}
		}
		local fakeb = this.new("scripts/skills/actives/ai_fakebuff");
		fakeb.m.Overlay = "";
		_user.getSkills().add(fakeb);
		this.Sound.play("sounds/combat/taunt_0" + this.Math.rand(2, 3) + ".wav", 1.5, _user.getPos(), 1.2);
		local effect = {
			Delay = 0,
			Quantity = 10,
			LifeTimeQuantity = 200,
			SpawnRate = 500,
			Brushes = [
				"sparkleflare_1",
				"sparkleflare_2"
			],
			Stages = [
				{
					LifeTimeMin = 0.2,
					LifeTimeMax = 0.4,
					ColorMin = this.createColor("fff4d9cc"),
					ColorMax = this.createColor("ffe091cc"),
					ScaleMin = 0.8,
					ScaleMax = 1.2,
					RotationMin = 0,
					RotationMax = 300,
					VelocityMin = 0,
					VelocityMax = 5,
					DirectionMin = this.createVec(-0.1, -0.1),
					DirectionMax = this.createVec(0.1, 0.1),
					SpawnOffsetMin = this.createVec(-50, -50),
					SpawnOffsetMax = this.createVec(50, 50),
					ForceMin = this.createVec(-20, -20), 
					ForceMax = this.createVec(20, 20)
				},
				{
					LifeTimeMin = 0.1,
					LifeTimeMax = 0.5,
					ColorMin = this.createColor("ffffff88"),
					ColorMax = this.createColor("ffffff00"),
					ScaleMin = 0.1,
					ScaleMax = 0.2,
					VelocityMin = 0,
					VelocityMax = 0,
					ForceMin = this.createVec(0, 0),
					ForceMax = this.createVec(0, 0)
				}
			]
		};
		this.Tactical.spawnParticleEffect(false, effect.Brushes, _user.getTile(), effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 40));
		return true;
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

	function onCombatFinished()
	{
		this.m.Skillcharge = this.m.SkillchargeMax;
	}

});

