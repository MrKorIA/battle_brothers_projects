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

		if (this.m.Spriteset != "Southern")
			return;

		this.m.Sprite = "world_southern_village_townhall_01";
		this.m.Lighting = "world_southern_village_townhall_01_light";
		this.m.UIBackgroundCenter = "ui/settlements/southern_village_townhall_01";
		this.m.UIBackgroundLeft = "ui/settlements/desert_bg_houses_02_left";
		this.m.UIBackgroundRight = "ui/settlements/desert_bg_houses_02_right";
		this.m.UIRampPathway = "ui/settlements/desert_ramp_01_cobblestone";
		this.m.UISprite = "ui/settlement_sprites/southern_village_townhall_01.png";
		this.getSprite("body").setBrush(this.m.Sprite);
		this.getSprite("lighting").setBrush(this.m.Lighting);

		if (this.m.Buildings[6] != null)
		{
			this.m.Buildings[6].m.UIImage = "ui/settlements/townhall_01_management";
			this.m.Buildings[6].m.UIImageNight = "ui/settlements/townhall_01_management";
		}
	}

});

::StrongholdSouthernVisuals.HooksMod.hook("scripts/states/world_state", function(q) {
	q.onDeserialize = @(__original) function( _in )
	{
		__original(_in);

		foreach (hamlet in ::Stronghold.getPlayerFaction().getHamlets())
		{
			local parent = hamlet.getParent();
			if (!parent)
				continue;

			hamlet.m.Spriteset = parent.m.Spriteset;
			hamlet.updateTown();
			hamlet.updateLook();
		}
	}
});
