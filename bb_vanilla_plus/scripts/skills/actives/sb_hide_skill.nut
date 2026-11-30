this.sb_hide_skill <- this.inherit("scripts/skills/skill", {
	m = {	},
	function create()
	{
		this.m.ID = "actives.sb_hide_skill";
		this.m.Name = "Скрытность";
		this.m.Description = "Скрывайтесь и избегайте атак противника до следующего хода. Враги не реагируют на движение, пока действует этот эффект. (Игнорируйте ZOC)";
		this.m.Icon = "ui/xx32.png";
		this.m.IconDisabled = "ui/xx32_sw.png";
		this.m.SoundOnUse = [
			"sounds/combat/perfect_focus_01.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted + 228;
		this.m.IsSerialized = true;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsWeaponSkill = false;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 15;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}


	function getTooltip()
	{
		local ret = this.getDefaultUtilityTooltip();
		if (this.Tactical.isActive() && this.getContainer().getActor().getTile().hasZoneOfControlOtherThan(this.getContainer().getActor().getAlliedFactions()))
		{
			ret.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=" + this.Const.UI.Color.NegativeValue + "]Can not be used because this character is engaged in melee[/color]"
			});
		}
		return ret;
	}

	function onUpdate( _properties )
	{
		if (this.Tactical.isActive())
		{
			local actor = this.getContainer().getActor();
			if (this.getContainer().hasSkill("terrain.hidden"))
			{
				actor.setAlpha(111);
				_properties.TargetAttractionMult *= 0;
				_properties.DamageTotalMult += 0.15;
				_properties.DamageReceivedTotalMult *= 0.85;
			}
			else
			{
				actor.setAlpha(255);
			}
		}
	}

	function onUse( _user, _targetTile )
	{
		local ut = _user.getTile();
		ut.clear();
		ut.IsHidingEntity = true;
		ut.spawnDetail("hiding_ferns_01_back");
		ut.spawnDetail("hiding_shrubbery_01_back");
		ut.spawnDetail("detail_fern_0" + this.Math.rand(1, 2));
		ut.spawnDetail("hiding_ferns_01_front");
		ut.Type = 0;
		this.MapGen.get("tactical.tile.earth1").onFirstPass({
			X = ut.SquareCoords.X,
			Y = ut.SquareCoords.Y,
			W = 1,
			H = 1,
			IsEmpty = true,
			SpawnObjects = false,
			ChanceToSpawnObject = 0
		});
		this.m.Container.add(this.new("scripts/skills/terrain/hidden_effect"));
		foreach( i in _user.getItems().getAllItems() )
		{
			i.updateAppearance();
		}
		_user.getSkills().update();
		_user.setDirty(true);
		if (this.Tactical.TurnSequenceBar.getActiveEntity() != null)
		{
			this.Tactical.TurnSequenceBar.getActiveEntity().updateVisibilityForFaction();
		}
		return true;
	}

	function isUsable()
	{
		if (!this.skill.isUsable())
		{
			return false;
		}
		else if (this.getContainer().getActor().getTile().hasZoneOfControlOtherThan(this.getContainer().getActor().getAlliedFactions()))
		{
			return false;
		}
		else if (this.getContainer().hasSkill("terrain.hidden"))
		{
			return false;
		}
		return true;
	}

});

