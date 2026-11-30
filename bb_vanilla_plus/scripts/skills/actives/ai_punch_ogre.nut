this.ai_punch_ogre <- this.inherit("scripts/skills/skill", {
	m = {	
		Rage = false
	},
	function create()
	{
		this.m.ID = "actives.ai_punch";
		this.m.Name = "Crushing Sweep";
		this.m.Overlay = "active_06";
		this.m.SoundOnUse = [
			"sounds/combat/shatter_01.wav",
			"sounds/combat/shatter_02.wav",
			"sounds/combat/shatter_03.wav"
		];
		this.m.SoundOnHit = [
			"sounds/enemies/unhold_swipe_hit_01.wav",
			"sounds/enemies/unhold_swipe_hit_02.wav",
			"sounds/enemies/unhold_swipe_hit_04.wav",
			"sounds/enemies/unhold_swipe_hit_05.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.OffensiveTargeted;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsAOE = true;
		this.m.InjuriesOnBody = this.Const.Injury.BluntBody;
		this.m.InjuriesOnHead = this.Const.Injury.BluntHead;
		this.m.DirectDamageMult = 0.4;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 15;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.ChanceDecapitate = 33;
		this.m.ChanceDisembowel = 33;
		this.m.ChanceSmash = 50;
	}

	function onUse( _user, _targetTile )
	{
		if (this.Math.rand(1, 100) <= 55)
		{
			this.m.Rage = true;
		}
		else
		{
			this.m.Rage = false;
		}
		local ret = false;
		local ownTile = this.m.Container.getActor().getTile();
		local soundBackup = [];
		this.spawnAttackEffect(ownTile, this.Const.Tactical.AttackEffectThresh);
		this.spawnAttackEffect(ownTile, this.Const.Tactical.AttackEffectThresh);
		for( local i = 5; i >= 0; i = --i )
		{
			if (!ownTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = ownTile.getNextTile(i);
				if (tile.IsOccupiedByActor && tile.getEntity().isAttackable() && this.Math.abs(tile.Level - ownTile.Level) <= 1 && !tile.getEntity().isAlliedWith(_user))
				{
					if (ret && soundBackup.len() == 0)
					{
						soundBackup = this.m.SoundOnHit;
						this.m.SoundOnHit = [];
					}
					ret = this.attackEntity(_user, tile.getEntity()) || ret;
					if (!_user.isAlive() || _user.isDying())
					{
						break;
					}
				}
			}
		}
		if (ret && this.m.SoundOnHit.len() == 0)
		{
			this.m.SoundOnHit = soundBackup;
		}
		return ret;
	}

	function onQueryTargetTile(_tile, _tag)
	{
		if (_tile == null)
		{
			return;
		}
		if (!this.Tactical.isValidTileSquare(_tile.Coords.X, _tile.Coords.Y))
		{
			return;
		}
		if (_tile.Type == this.Const.Tactical.TerrainType.Impassable)
		{
			return;
		}
		if (!_tile.IsEmpty)
		{
			return;
		}
		if (this.Math.abs(_tag.User.getTile().Level - _tile.Level) > 1)
		{
			return;
		}
		_tag.Tiles.push(_tile);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		local user = this.getContainer().getActor();
		if (_skill == this && this.m.Rage && user != null && user.isAlive() &&  _targetEntity.isAlive())
		{
			if (!_targetEntity.getCurrentProperties().IsImmuneToStun)
			{
				if (_targetEntity.getSkills().hasSkill("effects.stunned"))
				{
					_targetEntity.getSkills().removeByID("effects.stunned");
				}
				local stun = this.new("scripts/skills/effects/stunned_effect");
				local stm = this.Math.rand(1, 3);
				_targetEntity.getSkills().add(stun);
				stun.setTurns(stm);
				if (!_targetEntity.isHiddenToPlayer())
				{
					this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_targetEntity) + " was stunned for " + stm + " turn.");
				}
				local tiles = {
					User = user,
					Tiles = []
				};
				this.Tactical.queryTilesInRange(user.getTile(), 2, 3, false, [], this.onQueryTargetTile, tiles);
				if (tiles.len() > 0)
				{
					this.Tactical.getNavigator().teleport(_targetEntity, tiles.Tiles[this.Math.rand(0, tiles.Tiles.len() - 1)], null, null, false, 2);
				}
			}
		}
	}

});

