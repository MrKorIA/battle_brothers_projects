this.xxmob_hunscaptain <- this.inherit("scripts/entity/tactical/human", {
	m = {	},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M47;
		this.m.Type = this.Const.EntityType.AlpShadow;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.OrcBerserker.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.WildMale;
		this.m.Hairs = null;
		this.m.HairColors = this.Const.HairColors.Southern;
		this.m.Beards = null;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/xxmonster_a_agent");
		this.m.AIAgent.setActor(this);
		this.getFlags().add("huns");
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditPoacher);
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInAxes = true;
		b.IsSpecializedInMaces = true;
		b.IsSpecializedInFlails = true;
		b.IsSpecializedInPolearms = true;
		b.IsSpecializedInThrowing = true;
		b.IsSpecializedInHammers = true;
		b.IsSpecializedInSpears = true;
		b.IsSpecializedInCleavers = true;
		b.IsSpecializedInBows = true;
		if (!this.Tactical.State.isScenarioMode() && this.World.getTime().Days >= 155)
		{
			b.DamageTotalMult += 0.2;
		}
		b.Hitpoints += 200;
		b.MeleeSkill += 25;
		b.RangedSkill += 25;
		b.MeleeDefense += 25;
		b.RangedDefense += 10;
		b.Bravery += 50;
		b.Stamina += 50;
		b.Initiative += 120;
		b.Vision += 2;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		local rrr_type;
		rrr_type = [
			"",
			"",
			"beard_black_02",
			"beard_black_03",
			"beard_black_04",
			"beard_black_05",
			"beard_black_06",
			"beard_black_07",
			"beard_black_09",
			"beard_black_10",
			"beard_black_11",
			"beard_black_16"
		];
		rrr_type = rrr_type[this.Math.rand(0, rrr_type.len() - 1)]
		this.getSprite("tattoo_head").setBrush(rrr_type);
		this.getSprite("head").Color = this.createColor("#d6b074");
		this.getSprite("body").Color = this.getSprite("head").Color;
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_quick_hands"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_pathfinder"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_battle_forged"));
		this.m.Skills.add(this.new("scripts/skills/actives/ai_damaged_passive"));
		local bh = this.new("scripts/skills/actives/ai_bonushit");
		bh.m.HitChanceBonus = 7;
		this.m.Skills.add(bh);
		bh = this.new("scripts/skills/actives/footwork");
		bh.m.ActionPointCost = 2;
		this.m.Skills.add(bh);
	}

	function assignRandomEquipment()
	{
		this.m.Items.equip(this.new("scripts/items/helmets/xxhat_hunshelm"));
		this.m.Items.equip(this.new("scripts/items/shields/xxhorse_shield"));
		this.m.Items.equip(this.new("scripts/items/ammo/quiver_of_arrows"));
		this.m.Items.equip(this.new("scripts/items/weapons/named/xx_mob_hunsbow"));
		this.m.Items.addToBag(this.new("scripts/items/weapons/named/xx_mob_hunspike"));
		local xxitems = [
			34,
			39,
			88,
			89
		];
		local itt = this.new("scripts/items/armor/named/black_leather_armor");
		itt.setVariant(xxitems[this.Math.rand(0, xxitems.len() - 1)]);
		itt.m.Condition = 300;
		itt.m.ConditionMax = itt.m.Condition;
		this.m.Items.equip(itt);
		if (this.Math.rand(1, 3) == 3)
		{
			if (this.Math.rand(1, 2) == 2)
			{
				itt.setUpgrade(this.new("scripts/items/armor_upgrades/unhold_fur_upgrade"));
			}
			else
			{
				itt.setUpgrade(this.new("scripts/items/armor_upgrades/direwolf_pelt_upgrade"));
			}
		}
	}

	function onTurnStart()
	{
		this.actor.onTurnStart();
		if (this.Tactical.Entities.isEnemyRetreating() || this.Tactical.State.isAutoRetreat() || !this.m.IsAlive || this.m.IsDying)
		{
			return;
		}

		if (this.actor.getSkills().hasSkill("effects.disarmed"))
		{
			return;
		}

		local mainh = this.actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);
		if (mainh == null)
		{
			return;
		}

		if (this.actor.getTile().hasZoneOfControlOtherThan(this.actor.getAlliedFactions()))
		{
			if (mainh.isItemType(this.Const.Items.ItemType.RangedWeapon))
			{
				this.m.Items.unequip(this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
				this.m.Items.equip(this.new("scripts/items/weapons/named/xx_mob_hunspike"));
			}
		}
		else
		{
			if (mainh.isItemType(this.Const.Items.ItemType.MeleeWeapon) && this.Math.rand(7, 9) == 7)
			{
				this.m.Items.unequip(this.m.Items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
				this.m.Items.equip(this.new("scripts/items/weapons/named/xx_mob_hunsbow"));
			}
		}
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 9)
			{
				if ("LegendMod" in this.Const) {}	else {
					loot = this.new("scripts/items/helmets/xxhat_hunshelm");
					loot.drop(_tile);
				}
			}
			if (this.Math.rand(1, 100) <= 30)
			{
				loot = this.new("scripts/items/supplies/money_item");
				loot.m.IsDroppedAsLoot = true;
				loot.setAmount(this.Math.rand(100, 500));
				loot.drop(_tile);
			}
		}
		this.onDeathH(_killer, _skill, _tile, _fatalityType);
	}

});

