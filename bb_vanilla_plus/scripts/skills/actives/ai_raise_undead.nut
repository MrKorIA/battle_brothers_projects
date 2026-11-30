this.ai_raise_undead <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.raise_undead";
		this.m.Name = "Поднять нежить";
		this.m.Description = "";
		this.m.Icon = "skills/active_26.png";
		this.m.IconDisabled = "skills/active_01_sw.png";
		this.m.Overlay = "active_26";
		this.m.SoundOnHit = [
			"sounds/enemies/necromancer_01.wav",
			"sounds/enemies/necromancer_02.wav",
			"sounds/enemies/necromancer_03.wav"
		];
		this.m.SoundVolume = 1.2;
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.UtilityTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsTargetingActor = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 3;
		this.m.FatigueCost = 10;
		this.m.MinRange = 1;
		this.m.MaxRange = 99;
		this.m.MaxLevelDifference = 4;
	}

	function onVerifyTarget( _originTile, _targetTile )
	{
		if (!this.skill.onVerifyTarget(_originTile, _targetTile))
		{
			return false;
		}

		if (!_targetTile.IsCorpseSpawned)
		{
			return false;
		}

		if (!_targetTile.Properties.get("Corpse").IsResurrectable)
		{
			return false;
		}

		if (!_targetTile.IsEmpty)
		{
			return false;
		}

		return true;
	}

	function spawnUndead( _user, _tile )
	{
		local p = _tile.Properties.get("Corpse");
		p.Faction = _user.getFaction();
		local e = this.Tactical.Entities.onResurrect(p, true);
		if (e != null)
		{
			e.getSprite("socket").setBrush(_user.getSprite("socket").getBrush().Name);
		}
		if (e.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand) == null && this.Math.rand(1, 100) <= 70)
		{
			local item;
			if (e.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand) == null && this.Math.rand(1, 100) <= 70)
			{
				local w = [
					"oriental/two_handed_saif",
					"barbarians/heavy_rusty_axe",
					"woodcutters_axe",
					"two_handed_wooden_hammer",
					"pitchfork",
					"warfork",
					"spetum",
					"pike",
					"pike",
					"longaxe",
					"longsword"
				];
				item = this.new("scripts/items/weapons/" + w[this.Math.rand(0, w.len() - 1)]);
			}
			else
			{
				local w = [
					"ancient/ancient_sword",
					"shortsword",
					"wooden_stick",
					"boar_spear",
					"boar_spear",
					"hand_axe",
					"morning_star",
					"arming_sword"
				];
				item = this.new("scripts/items/weapons/" + w[this.Math.rand(0, w.len() - 1)]);
			}
			item.m.IsDroppedAsLoot = false;
			e.getItems().equip(item);
		}
	}

	function onUse( _user, _targetTile )
	{
		if (_targetTile.IsVisibleForPlayer)
		{
			if (this.Const.Tactical.RaiseUndeadParticles.len() != 0)
			{
				for( local i = 0; i < this.Const.Tactical.RaiseUndeadParticles.len(); i = ++i )
				{
					this.Tactical.spawnParticleEffect(true, this.Const.Tactical.RaiseUndeadParticles[i].Brushes, _targetTile, this.Const.Tactical.RaiseUndeadParticles[i].Delay, this.Const.Tactical.RaiseUndeadParticles[i].Quantity, this.Const.Tactical.RaiseUndeadParticles[i].LifeTimeQuantity, this.Const.Tactical.RaiseUndeadParticles[i].SpawnRate, this.Const.Tactical.RaiseUndeadParticles[i].Stages);
				}
			}

			if (_user.isDiscovered() && (!_user.isHiddenToPlayer() || _targetTile.IsVisibleForPlayer))
			{
				this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_user) + " uses Raise Undead");

				if (this.m.SoundOnHit.len() != 0)
				{
					this.Sound.play(this.m.SoundOnHit[this.Math.rand(0, this.m.SoundOnHit.len() - 1)], this.Const.Sound.Volume.Skill * 1.2, _user.getPos());
				}
			}
		}
		this.spawnUndead(_user, _targetTile);
		return true;
	}

});

