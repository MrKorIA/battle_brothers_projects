::ReforgedLite.HooksMod.hook("scripts/skills/backgrounds/character_background", function(q) {
	q.m.BaseAttributes <- {
		Hitpoints = [50, 60],
		Bravery = [30, 40],
		Stamina = [90, 100],
		MeleeSkill = [47, 57],
		RangedSkill = [32, 42],
		MeleeDefense = [0, 5],
		RangedDefense = [0, 5],
		Initiative = [100, 110]
	};

	q.getProjectedAttributesTooltip <- { function getProjectedAttributesTooltip()
	{
		return [{
			id = 3,
			type = "description",
			rawHTMLInText = true,
			text = this.getProjectedAttributesHTML()
		}];
	}}.getProjectedAttributesTooltip;

	q.getProjectedAttributesHTML <- { function getProjectedAttributesHTML()
	{
		local player = this.getContainer().getActor();
		local projection = player.getProjectedAttributes();
		local targetLevel = player.RFL_getProjectionLevel();
		local function formatString( _img, _attribute )
		{
			local min = projection[_attribute][0];
			local max = projection[_attribute][1];
			return format("<span class='attributePredictionItem'><img src='coui://%s'/> <span class='attributePredictionSingle'>%i</span> <span class='attributePredictionRange'>[%i - %i]</span></span>", _img, (min + max) / 2, min, max);
		}

		local ret = ::ReforgedLite.Mod.Tooltips.parseString("<div class='attributePredictionHeader'>Прогноз развития [базовых|Concept.BaseAttribute] [характеристик|Concept.CharacterAttribute] на [уровне|Concept.Level] " + targetLevel + " включая последствия травм и [увечий|Concept.InjuryPermanent].</div>");
		ret += "<div class='attributePredictionContainer'>";
		ret += formatString("gfx/ui/icons/health.png", ::Const.Attributes.Hitpoints);
		ret += formatString("gfx/ui/icons/melee_skill.png", ::Const.Attributes.MeleeSkill);
		ret += formatString("gfx/ui/icons/fatigue.png", ::Const.Attributes.Fatigue);
		ret += formatString("gfx/ui/icons/ranged_skill.png", ::Const.Attributes.RangedSkill);
		ret += formatString("gfx/ui/icons/bravery.png", ::Const.Attributes.Bravery);
		ret += formatString("gfx/ui/icons/melee_defense.png", ::Const.Attributes.MeleeDefense);
		ret += formatString("gfx/ui/icons/initiative.png", ::Const.Attributes.Initiative);
		ret += formatString("gfx/ui/icons/ranged_defense.png", ::Const.Attributes.RangedDefense);
		ret += "</div>";
		return ret;
	}}.getProjectedAttributesHTML;

	q.getBaseAttributesTooltip <- { function getBaseAttributesTooltip( _hideRolledValues )
	{
		local baseProperties = this.getContainer().getActor().getBaseProperties();
		local baseAttr = this.m.BaseAttributes;
		local change = this.onChangeAttributes();

		local function formatString( _img, _attrName )
		{
			local baseValue = _hideRolledValues ? "" : baseProperties[_attrName].tostring();
			local minValue = baseAttr[_attrName][0] + change[_attrName][0];
			local maxValue = baseAttr[_attrName][1] + change[_attrName][1];
			local attribute = _attrName == "Stamina" ? ::Const.Attributes.Fatigue : ::Const.Attributes[_attrName];
			local excluded = this.m.ExcludedTalents.find(attribute) != null ? "[color=" + ::Const.UI.Color.NegativeValue + "]×[/color]" : "";
			return format("<span class='attributePredictionItem'><img src='coui://%s'/> <span class='attributePredictionSingle'>%s</span> <span class='attributePredictionRange'>[%i - %i]</span>%s</span>", _img, baseValue, minValue, maxValue, excluded);
		}

		local html = "<div class='attributePredictionHeader'>Базовые диапазоны характеристик для этой предыстории ([color=" + ::Const.UI.Color.NegativeValue + "]×[/color] — таланты недоступны):</div>";
		html += "<div class='attributePredictionContainer'>";
		html += formatString("gfx/ui/icons/health.png", "Hitpoints");
		html += formatString("gfx/ui/icons/melee_skill.png", "MeleeSkill");
		html += formatString("gfx/ui/icons/fatigue.png", "Stamina");
		html += formatString("gfx/ui/icons/ranged_skill.png", "RangedSkill");
		html += formatString("gfx/ui/icons/bravery.png", "Bravery");
		html += formatString("gfx/ui/icons/melee_defense.png", "MeleeDefense");
		html += formatString("gfx/ui/icons/initiative.png", "Initiative");
		html += formatString("gfx/ui/icons/ranged_defense.png", "RangedDefense");
		html += "</div>";

		return [{
			id = 4,
			type = "description",
			rawHTMLInText = true,
			text = html
		}];
	}}.getBaseAttributesTooltip;

	q.RFL_getBackgroundPropertiesTooltip <- { function RFL_getBackgroundPropertiesTooltip()
	{
		local properties = [];
		if (this.isOffendedByViolence())
			properties.push("Обижен насилием");
		if (this.isCombatBackground())
			properties.push("Привык сражаться");
		if (this.isNoble())
			properties.push("Дворянского происхождения");
		if (this.isLowborn())
			properties.push("Низкого происхождения");
		if (properties.len() == 0)
			return [];

		local ret = [{
			id = 5,
			type = "text",
			text = "Дополнительные свойства предыстории:"
		}];
		foreach (i, text in properties)
		{
			ret.push({
				id = 10 + i,
				type = "text",
				icon = "ui/icons/unlocked_small.png",
				text = text
			});
		}
		return ret;
	}}.RFL_getBackgroundPropertiesTooltip;
});

::ReforgedLite.HooksMod.hookTree("scripts/skills/backgrounds/character_background", function(q) {
	q.getGenericTooltip = @(__original) { function getGenericTooltip()
	{
		local ret = __original();
		if (::ReforgedLite.getTooltipSetting("CharacterScreen_ShowBaseAttributeRangesHiring"))
			ret.extend(this.getBaseAttributesTooltip(true));
		if (::ReforgedLite.getTooltipSetting("CharacterScreen_ShowBackgroundProperties"))
			ret.extend(this.RFL_getBackgroundPropertiesTooltip());
		return ret;
	}}.getGenericTooltip;

	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();
		local showRanges = ::ReforgedLite.getTooltipSetting("CharacterScreen_ShowBaseAttributeRangesRegular");
		if (showRanges == "Always" || showRanges == "Only New Recruits" && this.getContainer().getActor().m.LevelUpsSpent == 0)
		{
			ret.extend(this.getBaseAttributesTooltip(false));
		}

		local player = this.getContainer().getActor();
		if (::ReforgedLite.getTooltipSetting("CharacterScreen_ShowAttributeProjection") && player.RFL_getProjectionRemaining() > 0)
		{
			ret.extend(this.getProjectedAttributesTooltip());
		}
		if (::ReforgedLite.getTooltipSetting("CharacterScreen_ShowBackgroundProperties"))
			ret.extend(this.RFL_getBackgroundPropertiesTooltip());
		return ret;
	}}.getTooltip;
});
