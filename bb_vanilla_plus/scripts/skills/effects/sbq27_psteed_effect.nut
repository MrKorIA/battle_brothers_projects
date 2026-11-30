this.sbq27_psteed_effect <- this.inherit("scripts/skills/skill", {
	m = {
		TurnsLeft = 5
	},
	function create()
	{
		this.m.ID = "effects.sb_wolfride_effect";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = true;
		this.m.IsRemovedAfterBattle = true;
	}

	function onUpdate( _properties )
	{
		_properties.MovementAPCostAdditional -= 1;
		_properties.MovementFatigueCostMult *= 0;
		_properties.MeleeDefense -= 10;
		_properties.RangedDefense -= 10;
	}

	function onTurnEnd()
	{
		this.m.TurnsLeft = this.m.TurnsLeft - 1;
		if (this.m.TurnsLeft <= 0)
		{
			this.removeSelf();
		}
	}

	function onAdded()
	{
		local actor = this.getContainer().getActor();
		actor.addSprite("psteed");
		actor.getSprite("psteed").setBrush("xxhorse_100");
		actor.getSprite("psteed").Visible = true;
		actor.setSpriteOffset("psteed", this.createVec(1, 1));
		if (actor.hasSprite("arms_icon"))
		{
			actor.removeSprite("arms_icon");
			actor.addSprite("arms_icon")
			actor.getItems().updateAppearance();
		}
		actor.setAlwaysApplySpriteOffset(true);
	}

	function onRemoved()
	{
		local actor = this.getContainer().getActor();
		if (actor.hasSprite("psteed"))
		{
			actor.getSprite("psteed").Visible = false;
			actor.removeSprite("psteed");
		}
	}

});

