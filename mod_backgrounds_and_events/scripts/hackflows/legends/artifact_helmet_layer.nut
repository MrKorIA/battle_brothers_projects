// Legends' layer, the engine loads every script
if (!("Legends" in getroottable())) return;

this.artifact_helmet_layer <- this.inherit("scripts/items/legend_helmets/legend_helmet_upgrade", ::XBE.artifactLayer("legend_helmet_upgrade", "helmet", {
	m = {},
	function create()
	{
		this.legend_helmet_upgrade.create();
		this.m.Type = this.Const.Items.HelmetUpgrades.Helm;
	}

	function copyLook( _inner )
	{
		this.m.Sprite = _inner.m.Sprite;
		this.m.SpriteDamaged = _inner.m.SpriteDamaged;
		this.m.SpriteCorpse = _inner.m.SpriteCorpse;
		this.m.HideHair = _inner.m.HideHair;
		this.m.HideBeard = _inner.m.HideBeard;
	}
}));
