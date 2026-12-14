(function () {
	'use strict';

	function isCharacterControl(_node) {
		return _node.closest('.character-screen').length > 0;
	}

	function wrapControl(_name) {
		var original = $.fn[_name];
		if (typeof original !== 'function') return;
		$.fn[_name] = function () {
			if (!isCharacterControl(this)) return original.apply(this, arguments);
			var cache = this.data('rflControlCache') || {};
			var signature = JSON.stringify(Array.prototype.slice.call(arguments));
			if (Object.prototype.hasOwnProperty.call(cache, _name) && cache[_name] === signature) return this;
			var result = original.apply(this, arguments);
			cache[_name] = signature;
			this.data('rflControlCache', cache);
			return result;
		};
	}

	[
		'setRepairImageVisible',
		'assignListItemImage',
		'assignListItemOverlayImage',
		'assignListItemAmount',
		'assignListItemPrice',
		'assignListItemPriceColor',
		'setPaperdollRepairImageVisible',
		'assignPaperdollItemImage',
		'assignPaperdollItemOverlayImage',
		'assignPaperdollItemAmount',
		'showPaperdollLockedImage',
		'assignListBrotherImage',
		'showListBrotherLockImage',
		'showListBrotherMoodImage',
		'assignListBrotherName',
		'assignListBrotherDailyMoneyCost',
		'bindTooltip'
	].forEach(wrapControl);

	var unbindTooltip = $.fn.unbindTooltip;
	if (typeof unbindTooltip === 'function') {
		$.fn.unbindTooltip = function () {
			var cache = this.data('rflControlCache');
			if (cache && Object.prototype.hasOwnProperty.call(cache, 'bindTooltip')) {
				delete cache.bindTooltip;
				this.data('rflControlCache', cache);
			}
			return unbindTooltip.apply(this, arguments);
		};
	}

	if (typeof CharacterScreenStatsModule !== 'undefined') {
		var setProgressbarValue = CharacterScreenStatsModule.prototype.setProgressbarValue;
		CharacterScreenStatsModule.prototype.setProgressbarValue = function (_progressbarDiv, _data, _valueKey, _valueMaxKey, _labelKey) {
			if (!(_valueKey in _data) || _data[_valueKey] === null || !(_valueMaxKey in _data) || _data[_valueMaxKey] === null) {
				return setProgressbarValue.apply(this, arguments);
			}

			var label;
			if (_labelKey in _data && _data[_labelKey] !== null) {
				label = _data[_labelKey];
			} else {
				switch (_valueKey) {
					case ProgressbarValueIdentifier.ArmorHead:
					case ProgressbarValueIdentifier.ArmorBody:
					case ProgressbarValueIdentifier.Hitpoints:
					case ProgressbarValueIdentifier.ActionPoints:
					case ProgressbarValueIdentifier.Fatigue:
					case ProgressbarValueIdentifier.Morale:
						label = '' + _data[_valueKey] + ' / ' + _data[_valueMaxKey];
						break;
					default:
						label = '' + _data[_valueKey];
				}
			}

			var cache = _progressbarDiv.data('rflStatCache');
			if (cache && cache.value === _data[_valueKey] && cache.maximum === _data[_valueMaxKey] && cache.label === label) return;
			setProgressbarValue.apply(this, arguments);
			_progressbarDiv.data('rflStatCache', { value: _data[_valueKey], maximum: _data[_valueMaxKey], label: label });
		};

		var setTalentValue = CharacterScreenStatsModule.prototype.setTalentValue;
		CharacterScreenStatsModule.prototype.setTalentValue = function (_what, _data) {
			if (_what.Talent.data('rflTalentValue') === _data) return;
			setTalentValue.apply(this, arguments);
			_what.Talent.data('rflTalentValue', _data);
		};
	}

	if (typeof CharacterScreenInventoryListModule !== 'undefined') {
		var inventory = CharacterScreenInventoryListModule.prototype;
		var createDIV = inventory.createDIV;
		inventory.createDIV = function (_parentDiv) {
			this.mRFLSpareItemSlots = [];
			return createDIV.apply(this, arguments);
		};

		inventory.assignItems = function (_entityId, _owner, _items, _itemArray, _itemContainer) {
			var newSize = _items.length;
			while (_itemArray.length > newSize) {
				var slot = _itemArray.pop();
				this.removeItemFromSlot(slot);
				slot.detach();
				this.mRFLSpareItemSlots.push(slot);
			}

			while (_itemArray.length < newSize && this.mRFLSpareItemSlots.length > 0) {
				var spare = this.mRFLSpareItemSlots.pop();
				var index = _itemArray.length;
				spare.attr('id', 'slot-index_' + index);
				var spareData = spare.data('item') || {};
				spareData.index = index;
				spareData.owner = _owner;
				spare.data('item', spareData);
				_itemContainer.append(spare);
				_itemArray.push(spare);
			}

			if (_itemArray.length < newSize) {
				var createItemSlot = this.createItemSlot;
				this.createItemSlot = function (_slotOwner, _index, _parent, _screen) {
					return createItemSlot.call(this, _slotOwner, _itemArray.length, _parent, _screen);
				};
				try {
					this.createItemSlots(_owner, newSize - _itemArray.length, _itemArray, _itemContainer);
				} finally {
					this.createItemSlot = createItemSlot;
				}
			}

			for (var i = 0; i < newSize; ++i) {
				var itemData = _itemArray[i].data('item') || {};
				itemData.index = i;
				itemData.owner = _owner;
				_itemArray[i].data('item', itemData);
				if (_items[i] !== undefined && _items[i] !== null) this.assignItemToSlot(_entityId, _owner, _itemArray[i], _items[i]);
				else this.removeItemFromSlot(_itemArray[i]);
			}
			this.updateSlotsLabel();
		};

		var assignItemToSlot = inventory.assignItemToSlot;
		inventory.assignItemToSlot = function (_entityId, _owner, _slot, _item) {
			var result = assignItemToSlot.apply(this, arguments);
			if (_item.showAmount !== true || _item[CharacterScreenIdentifier.Item.Amount] === '') _slot.assignListItemAmount();
			return result;
		};

		var destroyDIV = inventory.destroyDIV;
		inventory.destroyDIV = function () {
			if (this.mRFLSpareItemSlots) {
				for (var i = 0; i < this.mRFLSpareItemSlots.length; ++i) this.mRFLSpareItemSlots[i].remove();
			}
			this.mRFLSpareItemSlots = null;
			return destroyDIV.apply(this, arguments);
		};
	}

	if (typeof CharacterScreenPaperdollModule !== 'undefined') {
		var assignPaperdollItem = CharacterScreenPaperdollModule.prototype.assignItemToSlot;
		CharacterScreenPaperdollModule.prototype.assignItemToSlot = function (_slot, _entityId, _item, _isBlocked) {
			var result = assignPaperdollItem.apply(this, arguments);
			if (_item === null || _isBlocked === true || _item.showAmount !== true || _item[CharacterScreenIdentifier.Item.Amount] === '') {
				_slot.Container.assignPaperdollItemAmount();
			}
			return result;
		};
	}
}());
