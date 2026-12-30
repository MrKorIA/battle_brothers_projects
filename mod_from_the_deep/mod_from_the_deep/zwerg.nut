local function normalizePool(_pool)
{
	if (typeof _pool == "string")
	{
		local key = _pool.tolower();
		if (key == "common" || key == "обычная")
			return "Common";
		if (key == "elite" || key == "элита")
			return "Elite";
	}
	return "All";
}

local forbiddenLookup = {};
foreach (id in ::FromTheDeep.Config.Zwerg.ForbiddenTraits)
	forbiddenLookup[id] <- true;

local traitPathByID = {};
local traitIDByPath = {};
foreach (pair in ::Const.CharacterTraits)
{
	traitPathByID[pair[0]] <- pair[1];
	traitIDByPath[pair[1]] <- pair[0];
}

local hateID = ::FromTheDeep.Config.Zwerg.Traits.HateMechanisms;
local fearID = ::FromTheDeep.Config.Zwerg.Traits.FearMechanisms;
local hatePath = ::FromTheDeep.Config.Zwerg.Traits.HateMechanismsPath;
local fearPath = ::FromTheDeep.Config.Zwerg.Traits.FearMechanismsPath;
traitPathByID[hateID] <- hatePath;
traitPathByID[fearID] <- fearPath;
traitIDByPath[hatePath] <- hateID;
traitIDByPath[fearPath] <- fearID;

