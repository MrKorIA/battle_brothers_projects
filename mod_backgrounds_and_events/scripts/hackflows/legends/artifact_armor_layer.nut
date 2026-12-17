// Legends' layer, the engine loads every script
if (!("Legends" in getroottable())) return;

this.artifact_armor_layer <- this.inherit("scripts/items/legend_armor/legend_armor_upgrade", ::XBE.artifactLayer("legend_armor_upgrade", "armor", {
	m = {},
	function create()
	{
		this.legend_armor_upgrade.create();
		this.m.Type = this.Const.Items.ArmorUpgrades.Plate;
	}

	function copyLook( _inner )
	{
		this.m.SpriteBack = _inner.m.Sprite;
		this.m.SpriteDamagedBack = _inner.m.SpriteDamaged;
		this.m.SpriteCorpseBack = _inner.m.SpriteCorpse;
	}
}));
