::StrongholdSouthernVisuals.HooksMod.hook("scripts/entity/world/settlements/stronghold_player_base", function(q) {
	q.StrongholdSouthernVisuals_applyBuildingVisuals <- function( _ret )
	{
		if (this.m.Spriteset != "Southern")
			return _ret;

		local sprites = ::Stronghold.VisualsMap.Southern.BuildingSprites;
		local prefix = "ui/settlements/";
		foreach (slot in _ret.Slots)
		{
			if (slot == null || slot.Image == null || slot.Image.slice(0, prefix.len()) != prefix)
				continue;

			local sprite = slot.Image.slice(prefix.len());
			if (sprite in sprites)
				slot.Image = prefix + sprites[sprite];
		}
		return _ret;
	}

	q.getUIInformation = @(__original) function()
	{
		return this.StrongholdSouthernVisuals_applyBuildingVisuals(__original());
	}

	q.getUIPreloadInformation <- function()
	{
		return this.StrongholdSouthernVisuals_applyBuildingVisuals(this.settlement.getUIPreloadInformation());
	}

	q.updateLook = @(__original) function()
	{
		if (this.m.Spriteset != "Southern")
		{
			__original();
		}
		else
		{
			local sprites = ::Stronghold.VisualsMap.Southern.World;
			local isOnSnow = this.getFlags().get("IsOnSnow");
			local i = this.getSize() - 1;
			local baseSprites = this.isUpgrading() ? sprites.Upgrading : sprites.Base;

			this.m.Sprite = baseSprites[i][0];
			this.m.Lighting = baseSprites[i][1];
			this.getSprite("body").setBrush(this.m.Sprite);
			this.m.UIBackgroundCenter = ::Stronghold.VisualsMap.Southern.Background.UIBackgroundCenter[i] + (isOnSnow ? "_snow" : "");
			this.m.UIBackgroundLeft = ::Stronghold.VisualsMap.Southern.Background.UIBackgroundLeft[i] + (isOnSnow ? "_snow" : "");
			this.m.UIBackgroundRight = ::Stronghold.VisualsMap.Southern.Background.UIBackgroundRight[i] + (isOnSnow ? "_snow" : "");
			this.m.UIRampPathway = ::Stronghold.VisualsMap.Southern.Background.UIRampPathway[i];
			this.m.TroopSprites = sprites.WorldmapFigure[i];
			this.m.HouseSprites = sprites.Houses;
			if (this.m.IsCoastal)
				this.m.UIBackgroundLeft = "ui/settlements/water_01";

			local light = this.getSprite("lighting");
			this.setSpriteColorization("lighting", false);
			if (this.m.Lighting != "")
				light.setBrush(this.m.Lighting);
			light.IgnoreAmbientColor = true;
			light.Alpha = 0;

			if (!this.hasSprite("threat_radius"))
				this.addSprite("threat_radius");
			local effectRadius = this.getSprite("threat_radius");
			effectRadius.setBrush("stronghold_threat_radius");
			effectRadius.Scale = this.getEffectRadius() * 0.2;
			effectRadius.Visible = this.m.BaseSettings.ShowEffectRadius;
		}

		if (this.m.Buildings[6] != null)
			this.m.Buildings[6].updateSprite();
	}
});
