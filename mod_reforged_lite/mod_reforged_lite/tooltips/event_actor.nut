::ReforgedLite.EventActorTooltip <- {
	function getAttributesSmall( _actor, _startID )
	{
		local currentProperties = _actor.getCurrentProperties();
		local baseProperties = _actor.getBaseProperties();
		local function formatString( _img, _attributeCurrent, _attributeDelta )
		{
			local attributeDeltaText = _attributeDelta == 0 ? "" : "(" + ::MSU.Text.colorizeValue(_attributeDelta, {AddSign = true}) + ")";
			return format("<span class='rf_tacticalTooltipAttributeEntry'><img src='coui://%s'/> <span class='rf_tacticalTooltipAttributeValue'>%i</span><span class='rf_tacticalTooltipAttributeDelta'>%s</span></span>", _img, _attributeCurrent, attributeDeltaText);
		}
		local ret = {
			id = _startID++,
			type = "text",
			text = "<div class='rf_tacticalTooltipAttributeList'>",
			rawHTMLInText = true
		};
		ret.text += formatString("gfx/ui/icons/melee_skill.png", currentProperties.getMeleeSkill(), currentProperties.getMeleeSkill() - baseProperties.getMeleeSkill());
		ret.text += formatString("gfx/ui/icons/ranged_skill.png", currentProperties.getRangedSkill(), currentProperties.getRangedSkill() - baseProperties.getRangedSkill());
		ret.text += formatString("gfx/ui/icons/bravery.png", currentProperties.getBravery(), currentProperties.getBravery() - baseProperties.getBravery());
		ret.text += formatString("gfx/ui/icons/melee_defense.png", currentProperties.getMeleeDefense(), currentProperties.getMeleeDefense() - baseProperties.getMeleeDefense());
		ret.text += formatString("gfx/ui/icons/ranged_defense.png", currentProperties.getRangedDefense(), currentProperties.getRangedDefense() - baseProperties.getRangedDefense());
		ret.text += formatString("gfx/ui/icons/initiative.png", _actor.getInitiative(), _actor.getInitiative() - baseProperties.getInitiative());
		ret.text += "</div>";
		return ret;
	}

	function pushSectionName( _list, _title, _startID )
	{
		_list.push({
			id = _startID,
			type = "text",
			text = "[u][size=15]" + _title + "[/size][/u]"
		});
	}

	function getEffects( _actor, _startID )
	{
		local currentID = _startID;
		local effectList = [];
		local statusEffects = _actor.getSkills().query(::Const.SkillType.StatusEffect | ::Const.SkillType.PermanentInjury, false, true);
		if (statusEffects.len() == 0) return effectList;
		this.pushSectionName(effectList, "Эффекты", currentID);
		currentID++;

		statusEffects.sort(@(_a, _b) _a.getName() <=> _b.getName());
		statusEffects.sort(function( _a, _b ) {
			if (_a.isType(::Const.SkillType.Injury) && !_b.isType(::Const.SkillType.Injury)) return -1;
			if (_b.isType(::Const.SkillType.Injury) && !_a.isType(::Const.SkillType.Injury)) return 1;
			return 0;
		});

		local extraData = "entityId:" + _actor.getID();
		if (statusEffects.len() < 5)
		{
			foreach (statusEffect in statusEffects)
			{
				effectList.push({
					id = currentID++,
					type = "text",
					icon = statusEffect.getIcon(),
					text = ::ReforgedLite.Mod.Tooltips.parseString(::ReforgedLite.NestedTooltips.getNestedSkillName(statusEffect, extraData, true))
				});
			}
		}
		else
		{
			local entryText = "";
			foreach (statusEffect in statusEffects)
			{
				entryText += ::ReforgedLite.NestedTooltips.getNestedSkillImage(statusEffect, extraData);
			}
			effectList.push({
				id = currentID,
				type = "text",
				text = ::ReforgedLite.Mod.Tooltips.parseString(entryText)
			});
		}
		return effectList;
	}

	function getTraits( _actor, _startID )
	{
		local extraData = "entityId:" + _actor.getID();
		local entryText = "";
		foreach (trait in _actor.getSkills().getAllSkillsOfType(::Const.SkillType.Trait))
		{
			if (::MSU.isKindOf(trait, "character_background") || ::MSU.isKindOf(trait, "character_trait"))
				entryText += ::ReforgedLite.NestedTooltips.getNestedSkillImage(trait, extraData);
		}
		local ret = [];
		this.pushSectionName(ret, "Черты", _startID);
		ret.push({
			id = ++_startID,
			type = "text",
			text = ::ReforgedLite.Mod.Tooltips.parseString(entryText)
		});
		return ret;
	}

	function getPerks( _actor, _startID, _includeRacial = false )
	{
		local currentID = _startID;
		local perkList = [];
		local skillTypes = ::Const.SkillType.Perk;
		if (_includeRacial) skillTypes = skillTypes | ::Const.SkillType.Racial;
		local perks = _actor.getSkills().query(skillTypes, true, true);
		perks = perks.filter(function( _idx, _perk ) {
			local perkDef = ::Const.Perks.findById(_perk.getID());
			return (perkDef != null ? perkDef.Icon : _perk.getIcon()).len() != 0;
		});
		if (perks.len() == 0) return perkList;
		this.pushSectionName(perkList, "Навыки", currentID);
		currentID++;

		local extraData = "entityId:" + _actor.getID();
		perks.sort(@(_a, _b) _a.m.Name <=> _b.m.Name);
		if (perks.len() < 5)
		{
			foreach (perk in perks)
			{
				local perkDef = ::Const.Perks.findById(perk.getID());
				perkList.push({
					id = currentID++,
					type = "text",
					icon = ::ReforgedLite.Mod.Tooltips.parseString(perkDef != null ? ::ReforgedLite.NestedTooltips.getNestedPerkImage(perk, extraData) : ::ReforgedLite.NestedTooltips.getNestedSkillImage(perk, extraData)),
					text = ::ReforgedLite.Mod.Tooltips.parseString(perkDef != null ? ::ReforgedLite.NestedTooltips.getNestedPerkName(perk, extraData) : ::ReforgedLite.NestedTooltips.getNestedSkillName(perk, extraData))
				});
			}
		}
		else
		{
			local entryText = "";
			foreach (perk in perks)
			{
				local perkDef = ::Const.Perks.findById(perk.getID());
				entryText += perkDef != null ? ::ReforgedLite.NestedTooltips.getNestedPerkImage(perk, extraData) : ::ReforgedLite.NestedTooltips.getNestedSkillImage(perk, extraData);
			}
			perkList.push({
				id = currentID,
				type = "text",
				text = ::ReforgedLite.Mod.Tooltips.parseString(entryText)
			});
		}
		return perkList;
	}

	function getEquippedItems( _actor, _startID )
	{
		local currentID = _startID;
		local itemList = [];
		local items = _actor.getItems().getAllItemsAtSlot(::Const.ItemSlot.Mainhand);
		items.extend(_actor.getItems().getAllItemsAtSlot(::Const.ItemSlot.Offhand));
		items.extend(_actor.getItems().getAllItemsAtSlot(::Const.ItemSlot.Accessory));
		if (items.len() == 0) return itemList;
		this.pushSectionName(itemList, "Снаряжение", currentID);
		currentID++;

		foreach (item in items)
		{
			itemList.push({
				id = currentID++,
				type = "text",
				icon = "ui/items/" + item.getIcon(),
				text = ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", item.getName(), item.ClassName, item.getInstanceID(), _actor.getID()))
			});
		}
		return itemList;
	}

	function getBagItems( _actor, _startID )
	{
		local currentID = _startID;
		local itemList = [];
		local items = _actor.getItems().getAllItemsAtSlot(::Const.ItemSlot.Bag);
		if (items.len() == 0) return itemList;
		this.pushSectionName(itemList, "Предметы в сумке", currentID);
		currentID++;

		foreach (item in items)
		{
			itemList.push({
				id = currentID++,
				type = "text",
				icon = "ui/items/" + item.getIcon(),
				text = ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Item+%s,itemId:%s,itemOwner:entity,entityId:%i]", item.getName(), item.ClassName, item.getInstanceID(), _actor.getID()))
			});
		}
		return itemList;
	}
};

