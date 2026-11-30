this.xxitem_mantlet_skill <- this.inherit("scripts/skills/skill", {
	m = {	},
	function create()
	{
		this.m.ID = "actives.mantlet_drop";
		this.m.Name = "Discard Mantlet";
		this.m.Description = "Casting this skill on yourself discards your currently equipped mantlet.";
		this.m.Icon = "skills/active_20.png";
		this.m.IconDisabled = "skills/active_20_sw.png";
		this.m.Overlay = "active_09";
		this.m.SoundOnUse = [
			"sounds/combat/split_shield_01.wav",
			"sounds/combat/split_shield_02.wav",
			"sounds/combat/split_shield_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.ActionPointCost = 0;
		this.m.FatigueCost = 1;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		local ii = _user.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
		if (ii != null)
		{
			ii.drop(_user.getTile())
		}
		return true;
	}

});

