// Охотники за головами: менеджер живёт в entity_manager (порт из mod_hardened/api/hooks/entity/world/entity_manager.nut)
::ReforgedLite.HooksMod.hook("scripts/entity/world/entity_manager", function(q) {
	// Private
	q.m.HD_BountyHunterManager <- null;

	q.create = @(__original) function()
	{
		__original();
		this.m.HD_BountyHunterManager = ::new("scripts/ai/world/bounty_hunter_manager");
	}

	q.update = @(__original) function()
	{
		__original();
		this.m.HD_BountyHunterManager.update();
	}

	q.clear = @(__original) function()
	{
		__original();
		this.m.HD_BountyHunterManager.clear();
	}

	q.onDeserialize = @(__original) function( _in )
	{
		__original(_in);

		this.m.HD_BountyHunterManager.onDeserialize();
	}

	q.RF_getUniqueLocationDescription <- { function RF_getUniqueLocationDescription( _descriptions )
	{
		local vars = [
			[ "randomname", ::MSU.Array.rand(::Const.Strings.CharacterNames) ],
			[ "randomnoble", ::MSU.Array.rand(::Const.Strings.KnightNames) ]
		];

		local desc, isValid;
		for (local i = 0; i < 1000; i++)
		{
			isValid = true;
			desc = ::buildTextFromTemplate(::MSU.Array.rand(_descriptions), vars);

			foreach (v in this.m.Locations)
			{
				if (desc == v.getDescription())
				{
					isValid = false;
					break;
				}
			}

			if (isValid)
			{
				return desc;
			}
		}

		::logError("unable to find unique description: " + desc);
		return desc;
	}}.RF_getUniqueLocationDescription;
});
