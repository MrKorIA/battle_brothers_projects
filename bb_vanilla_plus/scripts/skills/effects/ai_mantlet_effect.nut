this.ai_mantlet_effect <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "effects.ai_mantlet_effect";
		this.m.Name = "Inside the Mantlet";
		this.m.Description = "[color=" + this.Const.UI.Color.PositiveValue + "]+25[/color] Ranged Defense";
		this.m.Icon = "skills/status_effect_03.png";
		this.m.IconMini = "status_effect_03_mini";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function onUpdate( _properties )
	{
		if (!this.getContainer().getActor().isPlacedOnMap())
		{
			this.m.IsHidden = true;
			return;
		}
		local actor = this.getContainer().getActor();
		local myTile = actor.getTile();
		local allies = this.Tactical.Entities.getInstancesOfFaction(actor.getFaction());
		local isInside = false;
		foreach( ally in allies )
		{
			if (ally.getID() == actor.getID() || !ally.isPlacedOnMap())
			{
				continue;
			}
			if (ally.getTile().getDistanceTo(myTile) == 1)
			{
				local item = ally.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
				if (item != null && item.getID() == "shield.xxmantlet_shield")
				{
					isInside = true;
					break;
				}
			}
		}

		if (isInside)
		{
			this.m.IsHidden = false;
			_properties.RangedDefense += 25;
		}
		else
		{
			this.m.IsHidden = true;
		}
	}

});

