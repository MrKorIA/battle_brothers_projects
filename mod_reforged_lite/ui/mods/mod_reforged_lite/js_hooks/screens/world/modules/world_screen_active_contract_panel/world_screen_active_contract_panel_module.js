ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_createDIV = WorldScreenActiveContractPanelModule.prototype.createDIV;
WorldScreenActiveContractPanelModule.prototype.createDIV = function(_parentDiv)
{
	var self = this;
	ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_createDIV.call(this, _parentDiv);
	this.mContentContainer.on("click.reforged_lite", function()
	{
		SQ.call(self.mSQHandle, 'onActiveContractDetailsClicked');
	});
};

ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_bindTooltips = WorldScreenActiveContractPanelModule.prototype.bindTooltips;
WorldScreenActiveContractPanelModule.prototype.bindTooltips = function ()
{
	ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_bindTooltips.call(this);
	if (MSU.getSettingValue(ReforgedLite.ID, "Contracts_ExtendedTooltip"))
		this.mContentContainer.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.ID, elementId: "Contract.FocusOnObjective"});
};

ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_unbindTooltips = WorldScreenActiveContractPanelModule.prototype.unbindTooltips;
WorldScreenActiveContractPanelModule.prototype.unbindTooltips = function ()
{
	ReforgedLite.Hooks.WorldScreenActiveContractPanelModule_unbindTooltips.call(this);
	this.mContentContainer.unbindTooltip();
};
