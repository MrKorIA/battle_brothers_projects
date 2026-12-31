::ReforgedLite.DefenseTooltips <- {
	Failed = false,

	function memberValue( _object, _key )
	{
		local level = _object;
		while (level != null)
		{
			if (typeof level != "table") return (_key in level) ? level[_key] : null;
			if (level.rawin(_key)) return level.rawget(_key);
			level = level.getdelegate();
		}
		return null;
	}

	function hasMember( _object, _key )
	{
		local level = _object;
		while (level != null)
		{
			if (typeof level != "table") return _key in level;
			if (level.rawin(_key)) return true;
			level = level.getdelegate();
		}
		return false;
	}

	function setProbeSlot( _object, _key, _value )
	{
		if (typeof _object == "table")
		{
			if (_object.rawin(_key)) _object[_key] = _value;
			else _object[_key] <- _value;
			return true;
		}
		try { _object[_key] = _value; return true; }
		catch (error) { return false; }
	}

	function newProbe()
	{
		return { sources = [], copies = [], items = [], levels = [] };
	}

	function cloneProbeChain( _live, _probe, _isFields = false )
	{
		for (local i = 0; i < _probe.sources.len(); ++i)
			if (_probe.sources[i] == _live) return _probe.copies[i];
		local copy = clone _live;
		_probe.sources.push(_live);
		_probe.copies.push(copy);
		if (!_isFields) _probe.levels.push(copy);
		if (typeof _live == "table")
		{
			local parent = _live.getdelegate();
			if (parent != null && parent != getroottable())
			{
				local parentCopy = this.cloneProbeChain(parent, _probe, _isFields);
				copy.setdelegate(parentCopy);
				foreach (key, value in copy) if (value == parent) copy[key] = parentCopy;
			}
		}
		local fields = this.memberValue(_live, "m");
		if (fields != null && (typeof fields == "table" || typeof fields == "instance"))
			this.setProbeSlot(copy, "m", this.cloneProbeChain(fields, _probe, true));
		return copy;
	}

	function probeReferenceTo( _live, _copy )
	{
		if (typeof _live == "instance" && ("WeakTableRef" in getroottable()) && (_live instanceof ::WeakTableRef))
		{
			local reference = clone _live;
			reference.WeakTable = _copy.weakref();
			return reference;
		}
		return _copy;
	}

	function cloneProbeItem( _live, _probe )
	{
		if (_live == null) return null;
		if (typeof _live == "weakref") _live = _live.ref();
		if (typeof _live != "table" && typeof _live != "instance") return _live;
		for (local i = 0; i < _probe.sources.len(); ++i)
			if (_probe.sources[i] == _live) return _probe.copies[i];
		local item = this.cloneProbeChain(_live, _probe);
		_probe.items.push(item);
		local fields = this.memberValue(item, "m");
		local upgrade = fields == null ? null : this.memberValue(fields, "Upgrade");
		if (upgrade != null)
		{
			local copied = this.cloneProbeItem(upgrade, _probe);
			this.setProbeSlot(fields, "Upgrade", copied);
			local upgradeFields = this.memberValue(copied, "m");
			if (upgradeFields != null && this.hasMember(upgradeFields, "Armor")) this.setProbeSlot(upgradeFields, "Armor", item);
		}
		return item;
	}

	function cloneProbeItemReference( _live, _probe )
	{
		if (_live == null) return null;
		if (typeof _live == "instance" && ("WeakTableRef" in getroottable()) && (_live instanceof ::WeakTableRef))
		{
			local reference = clone _live;
			if (_live.isNull()) return reference;
			local item = this.cloneProbeItem(_live.get(), _probe);
			if (typeof item != "table" && typeof item != "instance") return reference;
			reference.WeakTable = item.weakref();
			return reference;
		}
		return this.cloneProbeItem(_live, _probe);
	}

	function attributionContext( _actor, _includeTemporary = true )
	{
		local self = this;
		local probe = this.newProbe();
		local liveContainer = _actor.getSkills();
		local liveItems = _actor.getItems();
		local current = _actor.getCurrentProperties().getClone();
		local baseProps = _actor.getBaseProperties().getClone();
		local actor = this.cloneProbeChain(_actor, probe);
		local actorFields = this.memberValue(actor, "m");
		if (actor.rawin("props")) actor.props = current;
		if (actor.rawin("baseProps")) actor.baseProps = baseProps;

		local items = this.cloneProbeChain(liveItems, probe);
		local itemFields = this.memberValue(items, "m");
		local liveSlots = itemFields == null ? null : this.memberValue(itemFields, "Items");
		if (typeof liveSlots == "array")
		{
			local slots = [];
			foreach (slot in liveSlots)
			{
				if (typeof slot != "array")
				{
					slots.push(this.cloneProbeItem(slot, probe));
					continue;
				}
				local clonedSlot = [];
				foreach (entry in slot) clonedSlot.push(this.cloneProbeItem(entry, probe));
				slots.push(clonedSlot);
			}
			this.setProbeSlot(itemFields, "Items", slots);
		}
		local appearance = itemFields == null ? null : this.memberValue(itemFields, "Appearance");
		if (typeof appearance == "table") this.setProbeSlot(itemFields, "Appearance", clone appearance);

		local container = this.cloneProbeChain(liveContainer, probe);
		local containerFields = this.memberValue(container, "m");
		local skills = [];
		foreach (live in this.memberValue(this.memberValue(liveContainer, "m"), "Skills"))
		{
			if (!_includeTemporary && ::ReforgedLite.TacticalStats.isTemporaryCombatEffect(live)) continue;
			local skill = this.cloneProbeChain(live, probe);
			local skillFields = this.memberValue(skill, "m");
			local reference = skillFields == null ? null : this.memberValue(skillFields, "Item");
			if (reference != null) this.setProbeSlot(skillFields, "Item", this.cloneProbeItemReference(reference, probe));
			skills.push(skill);
		}

		if (container.rawin("list")) container.list = skills;
		if (container.rawin("actor")) container.actor = actor;
		this.setProbeSlot(containerFields, "Skills", skills);
		if (this.hasMember(containerFields, "SkillsToAdd")) this.setProbeSlot(containerFields, "SkillsToAdd", []);
		this.setProbeSlot(containerFields, "Actor", this.probeReferenceTo(this.memberValue(containerFields, "Actor"), actor));
		if (this.hasMember(actorFields, "BaseProperties")) this.setProbeSlot(actorFields, "BaseProperties", baseProps);
		if (this.hasMember(actorFields, "CurrentProperties")) this.setProbeSlot(actorFields, "CurrentProperties", current);
		if (this.hasMember(actorFields, "Skills")) this.setProbeSlot(actorFields, "Skills", container);
		if (this.hasMember(actorFields, "Items")) this.setProbeSlot(actorFields, "Items", items);
		this.setProbeSlot(itemFields, "Actor", this.probeReferenceTo(this.memberValue(itemFields, "Actor"), actor));
		if (actor.rawin("items")) actor.items = items;
		foreach (skill in skills)
		{
			local skillFields = this.memberValue(skill, "m");
			if (skillFields != null) this.setProbeSlot(skillFields, "Container", this.probeReferenceTo(this.memberValue(skillFields, "Container"), container));
		}
		foreach (item in probe.items)
		{
			local fields = this.memberValue(item, "m");
			if (fields != null) this.setProbeSlot(fields, "Container", this.probeReferenceTo(this.memberValue(fields, "Container"), items));
		}

		local blockedMath = clone ::Math;
		this.setProbeSlot(blockedMath, "rand", function( ... ) { throw "defense tooltip requested RNG"; });
		foreach (level in probe.levels) this.setProbeSlot(level, "Math", blockedMath);
		this.setProbeSlot(actor, "getCurrentProperties", function() { return current; });
		this.setProbeSlot(actor, "getBaseProperties", function() { return baseProps; });
		this.setProbeSlot(actor, "getSkills", function() { return container; });
		this.setProbeSlot(actor, "getItems", function() { return items; });
		this.setProbeSlot(actor, "setDirty", function( _dirty ) {});
		this.setProbeSlot(actor, "updateOverlay", function() {});
		this.setProbeSlot(actor, "onSkillsUpdated", function() {});
		this.setProbeSlot(actor, "hasSprite", function( _name ) { return false; });
		this.setProbeSlot(actor, "getSprite", function( _name ) { throw "defense tooltip requested a live sprite"; });
		local context = { actor = actor, skills = skills, properties = baseProps, container = container, items = items, itemCopies = probe.items };
		context.setProperties <- function( _properties )
		{
			current = _properties;
			if (actor.rawin("props")) actor.props = current;
			if (self.hasMember(actorFields, "CurrentProperties")) self.setProbeSlot(actorFields, "CurrentProperties", current);
		};
		return context;
	}

	function replayProperties( _context )
	{
		foreach (skill in _context.skills) skill.onUpdate(_context.properties);
		foreach (skill in _context.skills) skill.onAfterUpdate(_context.properties);
		_context.setProperties(_context.properties);
		return _context.properties;
	}

	function snapshot( _properties )
	{
		return {
			matk = _properties.getMeleeSkill(),
			ratk = _properties.getRangedSkill(),
			mdef = _properties.getMeleeDefense(),
			rdef = _properties.getRangedDefense()
		};
	}

	function measurePass( _actor, _skills, _properties, _totals, _after )
	{
		for (local i = 0; i < _skills.len(); ++i)
		{
			local before = this.snapshot(_properties);
			if (_after) _skills[i].onAfterUpdate(_properties);
			else _skills[i].onUpdate(_properties);
			local after = this.snapshot(_properties);
			_totals[i].matk += after.matk - before.matk;
			_totals[i].ratk += after.ratk - before.ratk;
			_totals[i].mdef += after.mdef - before.mdef;
			_totals[i].rdef += after.rdef - before.rdef;
		}
	}

	function contributionItem( _skill )
	{
		local fields = this.memberValue(_skill, "m");
		local reference = fields == null ? null : this.memberValue(fields, "Item");
		if (reference == null) return null;
		if (!this.hasMember(reference, "isNull")) return reference;
		if (reference.isNull()) return null;
		return this.hasMember(reference, "get") ? reference.get() : null;
	}

	function contributionName( _skill )
	{
		local item = this.contributionItem(_skill);
		return item == null ? _skill.getName() : item.getName();
	}

	function contributionIcon( _skill )
	{
		local fields = this.memberValue(_skill, "m");
		local icon = fields == null ? null : this.memberValue(fields, "Icon");
		return typeof icon == "string" && icon.len() > 0 ? icon : null;
	}

	function measure( _actor, _support )
	{
		local context = this.attributionContext(_actor);
		local skills = context.skills;
		local properties = context.properties;
		local totals = [];
		foreach (skill in skills) totals.push({ matk = 0, ratk = 0, mdef = 0, rdef = 0 });
		local baseline = this.snapshot(properties);
		this.measurePass(context.actor, skills, properties, totals, false);
		this.measurePass(context.actor, skills, properties, totals, true);
		local result = { baseline = baseline, matk = [], ratk = [], mdef = [], rdef = [] };

		for (local i = 0; i < skills.len(); ++i)
		{
			if (totals[i].matk == 0 && totals[i].ratk == 0 && totals[i].mdef == 0 && totals[i].rdef == 0) continue;
			local name = this.contributionName(skills[i]);
			local icon = this.contributionIcon(skills[i]);
			foreach (key in ["matk", "ratk", "mdef", "rdef"])
			{
				local delta = totals[i][key];
				if (delta != 0) result[key].push({ name = name, icon = icon, delta = delta, order = i });
			}
		}

		if (_support.mdef != 0) result.mdef.push({ name = "Соседняя \'Стена щитов\'", icon = "skills/status_effect_03.png", delta = _support.mdef, order = skills.len() });
		if (_support.rdef != 0) result.rdef.push({ name = "Соседняя \'Стена щитов\'", icon = "skills/status_effect_03.png", delta = _support.rdef, order = skills.len() });

		foreach (key in ["matk", "ratk", "mdef", "rdef"])
		{
			result[key].sort(function( a, b ) {
				local aa = ::Math.abs(a.delta);
				local bb = ::Math.abs(b.delta);
				if (aa != bb) return aa > bb ? -1 : 1;
				return a.order == b.order ? 0 : (a.order < b.order ? -1 : 1);
			});
		}
		return result;
	}

	function addAttributeRows( _rows, _actor, _key, _support )
	{
		try
		{
			local data = this.measure(_actor, _support);
			_rows.push({ id = 20, type = "text", text = "Базовые свойства: " + data.baseline[_key] });
			foreach (source in data[_key])
			{
				local text = source.delta > 0 ? "+" + source.delta : source.delta.tostring();
				text = source.delta > 0 ? ::MSU.Text.colorPositive(text) : ::MSU.Text.colorNegative(text);
				local row = { id = 21, type = "text", text = source.name + ": " + text };
				if (source.icon != null) row.icon <- source.icon;
				_rows.push(row);
			}
		}
		catch (error)
		{
			if (!this.Failed) ::logError("[Reforged Lite] Tactical stat attribution: " + error);
			this.Failed = true;
		}
	}

	function addRows( _rows, _actor, _isMelee, _support )
	{
		this.addAttributeRows(_rows, _actor, _isMelee ? "mdef" : "rdef", { mdef = _support.Melee, rdef = _support.Ranged });
	}

	function addSkillRows( _rows, _actor, _isMelee )
	{
		this.addAttributeRows(_rows, _actor, _isMelee ? "matk" : "ratk", { mdef = 0, rdef = 0 });
	}
};
