var NgghPerkTree = {};

NgghPerkTree.CharacterScreenPerksModule_loadPerkTreesWithBrotherData
    = CharacterScreenPerksModule.prototype.loadPerkTreesWithBrotherData;
CharacterScreenPerksModule.prototype.loadPerkTreesWithBrotherData = function (_brother) {
    if (_brother.nggh_perkTree) {
        this.resetPerkTree(this.mPerkTree);
        this.onPerkTreeLoaded(null, _brother.nggh_perkTree);
        this.mPerkTree.ngghTree = true;
    } else if (this.mPerkTree && this.mPerkTree.ngghTree) {
        this.onPerkTreeLoaded(null, this.mDataSource.getPerkTrees());
        this.mPerkTree.ngghTree = false;
    }
    NgghPerkTree.CharacterScreenPerksModule_loadPerkTreesWithBrotherData.call(this, _brother);
};
