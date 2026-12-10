::Nggh_MagicConcept.HooksMod.hook("scripts/skills/actives/sweep_skill", function ( q )
{
	q.create = @(__original) function()
	{
		__original();
		m.Description = "Размахивая своей могучей рукой в стороны, нанести урон нескольким целям, которым не повезло попасть под удар. Может отбросить цель.";
		m.Icon = "skills/active_112.png";
		m.IconDisabled = "skills/active_112_sw.png";
		m.Overlay = "active_112";
	}

	q.getTooltip = @() function()
	{
		local ret = this.getDefaultTooltip();
		ret.extend([
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Может поразить до 3 целей и никогда не поражает союзников"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/hitchance.png",
				text = "Может [color=" + ::Const.UI.Color.NegativeValue + "]отбросить[/color] цель при попадании"
			}
		]);
		return ret;
	}

	q.onTargetSelected <- function( _targetTile )
	{
		local ownTile = getContainer().getActor().getTile();
		local dir = ownTile.getDirectionTo(_targetTile);
		::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, _targetTile, _targetTile.Pos.X, _targetTile.Pos.Y);
		local nextDir = dir - 1 >= 0 ? dir - 1 : ::Const.Direction.COUNT - 1;

		if (ownTile.hasNextTile(nextDir)) {
			local nextTile = ownTile.getNextTile(nextDir);

			if (::Math.abs(nextTile.Level - ownTile.Level) <= 1)
				::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, nextTile, nextTile.Pos.X, nextTile.Pos.Y);
		}

		nextDir = nextDir - 1 >= 0 ? nextDir - 1 : ::Const.Direction.COUNT - 1;

		if (ownTile.hasNextTile(nextDir)) {
			local nextTile = ownTile.getNextTile(nextDir);

			if (::Math.abs(nextTile.Level - ownTile.Level) <= 1)
				::Tactical.getHighlighter().addOverlayIcon(::Const.Tactical.Settings.AreaOfEffectIcon, nextTile, nextTile.Pos.X, nextTile.Pos.Y);
		}
	}

	q.onAfterUpdate <- function( _properties )
	{
		m.FatigueCostMult = getContainer().getActor().getSkills().hasSkill("perk.unhold_mastery_fist") ? ::Const.Combat.WeaponSpecFatigueMult : 1.0;
	}

	q.onUpdate = @(__original) function( _properties )
	{
		local main = getContainer().getActor().getMainhandItem();
		m.IsHidden = !::MSU.isNull(main);

		if (!m.IsHidden) {
			__original(_properties);

			if (::Nggh_MagicConcept.Mod.ModSettings.getSetting("balance_mode").getValue() && ::MSU.isKindOf(getContainer().getActor(), "player")) {
				_properties.DamageRegularMin -= 5;
				_properties.DamageRegularMax -= 15;
			}

			return;
		}

		_properties.DamageRegularMin += 10;
		_properties.DamageRegularMax += 20;

		if (main.isItemType(::Const.Items.ItemType.TwoHanded))
			_properties.DamageRegularMax += 5;
	}
	
});
