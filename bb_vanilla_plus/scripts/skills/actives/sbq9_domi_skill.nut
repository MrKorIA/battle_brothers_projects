this.sbq9_domi_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Skillcharge = 1
	},
	function create()
	{
		this.m.ID = "actives.sbq9_domi_skill";
		this.m.Name = "116. Доминирование в бою";
		this.m.Description = "Накладывает отрицательный эффект на врагов с определенными состояниями на поле боя, уменьшая наносимый урон на 30% и увеличивая получаемый урон на 30%.";
		this.m.Icon = "ui/xx83.png";
		this.m.IconDisabled = "ui/xx83_sw.png";
		this.m.Overlay = "status_effect_106";
		this.m.SoundOnUse = [
			"sounds/combat/perfect_focus_01.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 0;
		this.m.FatigueCost = 20;
	}

	function getTooltip()
	{
		return this.getDefaultUtilityTooltip();
	}

	function onUpdate( _properties )
	{
		if (this.m.Skillcharge == 1)
		{
			this.m.Name = "116. Battle Domination Aura";
			this.m.Description = "While active, consumes 3 Fatigue at the start of a new round to grant a buff to all allies within 2 tiles for this round, increasing all their stats by +3.";
			this.m.Icon = "ui/xx83.png";
			this.m.IconDisabled = "ui/xx83_sw.png";
			this.m.FatigueCost = 20;
		}
		else
		{
			this.m.Name = "116. Battle Domination Aura (Deactivate)";
			this.m.Description = "Deactivate this skill.";
			this.m.Icon = "ui/xxcancel.png";
			this.m.IconDisabled = "ui/xxcancel_sw.png";
			this.m.FatigueCost = 0;
		}
	}

	function onUse( _user, _targetTile )
	{
		if (_user.hasSprite("sbq8_domi"))
		{
			_user.getSprite("sbq8_domi").Visible = false;
			_user.removeSprite("sbq8_domi");
		}
		if (this.m.Skillcharge == 1)
		{
			this.m.Skillcharge = 0;
			_user.addSprite("sbq8_domi");
			_user.getSprite("sbq8_domi").setBrush("xxdomiaura");
			_user.getSprite("sbq8_domi").Visible = true;
			_user.getSprite("sbq8_domi").Scale = 1.2;
			_user.setSpriteOffset("sbq8_domi", this.createVec(0, -10));
		}
		else
		{
			this.m.Skillcharge = 1;
		}
		return true;
	}

	function onNewRound()
	{
		if (this.m.Skillcharge == 0)
		{
			local actor = this.getContainer().getActor();
			this.applyFatigueDamage(actor, 3);
			local allies = this.Tactical.Entities.getInstancesOfFaction(actor.getFaction());
			foreach( a in allies )
			{
				if (a.getID() == actor.getID() || actor.getTile().getDistanceTo(a.getTile()) > 2)
				{
					continue;
				}
				a.getSkills().add(this.new("scripts/skills/effects/sbq8_domi_effect"));
			}
		}
	}

	function onCombatFinished()
	{
		this.m.Skillcharge = 1;
		local actor = this.getContainer().getActor();
		if (actor.hasSprite("sbq8_domi"))
		{
			actor.getSprite("sbq8_domi").Visible = false;
			actor.removeSprite("sbq8_domi");
		}
	}

});

