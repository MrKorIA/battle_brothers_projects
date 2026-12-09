::ReforgedLite.HooksMod.hookTree("scripts/entity/tactical/actor", function(q) {
	q.getName = @(__original) { function getName()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|EventActor+%i]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
	}}.getName;

	q.getNameOnly = @(__original) { function getNameOnly()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|EventActor+%i]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.getID())) : __original();
	}}.getNameOnly;
});

::ReforgedLite.HooksMod.hookTree("scripts/items/item", function(q) {
	q.getName = @(__original) { function getName()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Obj+%s,contentType:ui-item]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), ::ReforgedLite.Mod.Tooltips.parseObject(this))) : __original();
	}}.getName;

	q.getIcon = @(__original) { function getIcon()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[Img/gfx/ui/items/%s|Obj+%s,contentType:ui-item]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), ::ReforgedLite.Mod.Tooltips.parseObject(this))) : __original();
	}}.getIcon;
});

::ReforgedLite.HooksMod.hookTree("scripts/skills/skill", function(q) {
	q.getName = @(__original) { function getName()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Skill+%s%s]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
	}}.getName;

	if (q.contains("getNameOnly"))
	{
		q.getNameOnly = @(__original) { function getNameOnly()
		{
			return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[%s|Skill+%s%s]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
		}}.getNameOnly;
	}

	q.getIcon = @(__original) { function getIcon()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[Img/gfx/%s|Skill+%s%s]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
	}}.getIcon;

	q.getIconColored = @(__original) { function getIconColored()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[Img/gfx/%s|Skill+%s%s]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
	}}.getIconColored;

	q.getIconDisabled = @(__original) { function getIconDisabled()
	{
		return ::ReforgedLite.NestedTooltips.isApplyingNestingForEvents() ? ::ReforgedLite.Mod.Tooltips.parseString(format("[Img/gfx/%s|Skill+%s%s]", ::ReforgedLite.Mod.Tooltips.removeAllFromString(__original()), this.ClassName, ::MSU.isNull(this.getContainer()) ? "" : ",entityId:" + this.getContainer().getActor().getID())) : __original();
	}}.getIconDisabled;
});

::ReforgedLite.HooksMod.hook("scripts/statistics/statistics_manager", function(q) {
	q.addFallen = @(__original) { function addFallen( _fallen )
	{
		if (::ReforgedLite.NestedTooltips.isApplyingNestingForEvents())
		{
			foreach (k, v in _fallen)
			{
				if (typeof v == "string")
				{
					_fallen[k] = ::ReforgedLite.Mod.Tooltips.removeAllFromString(v);
				}
			}
		}

		__original(_fallen);
	}}.addFallen;
});
