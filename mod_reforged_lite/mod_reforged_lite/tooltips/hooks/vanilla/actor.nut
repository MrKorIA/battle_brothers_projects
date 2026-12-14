// Вложенные ссылки на эффекты и общий список перков/расовых навыков в тактическом тултипе.
// Работает для скиллов ЛЮБЫХ модов: записи собираются по живым скиллам актора.
::ReforgedLite.HooksMod.hook("scripts/entity/tactical/actor", function(q) {
	q.getTooltip = @(__original) { function getTooltip( _targetedWithSkill = null )
	{
		local ret = __original(_targetedWithSkill);

		if (!this.isPlacedOnMap() || !this.isAlive() || this.isDying()) return ret;
		if (this.isDiscovered() == false) return ret;
		if (this.isHiddenToPlayer()) return ret;

		if (::ReforgedLite.getTooltipSetting("TacticalTooltip_ActorEffectLinks"))
		{
			local extraData = "entityId:" + this.getID();
			local statusEffects = this.getSkills().query(::Const.SkillType.StatusEffect | ::Const.SkillType.TemporaryInjury, false, true);
			foreach (entry in ret)
			{
				if (entry.id < 100 || entry.type != "text") continue;
				foreach (statusEffect in statusEffects)
				{
					if (entry.text == statusEffect.getName())
					{
						entry.text = ::ReforgedLite.Mod.Tooltips.parseString(::ReforgedLite.NestedTooltips.getNestedSkillName(statusEffect, extraData, true));
						break;
					}
				}
			}
		}

		if (::ReforgedLite.getTooltipSetting("TacticalTooltip_ActorPerks"))
		{
			ret.extend(::ReforgedLite.EventActorTooltip.getPerks(this, 200, true));
		}

		return ret;
	}}.getTooltip;
});
