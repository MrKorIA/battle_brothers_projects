this.perk_tree_builder <- {
	m = {},

	function fillWithRandomPerk(_tree, _skillsContainer, _addWeaponPerks = false, _hasAoE = false, _isSpecial = false, _removeNimble = false) {
		return _tree == null ? ::Nggh_MagicConcept.getEmptyPerkTree() : _tree;
	}
};
