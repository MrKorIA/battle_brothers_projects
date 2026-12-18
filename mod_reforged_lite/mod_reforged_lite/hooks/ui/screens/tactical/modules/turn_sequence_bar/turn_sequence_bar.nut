::ReforgedLite.HooksMod.hook("scripts/ui/screens/tactical/modules/turn_sequence_bar/turn_sequence_bar", function(q) {
	q.m.RFLCombatStatsExpanded <- false;

	q.convertEntityToUIData = @(__original) function( _entity, isLastEntity = false )
	{
		local result = __original(_entity, isLastEntity);
		if (result == null) return result;

		if (this.m.CurrentEntities.len() > 0 && this.m.CurrentEntities[0].getID() == _entity.getID())
		{
			try
			{
				result.rflStats <- ::ReforgedLite.TacticalStats.collect(_entity);
				result.rflBagItems <- ::ReforgedLite.TacticalStats.collectBagItems(_entity);
			}
			catch (error)
			{
				::logError("[Reforged Lite] Tactical stats: " + error);
				result.rflStats <- null;
				result.rflBagItems <- null;
			}
		}
		else if (_entity.isPlayerControlled())
		{
			try { ::ReforgedLite.TacticalStats.prepare(_entity); }
			catch (error) { ::logError("[Reforged Lite] Tactical baseline preparation: " + error); }
		}

		return result;
	};

	q.RFL_updateDynamicStats <- function()
	{
		if (this.m.JSHandle == null) return;
		local actor = ::ReforgedLite.TacticalStats.activeEntity();
		if (actor == null || !actor.isPlayerControlled()) return;
		this.m.JSHandle.asyncCall("updateDynamicStats", {
			id = actor.getID(),
			rflStats = ::ReforgedLite.TacticalStats.collect(actor)
		});
	};

	q.RFL_onCombatStatsToggled <- function( _expanded )
	{
		this.m.RFLCombatStatsExpanded = _expanded == true;
	};

	q.RFL_onSwapToItem <- function( _data )
	{
		local entityEntry = this.findEntityByID(this.m.CurrentEntities, _data.entityId);
		if (entityEntry == null || entityEntry.index != 0 || ::Tactical.State.isInputLocked()) return;
		::ReforgedLite.TacticalStats.equipBagItem(entityEntry.entity, _data.idx);
		this.updateEntity(_data.entityId);
	};

	q.removeEntities = @(__original) function()
	{
		this.m.RFLCombatStatsExpanded = false;
		::ReforgedLite.TacticalStats.resetBattle();
		__original();
	};
});

::ReforgedLite.HooksMod.hook("scripts/states/tactical_state", function(q) {
	q.setActionStateBySkill = @(__original) function( _activeEntity, _skill )
	{
		__original(_activeEntity, _skill);
		this.Tactical.TurnSequenceBar.RFL_updateDynamicStats();
	};

	q.executeEntitySkill = @(__original) function( _activeEntity, _targetTile )
	{
		__original(_activeEntity, _targetTile);
		this.Tactical.TurnSequenceBar.RFL_updateDynamicStats();
	};

	q.cancelEntitySkill = @(__original) function( _activeEntity )
	{
		__original(_activeEntity);
		this.Tactical.TurnSequenceBar.RFL_updateDynamicStats();
	};

	q.helper_handleContextualKeyInput = @(__original) function( _key )
	{
		if (_key.getState() == 0 && _key.getKey() == 41 && !this.isInCharacterScreen() && !this.isBattleEnded())
		{
			local bar = this.Tactical.TurnSequenceBar;
			if (bar != null && !bar.isNull() && bar.m.RFLCombatStatsExpanded)
			{
				bar.m.RFLCombatStatsExpanded = false;
				bar.m.JSHandle.asyncCall("setCombatStatsExpanded", false);
				return true;
			}
		}
		return __original(_key);
	};
});

::ReforgedLite.HooksMod.hook("scripts/entity/tactical/actor", function(q) {
	q.onSkillsUpdated = @(__original) function()
	{
		__original();
		local actor = ::ReforgedLite.TacticalStats.activeEntity();
		if (actor != null && actor.getID() == this.getID()) ::Tactical.TurnSequenceBar.RFL_updateDynamicStats();
	};
});