::ReforgedLite.Mod.Tooltips.setTooltips({
	EventActor = ::MSU.Class.CustomTooltip(function( _data ) {
		local entity = ::Tactical.getEntityByID(_data.ExtraData.tointeger());
		if (entity == null)
			return null;

		if (::MSU.isKindOf(entity, "player"))
		{
			local ret = entity.getRosterTooltip();
			if (!::ReforgedLite.getTooltipSetting("Events_DetailedActorTooltip"))
				return ret;
			ret.push({id = 124, type = "text", text = "rf_divider"});
			ret.push(::ReforgedLite.EventActorTooltip.getAttributesSmall(entity, 100));
			ret.push({id = 124, type = "text", text = "rf_divider"});
			ret.extend(::ReforgedLite.EventActorTooltip.getTraits(entity, 200));
			ret.extend(::ReforgedLite.EventActorTooltip.getEffects(entity, 300));
			ret.extend(::ReforgedLite.EventActorTooltip.getPerks(entity, 400));
			ret.extend(::ReforgedLite.EventActorTooltip.getEquippedItems(entity, 500));
			ret.extend(::ReforgedLite.EventActorTooltip.getBagItems(entity, 600));
			return ret;
		}

		return ::TooltipEvents.general_queryUIElementTooltipData(entity.getID(), "CharacterNameAndTitles", null);
	})
});
