this.sbp_challenger_skill <- this.inherit("scripts/skills/skill", {
	m = {	},
	function create()
	{
		this.m.ID = "actives.sbp_challenger_skill";
		this.m.Name = "85. Претендент (пассивный)";
		this.m.Icon = "ui/xxp19.png";
		this.m.Description = "+50% Damage when surrounded by 3 or more enemies.";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast + 100;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = true;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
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
			}
		];
		return ret;
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		if (!actor.isPlacedOnMap())
		{
			return;
		}
		local tile = actor.getTile();
		local enemies = 0;
		for (local i = 0; i < 6; i++)
		{
			if (!tile.hasNextTile(i))
			{
			}
			else
			{
				local nt = tile.getNextTile(i);
				if (!nt.IsEmpty)
				{
					local a = nt.getEntity();
					if (a.isAttackable() && !a.isAlliedWith(actor))
					{
						enemies++;
					}
				}
			}
		}
		if (enemies >= 3)
		{
			_properties.DamageTotalMult += 0.5;
		}
	}

});

