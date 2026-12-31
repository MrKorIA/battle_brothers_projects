::ReforgedLite.TacticalStats <- {
	ElementPrefix = "reforged-lite.tactical-stats.",
	SnapshotBattle = null,
	BaselineSnapshots = {},
	BaselineFailures = {},
	RebaselineRequests = {},
	ShieldDamageItems = {},

	function activeEntity()
	{
		if (!("Tactical" in getroottable()) || !("TurnSequenceBar" in ::Tactical) || ::Tactical.TurnSequenceBar == null || ::Tactical.TurnSequenceBar.isNull())
		{
			return null;
		}

		local entities = ::Tactical.TurnSequenceBar.getCurrentEntities();
		return entities.len() == 0 ? null : entities[0];
	}

	function isAttackSkill( _skill )
	{
		return _skill != null && !_skill.isHidden() && _skill.isAttack() && (_skill.isUsingHitchance() || _skill.m.IsWeaponSkill);
	}

	function getAttackSkill( _actor )
	{
		local selectedID = ::Tactical.State.getSelectedSkillID();

		if (selectedID != null)
		{
			local selected = _actor.getSkills().getSkillByID(selectedID);
			if (this.isAttackSkill(selected)) return selected;
		}

		local fallback = null;
		local unarmed = null;

		foreach (skill in _actor.getSkills().queryActives())
		{
			if (!this.isAttackSkill(skill)) continue;

			local item = skill.getItem();
			if (skill.m.IsWeaponSkill && item != null && !item.isNull() && item.getCurrentSlotType() == ::Const.ItemSlot.Mainhand)
			{
				return skill;
			}

			if (fallback == null && skill.m.IsWeaponSkill) fallback = skill;
			if (skill.getID() == "actives.hand_to_hand") unarmed = skill;
		}

		return fallback != null ? fallback : unarmed;
	}

	function collectAttack( _actor, _properties, _skillOverride = null, _forceNoSkill = false )
	{
		local skill = _forceNoSkill ? null : (_skillOverride != null ? _skillOverride : this.getAttackSkill(_actor));
		local result = {
			Name = null,
			Key = "unarmed",
			IsRanged = false,
			Accuracy = 0,
			AccuracyMax = ::Const.CharacterMaxValue.MeleeSkill,
			DamageMin = 0,
			DamageMax = 0,
			DamageAverage = 0,
			ArmorDamageMin = 0,
			ArmorDamageMax = 0,
			HasAttack = false
		};

		if (skill == null)
		{
			local item = _actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
			if (item != null) result.Key = "weapon:" + item.getInstanceID();
			local damageMult = _actor.isArmedWithMeleeWeapon() ? _properties.MeleeDamageMult : 1.0;
			result.Accuracy = _actor.isArmedWithRangedWeapon() ? _properties.getRangedSkill() : _properties.getMeleeSkill();
			result.AccuracyMax = _actor.isArmedWithRangedWeapon() ? ::Const.CharacterMaxValue.RangedSkill : ::Const.CharacterMaxValue.MeleeSkill;
			result.IsRanged = _actor.isArmedWithRangedWeapon();
			result.DamageMin = ::Math.floor(_properties.getDamageRegularMin() * damageMult);
			result.DamageMax = ::Math.floor(_properties.getDamageRegularMax() * damageMult);
			result.DamageAverage = ::Math.floor(_properties.getRegularDamageAverage() * damageMult);
			result.ArmorDamageMin = ::Math.floor(_properties.getDamageArmorMin() * damageMult);
			result.ArmorDamageMax = ::Math.floor(_properties.getDamageArmorMax() * damageMult);
			return result;
		}

		local p = _actor.getSkills().buildPropertiesForUse(skill, null);
		local damageMult = skill.isRanged() ? p.RangedDamageMult : p.MeleeDamageMult;
		result.Name = skill.getName();
		result.Key = skill.getID();
		result.IsRanged = skill.isRanged();
		result.Accuracy = skill.isRanged() ? ::Math.floor(p.RangedSkill * p.RangedSkillMult) : ::Math.floor(p.MeleeSkill * p.MeleeSkillMult);
		result.AccuracyMax = skill.isRanged() ? ::Const.CharacterMaxValue.RangedSkill : ::Const.CharacterMaxValue.MeleeSkill;
		result.DamageMin = ::Math.floor(p.DamageRegularMin * p.DamageRegularMult * p.DamageTotalMult * damageMult * p.DamageTooltipMinMult);
		result.DamageMax = ::Math.floor(p.DamageRegularMax * p.DamageRegularMult * p.DamageTotalMult * damageMult * p.DamageTooltipMaxMult);
		result.DamageAverage = ::Math.floor(p.getRegularDamageAverage() * damageMult);
		result.ArmorDamageMin = ::Math.floor(p.DamageRegularMin * p.DamageArmorMult * p.DamageTotalMult * damageMult * p.DamageTooltipMinMult);
		result.ArmorDamageMax = ::Math.floor(p.DamageRegularMax * p.DamageArmorMult * p.DamageTotalMult * damageMult * p.DamageTooltipMaxMult);
		result.HasAttack = true;
		return result;
	}

	function applyAttackAccuracy( _result )
	{
		if (_result.Attack.IsRanged) _result.RangedSkill = _result.Attack.Accuracy;
		else _result.MeleeSkill = _result.Attack.Accuracy;
		return _result;
	}

	function reduction( _receivedMult )
	{
		return ::Math.round((1.0 - _receivedMult) * 100);
	}

	function collectReductions( _actor, _properties )
	{
		local regular = _properties.DamageReceivedRegularMult;
		local armor = _properties.DamageReceivedArmorMult;
		local total = _properties.DamageReceivedTotalMult;
		local direct = _properties.DamageReceivedDirectMult;

		local nimble = _actor.getSkills().getSkillByID("perk.nimble");
		if (nimble != null) regular *= nimble.getChance();

		local battleForged = _actor.getSkills().getSkillByID("perk.battle_forged");
		if (battleForged != null)
		{
			local armorValue = _actor.getArmor(::Const.BodyPart.Head) + _actor.getArmor(::Const.BodyPart.Body);
			armor *= 1.0 - armorValue * 0.05 * 0.01;
		}

		local stabilized = _actor.getSkills().getSkillByID("perk.hackflows.stabilized");
		if (stabilized != null)
		{
			local mult = 1.0 - stabilized.getBonus() * 0.01;
			regular *= mult;
			armor *= mult;
		}

		local ancientWisdom = _actor.getSkills().getSkillByID("perk.vampire_ancient_wisdom");
		if (ancientWisdom != null) regular *= 1.0 - ancientWisdom.getChance();

		return {
			Hitpoints = this.reduction(regular * total),
			Armor = this.reduction(armor * total),
			Direct = this.reduction(direct * total),
			HitpointsMelee = this.reduction(regular * total * _properties.DamageReceivedMeleeMult),
			HitpointsRanged = this.reduction(regular * total * _properties.DamageReceivedRangedMult),
			ArmorMelee = this.reduction(armor * total * _properties.DamageReceivedMeleeMult),
			ArmorRanged = this.reduction(armor * total * _properties.DamageReceivedRangedMult),
			FlatHitpoints = _properties.DamageRegularReduction,
			FlatArmor = _properties.DamageArmorReduction
		};
	}

	function resetBattle()
	{
		this.SnapshotBattle = null;
		this.BaselineSnapshots = {};
		this.BaselineFailures = {};
		this.RebaselineRequests = {};
		this.ShieldDamageItems = {};
	}

	function ensureBattle()
	{
		local battle = ::Tactical.TurnSequenceBar;
		if (this.SnapshotBattle == null || this.SnapshotBattle.isNull() || this.SnapshotBattle != battle)
		{
			this.SnapshotBattle = battle;
			this.BaselineSnapshots = {};
			this.BaselineFailures = {};
			this.RebaselineRequests = {};
			this.ShieldDamageItems = {};
		}
	}

	function isWeaponLoadoutItem( _item )
	{
		local slot = _item.getSlotType();
		return slot == ::Const.ItemSlot.Mainhand || slot == ::Const.ItemSlot.Offhand;
	}

	function requestBaselineReset( _actor )
	{
		if (_actor == null || ("isNull" in _actor && _actor.isNull()) || !_actor.isPlayerControlled()) return;
		if (!("Tactical" in getroottable()) || !("TurnSequenceBar" in ::Tactical) || ::Tactical.TurnSequenceBar == null || ::Tactical.TurnSequenceBar.isNull()) return;
		this.ensureBattle();
		this.RebaselineRequests[_actor.getID()] <- true;
	}

	function beginShieldDamage( _item )
	{
		this.ShieldDamageItems[_item.getInstanceID()] <- true;
	}

	function endShieldDamage( _item )
	{
		local id = _item.getInstanceID();
		if (id in this.ShieldDamageItems) delete this.ShieldDamageItems[id];
	}

	function isShieldDamage( _item )
	{
		return _item.getInstanceID() in this.ShieldDamageItems;
	}

	function isTemporaryCombatEffect( _skill )
	{
		return !_skill.isActive() && (_skill.m.IsRemovedAfterBattle || _skill.isType(::Const.SkillType.Terrain));
	}

	function hasTemporaryCombatEffects( _actor )
	{
		foreach (skill in _actor.getSkills().m.Skills)
		{
			if (this.isTemporaryCombatEffect(skill)) return true;
		}
		return false;
	}

	function baselineKey( _actor, _attackKey )
	{
		local parts = [_attackKey];
		foreach (slot in [
			::Const.ItemSlot.Mainhand,
			::Const.ItemSlot.Offhand,
			::Const.ItemSlot.Body,
			::Const.ItemSlot.Head,
			::Const.ItemSlot.Accessory,
			::Const.ItemSlot.Ammo
		])
		{
			local item = _actor.getItems().getItemAtSlot(slot);
			parts.push(item == null ? "-" : item.getInstanceID().tostring());
		}

		local p = _actor.getBaseProperties();
		foreach (key in ["MeleeSkill", "RangedSkill", "MeleeDefense", "RangedDefense", "DamageRegularMin", "DamageRegularMax", "DamageRegularMult", "DamageTotalMult", "MeleeDamageMult", "RangedDamageMult"])
		{
			parts.push(key + "=" + p[key]);
		}
		foreach (skill in _actor.getSkills().m.Skills)
		{
			if (!this.isTemporaryCombatEffect(skill)) parts.push(skill.getID());
		}
		local result = parts[0];
		for (local i = 1; i < parts.len(); ++i) result += "|" + parts[i];
		return result;
	}

	function snapshotFromProperties( _actor, _properties, _source )
	{
		local result = {
			Source = _source,
			MeleeSkill = _properties.getMeleeSkill(),
			RangedSkill = _properties.getRangedSkill(),
			MeleeDefense = _properties.getMeleeDefense(),
			RangedDefense = _properties.getRangedDefense(),
			Attacks = {},
			Reductions = this.collectReductions(_actor, _properties)
		};
		foreach (skill in _actor.getSkills().queryActives())
		{
			if (!this.isAttackSkill(skill)) continue;
			local attack = this.collectAttack(_actor, _properties, skill);
			result.Attacks[attack.Key] <- attack;
		}
		local fallback = this.collectAttack(_actor, _properties, null, true);
		result.Attacks[fallback.Key] <- fallback;
		return result;
	}

	function snapshot( _actor )
	{
		return this.snapshotFromProperties(_actor, _actor.getCurrentProperties(), "battle");
	}

	function collectClean( _actor )
	{
		local context = ::ReforgedLite.DefenseTooltips.attributionContext(_actor, false);
		local p = ::ReforgedLite.DefenseTooltips.replayProperties(context);
		return this.snapshotFromProperties(context.actor, p, "clean");
	}

	function selectBaseline( _values, _attackKey )
	{
		if (_values == null || !(_attackKey in _values.Attacks)) return null;
		local result = clone _values;
		result.Attack <- result.Attacks[_attackKey];
		delete result.Attacks;
		return this.applyAttackAccuracy(result);
	}

	function getBaseline( _actor, _current )
	{
		this.ensureBattle();
		local id = _actor.getID();
		local key = this.baselineKey(_actor, _current.Attack.Key);
		local forced = id in this.RebaselineRequests;
		if (forced) delete this.RebaselineRequests[id];

		if (!forced && id in this.BaselineSnapshots)
		{
			local entry = this.BaselineSnapshots[id];
			if (entry.Actor == _actor) return this.selectBaseline(entry.Values, _current.Attack.Key);
		}

		local baseline = null;
		try
		{
			baseline = forced && this.hasTemporaryCombatEffects(_actor) ? this.collectClean(_actor) : this.snapshot(_actor);
		}
		catch (error)
		{
			// При ошибке или новой экипировке не подставлять предположение вместо чистой базы.
			if (!((id + "|" + key) in this.BaselineFailures))
			{
				this.BaselineFailures[id + "|" + key] <- true;
				::logError("[Reforged Lite] Clean tactical baseline: " + error);
			}
		}

		this.BaselineSnapshots[id] <- {
			Actor = _actor.weakref(),
			Key = key,
			Values = baseline
		};
		return this.selectBaseline(baseline, _current.Attack.Key);
	}

	function prepare( _actor )
	{
		if (_actor == null || !_actor.isAlive() || !_actor.isPlacedOnMap() || !_actor.isPlayerControlled()) return;
		local id = _actor.getID();
		if (id in this.BaselineSnapshots && this.BaselineSnapshots[id].Actor == _actor) return;
		this.collect(_actor);
	}

	function collect( _actor )
	{
		if (_actor == null || !_actor.isAlive() || !_actor.isPlacedOnMap() || !_actor.isPlayerControlled()) return null;

		local p = _actor.getCurrentProperties();
		local meleeDefense = p.getMeleeDefense();
		local rangedDefense = p.getRangedDefense();
		local meleeSupport = 0;
		local rangedSupport = 0;
		local shieldwall = _actor.getSkills().getSkillByID("effects.shieldwall");

		if (shieldwall != null)
		{
			local bonus = shieldwall.getBonus();
			if (bonus > 0)
			{
				local supported = p.getClone();
				supported.MeleeDefense += bonus;
				supported.RangedDefense += bonus;
				meleeSupport = supported.getMeleeDefense() - meleeDefense;
				rangedSupport = supported.getRangedDefense() - rangedDefense;
				meleeDefense += meleeSupport;
				rangedDefense += rangedSupport;
			}
		}

		local result = {
			MeleeSkill = p.getMeleeSkill(),
			RangedSkill = p.getRangedSkill(),
			MeleeDefense = meleeDefense,
			RangedDefense = rangedDefense,
			MeleeDefenseBase = meleeDefense - meleeSupport,
			RangedDefenseBase = rangedDefense - rangedSupport,
			MeleeDefenseSupport = meleeSupport,
			RangedDefenseSupport = rangedSupport
		};
		result.Attack <- this.collectAttack(_actor, p);
		this.applyAttackAccuracy(result);
		result.Reductions <- this.collectReductions(_actor, p);
		result.Baseline <- this.getBaseline(_actor, result);
		return result;
	}

	function isChangeableInBattle( _item, _actor )
	{
		local infos = _item.isChangeableInBattle.getinfos();
		if ("parameters" in infos && infos.parameters.len() > 1) return _item.isChangeableInBattle(_actor);
		return _item.isChangeableInBattle();
	}

	function collectBagItems( _actor )
	{
		if (_actor == null || !_actor.isPlayerControlled()) return null;

		local items = _actor.getItems();
		local bag = items.m.Items[::Const.ItemSlot.Bag];
		local result = array(bag.len());

		foreach (i, item in bag)
		{
			if (item == null || item.getSlotType() == ::Const.ItemSlot.Bag) continue;

			local currentItem = items.getItemAtSlot(item.getSlotType());
			local blockedItem = items.getItemAtSlot(item.getBlockedSlotType());
			local needsExtraSlot = [currentItem, blockedItem].filter(@(_, _entry) _entry != null).len() == 2;
			local isUsable = !(needsExtraSlot && !items.hasEmptySlot(::Const.ItemSlot.Bag));
			isUsable = isUsable && this.isChangeableInBattle(item, _actor) && (currentItem == null || this.isChangeableInBattle(currentItem, _actor)) && (blockedItem == null || this.isChangeableInBattle(blockedItem, _actor));
			local exchange = [item, currentItem, blockedItem];
			result[i] = {
				id = item.getID(),
				idx = i,
				instanceId = item.getInstanceID(),
				imagePath = "ui/items/" + item.getIcon(),
				isUsable = isUsable,
				isAffordable = items.isActionAffordable(exchange),
				actionCost = items.getActionCost(exchange)
			};
		}

		return result;
	}

	function equipBagItem( _actor, _idx )
	{
		if (_actor == null || !_actor.isPlayerControlled()) return false;
		local item = _actor.getItems().getItemAtBagSlot(_idx);
		if (item == null) return false;

		local state = ::Tactical.State;
		if (state.m.CurrentActionState != null)
		{
			::Tooltip.reload();
			::Tactical.TurnSequenceBar.deselectActiveSkill();
			::Tactical.getHighlighter().clear();
			state.m.CurrentActionState = null;
			state.m.SelectedSkillID = null;
			state.updateCursorAndTooltip();
		}

		local result = state.m.CharacterScreen.onEquipBagItem([_actor.getID(), item.getInstanceID()]);
		return result != null && (typeof result != "table" || !("error" in result));
	}

	function tooltipText( _id, _icon, _text )
	{
		return { id = _id, type = "text", icon = _icon, text = _text };
	}

	function deltaText( _value, _suffix = "" )
	{
		if (_value == 0) return "—";
		local text = _value > 0 ? "+" + _value : "−" + ::Math.abs(_value);
		if (_value > 0) return ::MSU.Text.colorPositive(text + _suffix);
		return ::MSU.Text.colorNegative(text + _suffix);
	}

	function addScalarComparison( _rows, _baseline, _current, _suffix = "" )
	{
		_rows.push(this.tooltipText(3, "ui/icons/special.png", "База: " + (_baseline == null ? "—" : _baseline + _suffix)));
		_rows.push(this.tooltipText(4, "ui/icons/special.png", "Сейчас: " + _current + _suffix));
		_rows.push(this.tooltipText(5, "ui/icons/special.png", "Изменение: " + (_baseline == null ? "—" : this.deltaText(_current - _baseline, _suffix))));
	}

	function addDamageComparison( _rows, _baseline, _current )
	{
		_rows.push(this.tooltipText(3, "ui/icons/regular_damage.png", "База: " + (_baseline == null ? "—" : _baseline.DamageMin + " - " + _baseline.DamageMax)));
		_rows.push(this.tooltipText(4, "ui/icons/regular_damage.png", "Сейчас: " + _current.DamageMin + " - " + _current.DamageMax));
		if (_baseline == null)
		{
			_rows.push(this.tooltipText(5, "ui/icons/special.png", "Изменение: —"));
		}
		else
		{
			_rows.push(this.tooltipText(5, "ui/icons/special.png", "Изменение минимума: " + this.deltaText(_current.DamageMin - _baseline.DamageMin) + "; максимума: " + this.deltaText(_current.DamageMax - _baseline.DamageMax)));
		}
	}

	function addBaselineNotice( _rows, _baseline )
	{
		if (_baseline == null)
		{
			_rows.push({ id = 90, type = "hint", icon = "ui/icons/warning.png", text = "Чистая база для этой экипировки недоступна. Изменение скрыто, чтобы не показывать ложный дебафф." });
		}
		else if (_baseline.Source == "snapshot")
		{
			_rows.push({ id = 90, type = "hint", icon = "ui/icons/warning.png", text = "База взята из последнего чистого снимка этого бойца с той же экипировкой и атакой." });
		}
	}

	function getTooltip( _elementId )
	{
		if (typeof _elementId != "string" || _elementId.find(this.ElementPrefix) != 0) return null;
		local key = _elementId.slice(this.ElementPrefix.len());
		if (key == "Toggle")
		{
			return [
				{ id = 1, type = "title", text = "Боевые параметры" },
				{ id = 2, type = "description", text = "Атака, защита, урон и прочие модификаторы. База фиксируется в начале боя; после добровольной смены экипировки пересчитывается без временных боевых эффектов." },
				{ id = 3, type = "hint", icon = "ui/icons/mouse_left_button.png", text = "Открыть или скрыть подробную карточку. Escape также закрывает её." }
			];
		}

		local actor = this.activeEntity();
		local data = actor == null ? null : this.collect(actor);
		if (data == null) return null;
		local baseline = data.Baseline;
		local ret = null;

		switch (key)
		{
			case "MeleeSkill":
			case "RangedSkill":
				local isMeleeAttack = key == "MeleeSkill";
				ret = [
					{ id = 1, type = "title", text = isMeleeAttack ? "Ближний бой" : "Дальний бой" },
					{ id = 2, type = "description", text = "Навык персонажа с учётом экипировки, навыков и эффектов. Если выбрана атака этого типа, значение включает также её модификаторы." }
				];
				this.addScalarComparison(ret, baseline == null ? null : baseline[key], data[key]);
				::ReforgedLite.DefenseTooltips.addSkillRows(ret, actor, isMeleeAttack);
				if (data.Attack.HasAttack && data.Attack.IsRanged != isMeleeAttack)
				{
					local raw = isMeleeAttack ? actor.getCurrentProperties().getMeleeSkill() : actor.getCurrentProperties().getRangedSkill();
					local modifier = data.Attack.Accuracy - raw;
					if (modifier != 0) ret.push(this.tooltipText(22, isMeleeAttack ? "ui/icons/melee_skill.png" : "ui/icons/ranged_skill.png", "Модификаторы атаки \'" + data.Attack.Name + "\': " + this.deltaText(modifier)));
				}
				break;

			case "MeleeDefense":
			case "RangedDefense":
				local isMeleeDefense = key == "MeleeDefense";
				ret = [
					{ id = 1, type = "title", text = isMeleeDefense ? "Защита в ближнем бою" : "Защита в дальнем бою" },
					{ id = 2, type = "description", text = "Итоговая защита с учётом снаряжения, навыков, эффектов и множителей. Поддержка соседних персонажей со \'Стеной щитов\' также включена." }
				];
				this.addScalarComparison(ret, baseline == null ? null : baseline[key], data[key]);
				::ReforgedLite.DefenseTooltips.addRows(ret, actor, isMeleeDefense, { Melee = data.MeleeDefenseSupport, Ranged = data.RangedDefenseSupport });
				break;

			case "Damage":
			case "ArmorDamage":
				local isRegular = key == "Damage";
				local current = {
					DamageMin = isRegular ? data.Attack.DamageMin : data.Attack.ArmorDamageMin,
					DamageMax = isRegular ? data.Attack.DamageMax : data.Attack.ArmorDamageMax
				};
				local clean = null;
				if (baseline != null)
				{
					clean = {
						DamageMin = isRegular ? baseline.Attack.DamageMin : baseline.Attack.ArmorDamageMin,
						DamageMax = isRegular ? baseline.Attack.DamageMax : baseline.Attack.ArmorDamageMax
					};
				}
				ret = [
					{ id = 1, type = "title", text = (isRegular ? "Урон: " : "Урон по броне: ") + (data.Attack.Name == null ? "текущее оружие" : data.Attack.Name) },
					{ id = 2, type = "description", text = "Диапазон выбранной атаки, рассчитанный по той же формуле, которую игра использует в описании умения. В колонке \'изм.\' показано изменение среднего диапазона, а ниже — отдельно минимума и максимума." },
					{ id = 6, type = "hint", icon = "ui/icons/warning.png", text = "Без модификаторов конкретной цели и попадания в голову." }
				];
				this.addDamageComparison(ret, clean, current);
				break;

			case "HitpointReduction":
			case "ArmorReduction":
				local isHitpoints = key == "HitpointReduction";
				local r = data.Reductions;
				local cleanReductions = baseline == null ? null : baseline.Reductions;
				local value = isHitpoints ? r.Hitpoints : r.Armor;
				local melee = isHitpoints ? r.HitpointsMelee : r.ArmorMelee;
				local ranged = isHitpoints ? r.HitpointsRanged : r.ArmorRanged;
				local flat = isHitpoints ? r.FlatHitpoints : r.FlatArmor;
				ret = [
					{ id = 1, type = "title", text = isHitpoints ? "Вычит урона по ОЗ" : "Вычит урона по броне" },
					{ id = 2, type = "description", text = (isHitpoints ? "Снижение входящего урона по очкам здоровья от атак с проверкой попадания." : "Снижение входящего урона по броне.") + " Изменение указано в процентных пунктах." },
					this.tooltipText(6, "ui/icons/melee_skill.png", "Против атаки ближнего боя: " + melee + "%"),
					this.tooltipText(7, "ui/icons/ranged_skill.png", "Против атаки дальнего боя: " + ranged + "%")
				];
				local cleanValue = cleanReductions == null ? null : (isHitpoints ? cleanReductions.Hitpoints : cleanReductions.Armor);
				this.addScalarComparison(ret, cleanValue, value, "%");
				if (isHitpoints && r.Direct != value) ret.push(this.tooltipText(8, "ui/icons/special.png", "Снижение прямого урона сквозь броню: " + r.Direct + "%"));
				if (flat != 0) ret.push(this.tooltipText(9, "ui/icons/armor_body.png", "Дополнительно вычитается до применения множителей: " + flat));
				ret.push({ id = 10, type = "hint", icon = "ui/icons/warning.png", text = "Сопротивления конкретным умениям и типам урона, а также одноразовые эффекты в общий процент не входят." });
				break;
		}

		if (ret != null) this.addBaselineNotice(ret, baseline);
		return ret;
	}

	function getCharacterReductionTooltip( _elementId, _entityId )
	{
		local prefix = "reforged-lite.character-stats.";
		if (typeof _elementId != "string" || _elementId.find(prefix) != 0) return null;
		local key = _elementId.slice(prefix.len());
		if (key != "HitpointReduction" && key != "ArmorReduction") return null;

		local isHitpoints = key == "HitpointReduction";
		local ret = [
			{ id = 1, type = "title", text = isHitpoints ? "Вычит урона по ОЗ" : "Вычит урона по броне" },
			{ id = 2, type = "description", text = isHitpoints ? "Снижение входящего урона по очкам здоровья от атак с проверкой попадания." : "Снижение входящего урона по броне." }
		];

		local entity = _entityId == null ? null : ::Tactical.getEntityByID(_entityId);
		if (entity != null)
		{
			local r = this.collectReductions(entity, entity.getCurrentProperties());
			local value = isHitpoints ? r.Hitpoints : r.Armor;
			local melee = isHitpoints ? r.HitpointsMelee : r.ArmorMelee;
			local ranged = isHitpoints ? r.HitpointsRanged : r.ArmorRanged;
			local flat = isHitpoints ? r.FlatHitpoints : r.FlatArmor;
			ret.push(this.tooltipText(3, isHitpoints ? "ui/icons/direct_damage.png" : "ui/icons/armor_damage.png", "Вычит урона: " + value + "%"));
			ret.push(this.tooltipText(6, "ui/icons/melee_skill.png", "Против атаки ближнего боя: " + melee + "%"));
			ret.push(this.tooltipText(7, "ui/icons/ranged_skill.png", "Против атаки дальнего боя: " + ranged + "%"));
			if (isHitpoints && r.Direct != value) ret.push(this.tooltipText(8, "ui/icons/special.png", "Снижение прямого урона сквозь броню: " + r.Direct + "%"));
			if (flat != 0) ret.push(this.tooltipText(9, "ui/icons/armor_body.png", "Дополнительно вычитается до применения множителей: " + flat));
		}

		ret.push({ id = 10, type = "hint", icon = "ui/icons/warning.png", text = "Сопротивления конкретным умениям и типам урона, а также одноразовые эффекты в общий процент не входят." });
		return ret;
	}
};
