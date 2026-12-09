::ReforgedLite.HooksMod.hook("scripts/skills/skill", function(q) {
	q.getHitFactors = @(__original) { function getHitFactors( _targetTile )
	{
		local ret = __original(_targetTile);
		for (local index = ret.len() - 1; index >= 0; index--)
		{
			switch (ret[index].text)
			{
				case "Невосприимчив к оглушению":
				case "Невосприимчив к обездвиживанию":
				case "Невосприимчив к разоружению":
				case "Невосприимчив к отталкиванию и притягиванию":
					ret[index].icon = "ui/tooltips/warning.png";
					break;

				case "Слишком близко":
				case this.getName():
					if (!::ReforgedLite.getTooltipSetting("TacticalTooltip_HitFactorValues") || this.m.HitChanceBonus == 0) break;
					if (this.m.HitChanceBonus < 0)
					{
						ret[index].text = ::MSU.Text.colorNegative(this.m.HitChanceBonus + "% ") + ret[index].text;
					}
					else
					{
						ret[index].text = ::MSU.Text.colorPositive(this.m.HitChanceBonus + "% ") + ret[index].text;
					}
					break;

				case "Цель находится выше":
					if (!::ReforgedLite.getTooltipSetting("TacticalTooltip_HitFactorValues")) break;
					ret[index].text = ::MSU.Text.colorNegative(::Const.Combat.LevelDifferenceToHitMalus * (_targetTile.Level - this.m.Container.getActor().getTile().Level) + "% ") + ret[index].text;
					break;

				case "Цель находится ниже":
					if (!::ReforgedLite.getTooltipSetting("TacticalTooltip_HitFactorValues")) break;
					ret[index].text = ::MSU.Text.colorPositive(::Const.Combat.LevelDifferenceToHitBonus + "% ") + ret[index].text;
					break;

				case "Цель окружена":
					if (!::ReforgedLite.getTooltipSetting("TacticalTooltip_HitFactorValues")) break;
					if (_targetTile.IsOccupiedByActor)
					{
						local target = _targetTile.getEntity();
						if (!target.getCurrentProperties().IsImmuneToSurrounding)
						{
							local count = target.getSurroundedCount();
							local p = this.getContainer().getActor().getCurrentProperties();
							local bonus = ::Math.max(0, p.SurroundedBonus * p.SurroundedBonusMult - target.getCurrentProperties().SurroundedDefense) * count;
							if (bonus > 0) ret[index].text = ::MSU.Text.colorPositive(bonus + "% ") + ret[index].text;
						}
					}
					break;
			}
		}

		if (::ReforgedLite.getTooltipSetting("TacticalTooltip_IgnoreShield") && !this.m.IsShieldRelevant && _targetTile.IsOccupiedByActor && _targetTile.getEntity().isArmedWithShield())
		{
			local target = _targetTile.getEntity();
			local shield = target.getItems().getItemAtSlot(::Const.ItemSlot.Offhand);
			local mult = target.getCurrentProperties().IsSpecializedInShields ? 1.25 : 1.0;
			local bonus = ::Math.floor((this.isRanged() ? shield.getRangedDefense() : shield.getMeleeDefense()) * mult);
			if (bonus > 0)
			{
				ret.push({
					icon = "ui/tooltips/positive.png",
					text = ::MSU.Text.colorPositive(bonus + "% ") + "Игнорирует щит"
				});
			}
		}

		if (::ReforgedLite.getTooltipSetting("TacticalTooltip_HeadshotInfo") && this.isAttack() && _targetTile.IsOccupiedByActor)
		{
			local target = _targetTile.getEntity();
			if (!target.getCurrentProperties().IsImmuneToHeadshots && (!::MSU.isIn("IsHeadless", target.m, true) || !target.m.IsHeadless))
			{
				local p = this.getContainer().buildPropertiesForUse(this, target);
				local headshotChance = p.getHitchance(::Const.BodyPart.Head);
				if (headshotChance <= 0)
				{
					ret.push({
						icon = "ui/icons/chance_to_hit_head.png",
						text = "Нет шанса попасть в голову"
					});
				}
				else
				{
					local headshotDamageMult = target.getCurrentProperties().IsImmuneToCriticals ? 1.0 : p.DamageAgainstMult[::Const.BodyPart.Head];
					ret.push({
						icon = "ui/icons/chance_to_hit_head.png",
						text = format("%s шанс попасть в голову и нанести на %s урона", ::MSU.Text.colorizeValue(headshotChance, {AddPercent = true}), ::MSU.Text.colorizeMultWithText(headshotDamageMult))
					});
				}
			}
		}

		return ret;
	}}.getHitFactors;
});