::FromTheDeep.Zwerg <- {
	markZwerg = function (_actor)
	{
		if (_actor == null)
			return false;
		local flags = _actor.getFlags();
		if (flags == null)
			return false;
		flags.add("fd_zwerg");
		return true;
	},

	isZwerg = function (_actor)
	{
		return _actor != null && _actor.getFlags() != null && _actor.getFlags().has("fd_zwerg");
	},

	isMechanism = function (_actor)
	{
		if (_actor == null)
			return false;
		local skills = _actor.getSkills();
		return skills != null && skills.hasSkill("racial.fd_mechanism");
	},

	isForbiddenZwergTrait = function (_id)
	{
		return typeof _id == "string" && (_id in forbiddenLookup);
	},

	isMechanismTrait = function (_id)
	{
		return _id == hateID || _id == fearID;
	},

	getHairBrush = function (_color, _hair)
	{
		local s = _hair.tostring();
		if (s.find("hair_") == 0)
			return s;
		return "hair_" + _color + "_" + s;
	},

	getBeardBrush = function (_color, _beard)
	{
		local s = _beard.tostring();
		if (s.find("beard_") == 0)
			return s;
		return "beard_" + _color + "_" + s;
	},

	addExcludedTraits = function (_target)
	{
		local m = ("m" in _target) ? _target.m : _target;
		if (!("Excluded" in m) || m.Excluded == null)
			m.Excluded <- [];
		foreach (id in ::FromTheDeep.Config.Zwerg.ForbiddenTraits)
		{
			if (m.Excluded.find(id) == null)
				m.Excluded.push(id);
		}
		return m.Excluded;
	},

	filterTraitPairs = function (_pairs)
	{
		local ret = [];
		foreach (item in _pairs)
		{
			local id = (typeof item == "array") ? item[0] : item;
			if (!::FromTheDeep.Zwerg.isForbiddenZwergTrait(id))
				ret.push(item);
		}
		return ret;
	},

	applyZwergBackground = function (_background, _pool = "All", _nobleNames = false)
	{
		local cfg = ::FromTheDeep.Config.Zwerg.Appearance;
		local pool = normalizePool(_pool);
		local m = _background.m;
		m.Faces = clone cfg.Heads;
		m.Bodies = clone cfg.Bodies;
		m.HairColors = clone cfg.HairColors;
		m.Hairs = clone cfg.Hair[pool];
		m.Beards = clone cfg.Beard[pool];
		m.Names = _nobleNames ? ::FromTheDeep.Config.Zwerg.Names.Noble : ::FromTheDeep.Config.Zwerg.Names.Common;
		::FromTheDeep.Zwerg.addExcludedTraits(m);
		return _background;
	},

	onZwergBackgroundAdded = function (_background)
	{
		if (_background.getContainer() == null)
			return false;
		local actor = _background.getContainer().getActor();
		if (actor == null || ::FromTheDeep.Zwerg.isMechanism(actor))
			return false;
		return ::FromTheDeep.Zwerg.markZwerg(actor);
	},

	applyZwergAppearance = function (_actor, _pool = "All", _params = null)
	{
		local cfg = ::FromTheDeep.Config.Zwerg.Appearance;
		local pool = normalizePool(_pool);
		local p = _params != null ? _params : {};
		local m = _actor.m;

		m.Faces = clone cfg.Heads;
		m.Bodies = clone cfg.Bodies;
		m.HairColors = clone cfg.HairColors;
		m.Hairs = clone cfg.Hair[pool];
		m.Beards = clone cfg.Beard[pool];

		if (!::FromTheDeep.Zwerg.isMechanism(_actor))
			::FromTheDeep.Zwerg.markZwerg(_actor);

		local hairColor = ("HairColor" in p) ? p.HairColor : m.HairColors[::Math.rand(0, m.HairColors.len() - 1)];
		local face = ("Face" in p) ? p.Face : m.Faces[::Math.rand(0, m.Faces.len() - 1)];
		if ("BodyIndex" in p && p.BodyIndex >= 0 && p.BodyIndex < m.Bodies.len())
			m.Body = p.BodyIndex;
		else
			m.Body = ::Math.rand(0, m.Bodies.len() - 1);
		local bodyBrush = m.Bodies[m.Body];

		local hairChance = ("HairChance" in p) ? p.HairChance : 100;
		local beardChance = ("BeardChance" in p) ? p.BeardChance : (("BeardChance" in m) ? m.BeardChance : 60);
		m.BeardChance = beardChance;

		if (_actor.hasSprite("head"))
		{
			local head = _actor.getSprite("head");
			head.setBrush(face);
			head.Color = ::createColor("#fbffff");
			head.varyColor(0.05, 0.05, 0.05);
			head.varySaturation(0.1);

			local body = _actor.getSprite("body");
			body.setBrush(bodyBrush);
			body.Color = head.Color;
			body.Saturation = head.Saturation;

			if (_actor.hasSprite("injury_body"))
			{
				local injuryBrush = bodyBrush + "_injured";
				if (::doesBrushExist(injuryBrush))
					_actor.getSprite("injury_body").setBrush(injuryBrush);
			}
		}

		local items = _actor.getItems();
		if (items != null)
		{
			local app = items.getAppearance();
			if (app != null)
			{
				app.Body = bodyBrush;
				app.Corpse = bodyBrush + "_dead";
			}
		}

		if (_actor.hasSprite("hair"))
		{
			local hair = _actor.getSprite("hair");
			if (hairChance > 0 && ::Math.rand(1, 100) <= hairChance && m.Hairs.len() > 0)
			{
				local hairEntry = ("Hair" in p) ? p.Hair : m.Hairs[::Math.rand(0, m.Hairs.len() - 1)];
				hair.setBrush(::FromTheDeep.Zwerg.getHairBrush(hairColor, hairEntry));
				hair.Visible = true;

				if (hairColor != "grey")
					hair.varyColor(0.1, 0.1, 0.1);
				else
					hair.varyBrightness(0.1);
			}
			else
			{
				hair.resetBrush();
				hair.Visible = false;
			}
		}

		if (_actor.hasSprite("beard"))
		{
			local beard = _actor.getSprite("beard");
			local forceNoBeard = ("Beard" in p && p.Beard == null);
			if (!forceNoBeard && beardChance > 0 && ::Math.rand(1, 100) <= beardChance && m.Beards.len() > 0)
			{
				local beardEntry = ("Beard" in p) ? p.Beard : m.Beards[::Math.rand(0, m.Beards.len() - 1)];
				local brush = ::FromTheDeep.Zwerg.getBeardBrush(hairColor, beardEntry);
				beard.setBrush(brush);
				beard.Visible = true;
				beard.Color = _actor.getSprite("hair").Color;

				if (_actor.hasSprite("beard_top"))
				{
					local top = _actor.getSprite("beard_top");
					if (::doesBrushExist(brush + "_top"))
					{
						top.setBrush(brush + "_top");
						top.Color = beard.Color;
						top.Visible = true;
					}
					else
					{
						top.resetBrush();
						top.Visible = false;
					}
				}
			}
			else
			{
				beard.resetBrush();
				beard.Visible = false;
				if (_actor.hasSprite("beard_top"))
				{
					local top = _actor.getSprite("beard_top");
					top.resetBrush();
					top.Visible = false;
				}
			}
		}

		_actor.setDirty(true);
		return _actor;
	},

	getCommonName = function ()
	{
		local list = ::FromTheDeep.Config.Zwerg.Names.Common;
		return list[::Math.rand(0, list.len() - 1)];
	},

	getNobleName = function ()
	{
		local list = ::FromTheDeep.Config.Zwerg.Names.Noble;
		return list[::Math.rand(0, list.len() - 1)];
	},

	getSpiderName = function ()
	{
		local list = ::FromTheDeep.Config.Zwerg.Names.Spider;
		return list[::Math.rand(0, list.len() - 1)];
	},

	getAutomatonName = function (_excludePrototype = null)
	{
		if (_excludePrototype == null)
		{
			_excludePrototype = false;
			try
			{
				if (::World != null && ::World.Flags != null && ::World.Flags.get(::FromTheDeep.Config.Zwerg.PrototypeFlag))
					_excludePrototype = true;
			}
			catch (e) {}
		}

		local list = [];
		foreach (name in ::FromTheDeep.Config.Zwerg.Names.Automaton)
		{
			if (!_excludePrototype || name != ::FromTheDeep.Config.Zwerg.PrototypeName)
				list.push(name);
		}
		if (list.len() == 0)
			list = clone ::FromTheDeep.Config.Zwerg.Names.Automaton;
		return list[::Math.rand(0, list.len() - 1)];
	},

	resolveTrait = function (_trait)
	{
		if (typeof _trait == "string")
		{
			if (_trait.find("trait.") == 0)
			{
				if (!(_trait in traitPathByID))
					return null;
				return { ID = _trait, Path = traitPathByID[_trait], Instance = null };
			}

			if (!(_trait in traitIDByPath))
				return null;
			return { ID = traitIDByPath[_trait], Path = _trait, Instance = null };
		}

		if (_trait != null && (typeof _trait == "instance" || typeof _trait == "table"))
		{
			try
			{
				return { ID = _trait.getID(), Path = null, Instance = _trait };
			}
			catch (e) {}
		}

		return null;
	},

	canAddTrait = function (_actor, _trait)
	{
		if (_actor == null || _actor.getSkills() == null)
			return false;

		local resolved = ::FromTheDeep.Zwerg.resolveTrait(_trait);
		if (resolved == null)
			return false;
		local id = resolved.ID;

		local skills = _actor.getSkills();
		if (skills.hasSkill(id))
			return false;

		if (::FromTheDeep.Zwerg.isMechanism(_actor))
		{
			if (::FromTheDeep.Zwerg.isMechanismTrait(id))
				return false;
		}
		else if (::FromTheDeep.Zwerg.isZwerg(_actor) && ::FromTheDeep.Zwerg.isForbiddenZwergTrait(id))
		{
			return false;
		}

		local owned = skills.query(::Const.SkillType.Trait, true);
		foreach (s in owned)
		{
			if (s.getID() == id)
				return false;
			try
			{
				if (s.isExcluded(id))
					return false;
			}
			catch (e) {}
		}

		local candidate = resolved.Instance;
		if (candidate == null && resolved.Path != null)
			candidate = ::new(resolved.Path);
		if (candidate != null)
		{
			foreach (s in owned)
			{
				try
				{
					if (candidate.isExcluded(s.getID()))
						return false;
				}
				catch (e) {}
			}
		}

		return true;
	},

	addZwergTrait = function (_actor, _trait, _replacementPool = null)
	{
		if (_actor == null)
			return null;

		if (!::FromTheDeep.Zwerg.isMechanism(_actor))
			::FromTheDeep.Zwerg.markZwerg(_actor);

		if (::FromTheDeep.Zwerg.canAddTrait(_actor, _trait))
		{
			local resolved = ::FromTheDeep.Zwerg.resolveTrait(_trait);
			local skill = resolved.Instance != null ? resolved.Instance : ::new(resolved.Path);
			if (skill.getContainer() != null)
				return null;
			_actor.getSkills().add(skill);
			return skill;
		}

		if (_replacementPool != null && typeof _replacementPool == "array")
		{
			local valid = [];
			foreach (candidate in _replacementPool)
			{
				if (::FromTheDeep.Zwerg.canAddTrait(_actor, candidate))
					valid.push(candidate);
			}
			if (valid.len() > 0)
			{
				local chosen = valid[::Math.rand(0, valid.len() - 1)];
				return ::FromTheDeep.Zwerg.addZwergTrait(_actor, chosen, null);
			}
		}

		return null;
	},

	removeForbiddenTraits = function (_actor)
	{
		if (_actor == null || _actor.getSkills() == null)
			return 0;
		local skills = _actor.getSkills();
		local removed = 0;
		foreach (id in ::FromTheDeep.Config.Zwerg.ForbiddenTraits)
		{
			if (skills.hasSkill(id))
			{
				skills.removeByID(id);
				if (!skills.hasSkill(id))
					removed++;
			}
		}
		return removed;
	},

	hasMechanismEnemy = function (_actor)
	{
		if (_actor == null || !_actor.isAlive() || !_actor.isPlacedOnMap())
			return false;

		local root = getroottable();
		if (!("Tactical" in root) || root.Tactical == null || root.Tactical.Entities == null)
			return false;

		foreach (enemy in root.Tactical.Entities.getAllInstancesAsArray())
		{
			if (enemy == null || enemy == _actor)
				continue;
			if (!enemy.isAlive() || !enemy.isPlacedOnMap())
				continue;
			if (_actor.isAlliedWith(enemy))
				continue;
			if (::FromTheDeep.Zwerg.isMechanism(enemy))
				return true;
		}
		return false;
	}
};

if (!("TooltipRegistry" in ::FromTheDeep))
{
	::FromTheDeep.TooltipRegistry <- {
		Scope = "mod_from_the_deep",
		Skills = [],
		Terms = []
	};
}
foreach (path in [hatePath, fearPath])
{
	if (::FromTheDeep.TooltipRegistry.Skills.find(path) == null)
		::FromTheDeep.TooltipRegistry.Skills.push(path);
}
