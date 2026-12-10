::ReforgedLite.HooksMod.hook("scripts/entity/tactical/player", function(q) {
	q.RFL_getProjectionLevel <- { function RFL_getProjectionLevel()
	{
		if (("State" in ::World) && ::World.State != null && ::World.Assets.getOrigin() != null && this.getBackground() != null &&
			::World.Assets.getOrigin().getID() == "scenario.manhunters" && this.getBackground().getID() == "background.slave")
		{
			return 7;
		}
		return ::Const.XP.MaxLevelWithPerkpoints;
	}}.RFL_getProjectionLevel;

	q.RFL_getProjectionRemaining <- { function RFL_getProjectionRemaining()
	{
		return ::Math.max(this.RFL_getProjectionLevel() - this.getLevel() + this.getLevelUps(), 0);
	}}.RFL_getProjectionRemaining;

	q.RFL_getProjectionProperties <- { function RFL_getProjectionProperties()
	{
		local properties = this.getBaseProperties().getClone();
		local wasUpdating = this.getSkills().m.IsUpdating;
		this.getSkills().m.IsUpdating = true;
		foreach (s in this.getSkills().getSkillsByFunction(@(_skill) _skill.isType(::Const.SkillType.Trait) || _skill.isType(::Const.SkillType.PermanentInjury)))
		{
			s.onUpdate(properties);
		}
		this.getSkills().m.IsUpdating = wasUpdating;
		return properties;
	}}.RFL_getProjectionProperties;

	q.RFL_getPotentialData <- { function RFL_getPotentialData( _includeCurrentModifiers = true )
	{
		local projection = this.getProjectedAttributes(_includeCurrentModifiers);
		local properties = _includeCurrentModifiers ? this.getCurrentProperties() : this.RFL_getProjectionProperties();
		local ret = {
			TargetLevel = this.RFL_getProjectionLevel(),
			HasRemaining = this.RFL_getProjectionRemaining() > 0,
			Attributes = {}
		};

		foreach (attributeName, attribute in ::Const.Attributes)
		{
			if (attribute == ::Const.Attributes.COUNT) continue;

			local levelupMin = ::Const.AttributesLevelUp[attribute].Min + ::Math.min(this.m.Talents[attribute], 2);
			local levelupMax = ::Const.AttributesLevelUp[attribute].Max + (this.m.Talents[attribute] == 3 ? 1 : 0);
			local multName = attributeName == "Fatigue" ? "StaminaMult" : attributeName + "Mult";
			ret.Attributes[attributeName] <- {
				Expected = (projection[attribute][0] + projection[attribute][1]) / 2.0,
				RollAverage = (levelupMin + levelupMax) / 2.0,
				RollMult = properties[multName]
			};
		}
		return ret;
	}}.RFL_getPotentialData;

	q.getProjectedAttributes <- { function getProjectedAttributes( _includeCurrentModifiers = false )
	{
		local properties = _includeCurrentModifiers ? this.getCurrentProperties().getClone() : this.RFL_getProjectionProperties();

		local function getProjection( _attributeName, _flatChange )
		{
			local propertyName = _attributeName == "Fatigue" ? "Stamina" : _attributeName;
			local ret = 0;
			properties[propertyName] += _flatChange;
			switch (_attributeName)
			{
				case "Fatigue":
				case "Hitpoints":
					ret = this["get" + _attributeName + "Max"]();
					break;

				case "Initiative":
					ret = _includeCurrentModifiers ? this.getInitiative() : properties.getInitiative();
					break;

				default:
					ret = properties["get" + _attributeName]();
			}
			properties[propertyName] -= _flatChange;
			return ret;
		}

		local levelUpsRemaining = this.RFL_getProjectionRemaining();
		local original_CurrentProperties = this.m.CurrentProperties;
		this.m.CurrentProperties = properties;

		local ret = {};
		foreach (attributeName, attribute in ::Const.Attributes)
		{
			if (attribute == ::Const.Attributes.COUNT) continue;

			local levelupMin = ::Const.AttributesLevelUp[attribute].Min + ::Math.min(this.m.Talents[attribute], 2);
			local levelupMax = ::Const.AttributesLevelUp[attribute].Max;
			if (this.m.Talents[attribute] == 3) levelupMax++;

			ret[attribute] <- [
				getProjection(attributeName, levelupMin * levelUpsRemaining),
				getProjection(attributeName, levelupMax * levelUpsRemaining)
			];
		}

		this.m.CurrentProperties = original_CurrentProperties;
		return ret;
	}}.getProjectedAttributes;
});
