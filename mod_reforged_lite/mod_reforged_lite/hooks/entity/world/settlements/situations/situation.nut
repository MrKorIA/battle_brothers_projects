::ReforgedLite.HooksMod.hook("scripts/entity/world/settlements/situations/situation", function(q) {
	q.m.RF_LastVisitContracts <- [];
	q.m.RF_Settlement <- null;

	q.getName = @(__original) { function getName()
	{
		if (::MSU.isNull(this.m.RF_Settlement))
			return __original();

		local myID = this.getID();
		local hasAgent = ::World.Retinue.hasFollower("follower.agent");
		local situations = hasAgent || ::MSU.isEqual(::World.State.getCurrentTown(), this.m.RF_Settlement) ? this.m.RF_Settlement.getSituations() : this.m.RF_Settlement.m.RF_LastVisitSituations;
		local num = situations.filter(@(_, _s) _s.getID() == myID).len();

		return num == 1 ? __original() : format("%s (x%i)", __original(), num);
	}}.getName;

	q.getTooltip = @(__original) { function getTooltip()
	{
		if (!::ReforgedLite.getTooltipSetting("Contracts_ExtendedTooltip"))
			return __original();
		if (::MSU.isNull(this.m.RF_Settlement))
			return __original();

		local ret = __original();
		local hasAgent = ::World.Retinue.hasFollower("follower.agent");
		local isPlayerAtSettlement = hasAgent || ::MSU.isEqual(::World.State.getCurrentTown(), this.m.RF_Settlement);
		local situations = isPlayerAtSettlement ? this.m.RF_Settlement.getSituations() : this.m.RF_Settlement.m.RF_LastVisitSituations;
		local myID = this.getID();
		local stackedSituations = situations.filter(@(_, _s) _s.getID() == myID);
		local contracts;

		if (isPlayerAtSettlement)
		{
			local stackedSituationIDs = stackedSituations.map(@(_s) _s.getInstanceID());
			contracts = ::World.Contracts.getOpenContracts().filter(@(_, _c) stackedSituationIDs.find(_c.getSituationID()) != null);
		}
		else
		{
			contracts = this.m.RF_LastVisitContracts;
		}

		foreach (c in contracts)
		{
			ret.push({
				id = 20, type = "hint", icon = c.RF_getTooltipIcon(),
				text = ::ReforgedLite.Mod.Tooltips.parseString(::ReforgedLite.NestedTooltips.getNestedObjectName(c, "func:RF_getTooltip,contentType:settlement-status-effect"))
			});
		}

		stackedSituations.sort(@(_s1, _s2) -1 * (_s1.getValidUntil() <=> _s2.getValidUntil()));
		foreach (i, s in stackedSituations)
		{
			if (s.m.RF_LastVisitContracts.len() == 0 && s.getValidUntil() != 0)
			{
				local d = s.RF_getDaysRemaining();
				local str;
				if (d <= 0)
				{
					str = format("Скорее всего ситуация '%s' к настоящему моменту", stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "завершена" : "частично решена");
				}
				else
				{
					str = format("Ожидается, что ситуация '%s' %s; осталось %s", s.getName(), stackedSituations.len() == 1 || (contracts.len() == 0 && i == 0) ? "завершится" : "будет частично решена", ::ReforgedLite.Text.getDaysRemainingText(d));
				}
				ret.push({
					id = 21, type = "hint", icon = "ui/icons/action_points.png"
					text = str
				});

				if (d <= 0)
					break;
			}
		}

		return ret;
	}}.getTooltip;

	q.RF_getDaysRemaining <- { function RF_getDaysRemaining()
	{
		return (this.getValidUntil() - ::Time.getVirtualTimeF()) / ::World.getTime().SecondsPerDay;
	}}.RF_getDaysRemaining;
});
