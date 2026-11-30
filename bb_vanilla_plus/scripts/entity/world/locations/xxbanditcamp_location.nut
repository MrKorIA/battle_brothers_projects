this.xxbanditcamp_location <- this.inherit("scripts/entity/world/location", {
	m = {},
	function getDescription()
	{
		return "A fortified wooden encampment used by outlaws to stash their loot, rest in between raids and play drinking games.";
	}

	function create()
	{
		this.location.create();
		this.m.TypeID = "location.xxbanditcamp";
		this.m.LocationType = this.Const.World.LocationType.Lair;
		this.m.IsDespawningDefenders = false;
		this.m.IsShowingDefenders = false;
		this.m.IsShowingBanner = true;
		this.m.IsAttackable = false;
		this.m.VisibilityMult = 2.0;
		this.m.Resources = 200;
		this.m.OnEnter = "event.xxbanditcamp_enter_event";
	}

	function onSpawned()
	{
		this.m.Name = this.World.EntityManager.getUniqueLocationName(this.Const.World.LocationNames.BanditCamp);
		this.location.onSpawned();
		this.Const.World.Common.addTroop(this, {
			Type = this.Const.World.Spawn.Troops.SkeletonMedium
		}, false);
	}

	function onInit()
	{
		this.location.onInit();
		this.addSprite("body").setBrush("world_bandit_camp_01");
	}

});

