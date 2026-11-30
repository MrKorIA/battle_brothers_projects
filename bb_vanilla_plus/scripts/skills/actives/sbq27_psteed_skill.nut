this.sbq27_psteed_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Cooldown = 5,
		Skillcool = 5
	},
	function create()
	{
		this.m.ID = "actives.sbq27_psteed_skill";
		this.m.Name = "134. Riding a Phantom Steed";
		this.m.Description = "Summon and ride a phantom steed.";
		this.m.Icon = "ui/xx91.png";
		this.m.IconDisabled = "ui/xx91_sw.png";
		this.m.SoundOnUse = [
			"sounds/combat/rally_the_troops_01.wav"
		];
		this.m.SoundVolume = 0.9;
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
		local actor = this.getContainer().getActor();
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Movement costs 1 less AP, Causes no fatigue from movement, -10 Melee and Ranged Defense"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Lasts for 5 turns"
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Cooldown : 5 turn \nCooldown left: [color=#8f1e1e]" + this.Math.max(0, (this.m.Cooldown - this.m.Skillcool)) + "[/color] turn"
			}
		];
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		this.m.Skillcool = 0;
		this.m.Container.add(this.new("scripts/skills/effects/sbq27_psteed_effect"));
		return true;
	}

	function isHidden()
	{
		if (this.m.Container.getActor().isPlacedOnMap())
		{
			local actorsk = this.getContainer();
			if (actorsk.hasSkill("effects.sb_wolfride_effect") || actorsk.hasSkill("effects.xxitem_horse_skill"))
			{
				return true;
			}
			local item = this.getContainer().getActor().getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
			if (item != null && item.getID() == "shield.xxmantlet_shield")
			{
				return true;
			}
			return false;
		}
		return false;
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}
		else
		if (this.m.Skillcool < this.m.Cooldown)
		{
			return false;
		}
		local actor = this.getContainer().getActor();
		if (actor.getSkills().hasSkill("effects.sb_wolfride_effect") || actor.getSkills().hasSkill("effects.xxitem_horse_skill"))
		{
			return false;
		}
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
		if (item != null && item.getID() == "shield.xxmantlet_shield")
		{
			return false;
		}
		return true;
	}

	function onTurnStart()
	{
		this.m.Skillcool = this.m.Skillcool + 1;
	}

	function onCombatFinished()
	{
		this.m.Skillcool = this.m.Cooldown;
	}

});

