::FromTheDeep.HooksMod.hook("scripts/skills/skill_container", function(q) {
	q.add = @(__original) function (_skill, _order = 0)
	{
		if (_skill != null)
		{
			local id = _skill.getID();
			if (::FromTheDeep.Zwerg.isForbiddenZwergTrait(id) || ::FromTheDeep.Zwerg.isMechanismTrait(id))
			{
				local actor = this.getActor();
				if (actor != null)
				{
					if (::FromTheDeep.Zwerg.isForbiddenZwergTrait(id) && ::FromTheDeep.Zwerg.isZwerg(actor))
						return null;
					if (::FromTheDeep.Zwerg.isMechanismTrait(id) && ::FromTheDeep.Zwerg.isMechanism(actor))
						return null;
				}
			}
		}

		return __original(_skill, _order);
	}
});
