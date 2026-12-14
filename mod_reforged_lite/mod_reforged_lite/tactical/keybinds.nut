::ReforgedLite.swapBagItemKeybind <- function( _idx )
{
	if (!this.m.TacticalScreen.isVisible() || this.isInputLocked()) return false;
	local entity = this.m.TacticalScreen.getTurnSequenceBarModule().getActiveEntity();
	if (entity == null || !entity.isPlayerControlled()) return false;
	return ::ReforgedLite.TacticalStats.equipBagItem(entity, _idx);
};

function addBagKeybind( _idx )
{
	::ReforgedLite.Mod.Keybinds.addSQKeybind("Tactical_SwapBagItem" + _idx, "f" + (_idx + 1), ::MSU.Key.State.Tactical, function() {
		return ::ReforgedLite.swapBagItemKeybind.call(this, _idx);
	}, "Смена предмета в сумке " + (_idx + 1), null, "Надевает предмет из соответствующей ячейки сумки активного персонажа.");
}

for (local i = 0; i < 4; ++i) addBagKeybind(i);
