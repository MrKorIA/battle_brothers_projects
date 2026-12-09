::ReforgedLite.HooksMod.hook("scripts/contracts/contracts/decisive_battle_contract", function(q) {
	q.RF_getOriginText = @() { function RF_getOriginText()
	{
		return ::ReforgedLite.Mod.Tooltips.parseString(
			format("Против %s примерно %s к %s %s",
				::ReforgedLite.NestedTooltips.getNestedFactionName(::World.FactionManager.getFaction(this.m.Flags.get("EnemyNobleHouse"))),
				::ReforgedLite.Text.getDaysAndHalf(this.RF_getDaysRequiredToTravel(this.RF_getTile(this.getHome()), this.m.WarcampTile) * ::World.getTime().SecondsPerDay),
				::Const.Strings.Direction8[this.getHome().getTile().getDirection8To(this.m.WarcampTile)],
				::MSU.isEqual(::World.State.getCurrentTown(), this.getHome()) ? "отсюда" : ::ReforgedLite.NestedTooltips.getNestedWorldEntityName(this.getHome())
			)
		);
	}}.RF_getOriginText;

	q.onSerialize = @(__original) { function onSerialize( _out )
	{
		if (!::MSU.isNull(this.m.WarcampTile))
		{
			this.m.Flags.set("RF_WarcampTileSquareCoords", format("%i,%i", this.m.WarcampTile.SquareCoords.X, this.m.WarcampTile.SquareCoords.Y));
		}
		__original(_out);
	}}.onSerialize;

	q.onDeserialize = @(__original) { function onDeserialize( _in )
	{
		__original(_in);
		if (this.m.Flags.has("RF_WarcampTileSquareCoords"))
		{
			local coords = split(this.m.Flags.get("RF_WarcampTileSquareCoords"), ",");
			this.m.WarcampTile = ::World.getTileSquare(coords[0].tointeger(), coords[1].tointeger());
			this.m.Flags.remove("RF_WarcampTileSquareCoords");
		}
	}}.onDeserialize;
});
