this.xxmob_cultist <- this.inherit("scripts/entity/tactical/human", {
	m = {},
	function create()
	{
		this.m.Name = this.Const.Strings.FT.M24;
		this.m.Type = this.Const.EntityType.Cultist;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.Cultist.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.Military;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.All;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bounty_hunter_melee_agent");
		this.m.AIAgent.removeBehavior(this.Const.AI.Behavior.ID.Retreat);
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.Cultist);
		b.IsSpecializedInThrowing = true;
		b.IsSpecializedInPolearms = true;
		b.IsSpecializedInFlails = true;
		b.IsSpecializedInMaces = true;
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInCleavers = true;
		b.MeleeSkill += this.Math.rand(1, 10);
		b.Bravery += 20;
		b.Stamina += 20;
		b.Hitpoints += 50;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_beasts");
		this.actor.getSprite("tattoo_body").setBrush("tattoo_01_" + this.actor.getSprite("body").getBrush().Name);
		this.actor.getSprite("tattoo_body").Visible = true;
		this.actor.getSprite("tattoo_head").setBrush("tattoo_01_head");
		this.actor.getSprite("tattoo_head").Visible = true;
		this.m.Skills.add(this.new("scripts/skills/perks/perk_backstabber"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_berserk"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.m.Skills.add(this.new("scripts/skills/effects/dodge_effect"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_nimble"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_overwhelm"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_fast_adaption"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_duelist"));
	}

	function assignRandomEquipment()
	{
		local w = [
			"weapons/pike",
			"weapons/billhook",
			"weapons/warbrand",
			"weapons/longsword",
			"weapons/arming_sword",
			"weapons/winged_mace",
			"weapons/flail"
		];
		if (this.Const.DLC.Unhold && this.Const.DLC.Wildmen && this.Const.DLC.Desert)
		{
			w.extend([
				"weapons/scimitar",
				"weapons/shamshir",
				"weapons/three_headed_flail",
				"weapons/oriental/two_handed_saif",
				"weapons/oriental/two_handed_scimitar"
			]);
		}
		w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
		w.m.IsDroppedAsLoot = false;
		this.m.Items.equip(w);
		w = [
			"helmets/cultist_hood",
			"helmets/cultist_leather_hood"
		];
		w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
		w.m.IsDroppedAsLoot = false;
		this.m.Items.equip(w);
		w = [
			"armor/leather_wraps",
			"armor/worn_mail_shirt",
			"armor/cultist_leather_robe",
			"armor/monk_robe"
		];
		w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
		w.m.IsDroppedAsLoot = false;
		this.m.Items.equip(w);
		if (this.Math.rand(1, 100) <= 50)
		{
			if (this.Math.rand(1, 2) == 1 && this.Const.DLC.Unhold)
			{
				this.m.Items.addToBag(this.new("scripts/items/weapons/throwing_spear"));
			}
			else
			{
				this.m.Items.addToBag(this.new("scripts/items/weapons/javelin"));
			}
		}
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_killer == null || _killer.getFaction() == this.Const.Faction.Player || _killer.getFaction() == this.Const.Faction.PlayerAnimals)
		{
			local loot;
			if (this.Math.rand(1, 100) <= 20)
			{
				loot = this.new("scripts/items/supplies/money_item");
				loot.m.IsDroppedAsLoot = true;
				loot.setAmount(this.Math.rand(50, 200));
				loot.drop(_tile);
			}
		}
		this.human.onDeath(_killer, _skill, _tile, _fatalityType);
	}

});

