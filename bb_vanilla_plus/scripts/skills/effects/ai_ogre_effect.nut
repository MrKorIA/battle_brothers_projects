this.ai_ogre_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Damage = 1,
		LastRoundApplied = 0
	},
	function create()
	{
		this.m.ID = "effects.ai_ogre_effect";
		this.m.Name = "Болезнь огров (" + this.m.Damage + " Stack)";
		this.m.KilledString = "Умер от болезни огров";
		this.m.Icon = "skills/status_effect_54.png";
		this.m.IconMini = "status_effect_54_mini";
		this.m.Overlay = "status_effect_54";
		this.m.Type = this.Const.SkillType.StatusEffect | this.Const.SkillType.DamageOverTime;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getDescription()
	{
		return "At 5 or more stacks, deals 7 damage per stack at turn end. Removed if The Ogre is not within 4 tiles.";
	}

	function applyDamage()
	{
		local actor = this.getContainer().getActor();
		local mytile = actor.getTile();
		local actors = this.Tactical.Entities.getAllInstances();
		local hasNearbyOgre = false;
		foreach (i in actors)
		{
			foreach (a in i)
			{
				if (a.getID() == actor.getID())
				{
					continue;
				}
				if (!a.isAlliedWith(actor) && a.getFlags().has("xxmob_ogre") && mytile.getDistanceTo(a.getTile()) <= 4)
				{
					hasNearbyOgre = true;
					break;
				}
			}
			if (hasNearbyOgre)
			{
				break;
			}
		}
		if (!hasNearbyOgre)
		{
			this.removeSelf();
			return;
		}
		else if (this.m.LastRoundApplied != this.Time.getRound() && this.m.Damage >= 5)
		{
			this.m.LastRoundApplied = this.Time.getRound();
			this.spawnIcon("status_effect_54", actor.getTile());
			local hitInfo = clone this.Const.Tactical.HitInfo;
			hitInfo.DamageRegular = this.m.Damage * 7;
			hitInfo.DamageDirect = 1.0;
			hitInfo.BodyPart = this.Const.BodyPart.Body;
			hitInfo.BodyDamageMult = 1.0;
			hitInfo.FatalityChanceMult = 0.0;
			actor.onDamageReceived(actor, this, hitInfo);
		}
	}

	function onRefresh()
	{
		++this.m.Damage;
		this.m.Name = "Болезнь огра (" + this.m.Damage + " Стек)";
	}

	function onTurnEnd()
	{
		this.applyDamage();
	}

	function onWaitTurn()
	{
		this.applyDamage();
	}

});

