::ReforgedLite.HooksMod.hook("scripts/ui/screens/world/modules/world_contract_screen/world_active_contract_panel_module", function(q) {
	q.m.SelectionClickedArray <- [];
	q.onActiveContractDetailsClicked <- { function onActiveContractDetailsClicked()
	{
		if (!::ReforgedLite.getTooltipSetting("Contracts_ExtendedTooltip")) return;
		local centerTile = ::World.getTileSquare(70, 85);
		local entities = ::World.getAllEntitiesAtPos(centerTile, 25000);
		local markedEntities = entities.filter(function(_idx, _entity) {
			return _entity.getSprite("selection").Visible && _entity.isDiscovered();
		});
		if (this.m.SelectionClickedArray.len() == markedEntities.len())
			this.m.SelectionClickedArray.clear();

		foreach (entity in markedEntities)
		{
			if (this.m.SelectionClickedArray.find(entity.getID()) == null)
			{
				this.m.SelectionClickedArray.push(entity.getID());
				::World.getCamera().moveTo(::World.getEntityByID(entity.getID()));
				return;
			}
		}
	}}.onActiveContractDetailsClicked;

	q.updateContract = @(__original) { function updateContract( _contract = null )
	{
		this.m.SelectionClickedArray.clear();
		return __original(_contract);
	}}.updateContract;

	q.clearContract = @(__original) { function clearContract()
	{
		this.m.SelectionClickedArray.clear();
		return __original();
	}}.clearContract;

	q.onContractCancelled = @(__original) { function onContractCancelled()
	{
		this.m.SelectionClickedArray.clear();
		return __original();
	}}.onContractCancelled;
});
