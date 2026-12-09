ReforgedLite.Hooks.WorldTownScreenMainDialogModule_updateContracts = WorldTownScreenMainDialogModule.prototype.updateContracts;
WorldTownScreenMainDialogModule.prototype.updateContracts = function (_data)
{
	this.mDialogContainer.findDialogContentContainer().find('.rf-contract-character').remove();
	ReforgedLite.Hooks.WorldTownScreenMainDialogModule_updateContracts.call(this, _data);
};

ReforgedLite.Hooks.WorldTownScreenMainDialogModule_createContract = WorldTownScreenMainDialogModule.prototype.createContract;
WorldTownScreenMainDialogModule.prototype.createContract = function (_data, _i, _isDisabled, _content)
{
	ReforgedLite.Hooks.WorldTownScreenMainDialogModule_createContract.call(this, _data, _i, _isDisabled, _content);
	var self = this;

	if (_data !== null)
	{
		var contract = _content.find('.is-contract.contract' + _i);
		if (contract.length > 0 && MSU.getSettingValue(ReforgedLite.ID, "Contracts_ExtendedTooltip"))
		{
			contract.unbindTooltip();
			contract.bindTooltip({ contentType: 'msu-generic', modId: ReforgedLite.ID, elementId: "Contract.Tooltip+" + _data.ID, difficultyIcon: _data.DifficultyIcon });

			contract.on('mousedown', function (_event)
			{
				if (_event.which === 3)
				{
					self.mParent.RF_notifyBackendContractRightClicked(_data.ID);
				}
			});

			contract.on('contextmenu', function (_event)
			{
				_event.preventDefault();
			});
		}

		if ('CharacterImagePath' in _data && _data.CharacterImagePath !== null)
		{
			var characterContainer = _content.createListBrother(_data.ID, 'rf-contract-character is-character contract' + _i + (_isDisabled ? ' is-disabled' : ''));
			characterContainer.insertBefore(contract);

			characterContainer.on('click', function () { contract.click(); });
			characterContainer.on('mousedown', function (_event)
			{
				if (_event.which === 3) contract.trigger(_event);
			});
			characterContainer.on('contextmenu', function (_event)
			{
				_event.preventDefault();
			});
			characterContainer.on('mouseover', function () {
				if (!_isDisabled)
					characterContainer.addClass('is-selected');
				contract.trigger('mouseover');
			});
			characterContainer.on('mouseout', function () {
				if (!_isDisabled)
					characterContainer.removeClass('is-selected');
				contract.trigger('mouseout');
			});

			var imageOffsetX = ('ImageOffsetX' in _data ? _data.ImageOffsetX : 0);
			var imageOffsetY = ('ImageOffsetY' in _data ? _data.ImageOffsetY : 0);
			characterContainer.assignListBrotherImage(Path.PROCEDURAL + _data.CharacterImagePath, imageOffsetX, imageOffsetY, 0.6);
		}
	}
};
