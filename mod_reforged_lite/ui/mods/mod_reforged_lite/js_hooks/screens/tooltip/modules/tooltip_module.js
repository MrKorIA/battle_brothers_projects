ReforgedLite.Hooks.TooltipModule_buildFromData = TooltipModule.prototype.buildFromData;
TooltipModule.prototype.buildFromData = function(_data, _shouldBeUpdated, _contentType)
{
	ReforgedLite.Hooks.TooltipModule_buildFromData.call(this, _data, _shouldBeUpdated, _contentType);

	if (_data !== null && jQuery.isArray(_data))
	{
		for (var i = 0; i < _data.length; ++i)
		{
			if (_data[i].type === 'rf_image' && 'image' in _data[i] && 'cssClass' in _data[i])
			{
				var image = $('<img class="' + _data[i].cssClass + '"/>');
				image.attr('src', Path.GFX + _data[i].image);
				this.mContainer.append(image);
			}
		}
	}
};

TooltipModule.prototype.rf_unescapeTagsOnElement = function(_elem)
{
	var text = _elem.html();
	text = text.replace(/&lt;/g, "<");
	text = text.replace(/&gt;/g, ">");
	_elem.html(text);
};

ReforgedLite.Hooks.TooltipModule_addHeaderDescriptionDiv = TooltipModule.prototype.addHeaderDescriptionDiv;
TooltipModule.prototype.addHeaderDescriptionDiv = function(_parentDIV, _data)
{
	var ret = ReforgedLite.Hooks.TooltipModule_addHeaderDescriptionDiv.call(this, _parentDIV, _data);
	if (ret === null || _data.rawHTMLInText !== true)
		return ret;
	this.rf_unescapeTagsOnElement(ret.find(".description:first"));
	return ret;
};

ReforgedLite.Hooks.TooltipModule_addContentTextDiv = TooltipModule.prototype.addContentTextDiv;
TooltipModule.prototype.addContentTextDiv = function(_parentDIV, _data, _isChildRow, _isParentFullWidth)
{
	if (_data !== null && 'text' in _data && _data.text === 'rf_divider')
	{
		var cssClass = 'cssClass' in _data ? _data.cssClass : 'row ui-control-tooltip-module-bottom-devider';
		var container = $('<div class="' + cssClass + '"/>');
		_parentDIV.append(container);
		return container;
	}
	var ret = ReforgedLite.Hooks.TooltipModule_addContentTextDiv.call(this, _parentDIV, _data, _isChildRow, _isParentFullWidth);
	if (ret === null || _data.rawHTMLInText !== true)
		return ret;
	this.rf_unescapeTagsOnElement(ret.find(".text:first"));
	return ret;
};

ReforgedLite.Hooks.TooltipModule_addHintDiv = TooltipModule.prototype.addHintDiv;
TooltipModule.prototype.addHintDiv = function(_parentDIV, _data, _isChildRow, _isParentFullWidth)
{
	if (_data !== null && 'text' in _data && _data.text === 'rf_divider')
	{
		var cssClass = 'cssClass' in _data ? _data.cssClass : 'row ui-control-tooltip-module-bottom-devider';
		var container = $('<div class="' + cssClass + '"/>');
		_parentDIV.append(container);
		return container;
	}
	return ReforgedLite.Hooks.TooltipModule_addHintDiv.call(this, _parentDIV, _data, _isChildRow, _isParentFullWidth);
};

ReforgedLite.Hooks.TooltipModule_setupUITooltip = TooltipModule.prototype.setupUITooltip;
TooltipModule.prototype.setupUITooltip = function(_targetDIV, _data)
{
	ReforgedLite.Hooks.TooltipModule_setupUITooltip.call(this, _targetDIV, _data);
	if (_targetDIV === undefined || this.mContainer.find('.hint-child-text-container').length === 0)
		return;

	var margin = 10;
	var width = this.mContainer.outerWidth(true);
	var height = this.mContainer.outerHeight(true);
	var left = parseFloat(this.mContainer.css('left'));
	var top = parseFloat(this.mContainer.css('top'));

	if (top + height > this.mParent.height() - margin)
	{
		top = margin;
		var targetOffset = _targetDIV.offset();
		if (targetOffset.left > this.mParent.width() / 2)
			left = targetOffset.left - width;
		else
			left = targetOffset.left + _targetDIV.outerWidth(true);
	}

	left = Math.max(margin, Math.min(left, this.mParent.width() - width - margin));
	top = Math.max(margin, Math.min(top, this.mParent.height() - height - margin));
	this.mContainer.css({ left: left, top: top });
};
