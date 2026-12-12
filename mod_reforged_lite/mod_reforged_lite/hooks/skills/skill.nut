::ReforgedLite.HooksMod.hook("scripts/skills/skill", function(q) {
	q.m.__RF_SkillCount <- 0;
	q.m.__RF_LastTargetID <- 0;
	q.m.__RF_LastAttackerID <- 0;

	q.RF_isNewSkillUseOrEntity <- { function RF_isNewSkillUseOrEntity( _entity, _isAttacker = false )
	{
		local id = _entity == null ? 0 : _entity.getID();
		if (::Const.SkillCounter == this.m.__RF_SkillCount && id == (_isAttacker ? this.m.__RF_LastAttackerID : this.m.__RF_LastTargetID))
		{
			return false;
		}

		this.m.__RF_SkillCount = ::Const.SkillCounter;
		if (_isAttacker)
		{
			this.m.__RF_LastAttackerID = id;
		}
		else
		{
			this.m.__RF_LastTargetID = id;
		}

		return true;
	}}.RF_isNewSkillUseOrEntity;
});
