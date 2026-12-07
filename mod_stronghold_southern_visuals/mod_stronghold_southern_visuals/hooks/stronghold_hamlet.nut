::StrongholdSouthernVisuals.HooksMod.hook("scripts/entity/world/settlements/stronghold_hamlet", function(q) {
	q.updateLook = @(__original) function()
	{
		__original();

		local sprites = ::Stronghold.VisualsMap[this.m.Spriteset];
		local worldSprites = "World" in sprites ? sprites.World : sprites;
		local isOnSnow = this.getFlags().get("IsOnSnow");
		local uiSprite = sprites.Base[1][0];
		this.m.TroopSprites = worldSprites.WorldmapFigure[3];
		this.m.HouseSprites = worldSprites.Houses;
		this.m.Sprite = worldSprites.Base[1][0];
		this.m.Lighting = worldSprites.Base[1][1];
		this.m.UIBackgroundCenter = sprites.Background.UIBackgroundCenter[1] + (isOnSnow ? "_snow" : "");
		this.m.UIBackgroundLeft = sprites.Background.UIBackgroundLeft[1] + (isOnSnow ? "_snow" : "");
		this.m.UIBackgroundRight = sprites.Background.UIBackgroundRight[1] + (isOnSnow ? "_snow" : "");
		this.m.UIRampPathway = sprites.Background.UIRampPathway[1];
		this.m.UISprite = "ui/settlement_sprites/" + uiSprite + ".png";
		this.getSprite("body").setBrush(this.m.Sprite);
		if (this.m.Lighting != "")
			this.getSprite("lighting").setBrush(this.m.Lighting);
		if (this.m.Buildings[6] != null)
			this.m.Buildings[6].updateSprite();
	}

	q.onDeserialize = @(__original) function( _in )
	{
		__original(_in);

		local parent = this.getParent();
		if (parent)
			this.m.Spriteset = parent.m.Spriteset;
		this.updateLook();
		this.updateTown();
	}
});
