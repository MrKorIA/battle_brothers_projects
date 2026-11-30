this.xxmob_bandit <- this.inherit("scripts/entity/tactical/human", {
	m = {	},
	function create()
	{
		this.m.Type = this.Const.EntityType.BanditRaider;
		this.m.BloodType = this.Const.BloodType.Red;
		this.m.XP = this.Const.Tactical.Actor.BanditRaider.XP;
		this.human.create();
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.UntidyMale;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = this.Const.Beards.Raider;
		this.m.AIAgent = this.new("scripts/ai/tactical/agents/bandit_melee_agent");
		this.m.AIAgent.setActor(this);
	}

	function onInit()
	{
		this.human.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.BanditRaider);
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.setAppearance();
		this.getSprite("socket").setBrush("bust_base_bandits");
		if (this.Math.rand(1, 100) <= 10)
		{
			local pox = this.getSprite("tattoo_head");
			pox.Visible = true;
			pox.setBrush("bust_head_pox_01");
		}
		else if (this.Math.rand(1, 100) <= 15)
		{
			local pox = this.getSprite("tattoo_head");
			pox.Visible = true;
			pox.setBrush("bust_head_darkeyes_01");
		}
		else
		{
			local dirt = this.getSprite("dirt");
			dirt.Visible = true;
			dirt.Alpha = this.Math.rand(150, 255);
		}

		if (this.Math.rand(1, 100) <= 25)
		{
			this.getSprite("eye_rings").Visible = true;
		}
		this.getSprite("armor").Saturation = 0.85;
		this.getSprite("helmet").Saturation = 0.85;
		this.getSprite("helmet_damage").Saturation = 0.85;
		this.getSprite("shield_icon").Saturation = 0.85;
		this.getSprite("shield_icon").setBrightness(0.85);
		b.IsSpecializedInBows = true;
		b.IsSpecializedInCrossbows = true;
		b.IsSpecializedInThrowing = true;
		b.IsSpecializedInAxes = true;
		b.IsSpecializedInDaggers = true;
		b.IsSpecializedInFlails = true;
		b.IsSpecializedInHammers = true;
		b.IsSpecializedInMaces = true;
		b.IsSpecializedInPolearms = true;
		b.IsSpecializedInSpears = true;
		b.IsSpecializedInSwords = true;
		b.IsSpecializedInCleavers = true;
		b.MeleeSkill += 5;
		b.RangedSkill += 5;
		b.Bravery += 5;
		if (this.Math.rand(1, 100) <= 25)
		{
			b.Hitpoints += 25;
			b.Bravery += 10;
		}
		if (this.Math.rand(1, 100) <= 9)
		{
			local ssk = this.new("scripts/skills/racial/champion_racial");
			ssk.m.ID = "racial.namedmon";
			ssk.m.Name = "Named";
			this.m.Skills.add(ssk);
			this.m.Name = this.Const.Strings.EntityName[this.m.Type] + " " + this.Const.Strings.CharacterNames[this.Math.rand(0, this.Const.Strings.CharacterNames.len() - 1)];
		}
		this.m.Skills.add(this.new("scripts/skills/perks/perk_brawny"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_coup_de_grace"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_bullseye"));
		this.m.Skills.add(this.new("scripts/skills/actives/rotation"));
		this.m.Skills.add(this.new("scripts/skills/actives/recover_skill"));
	}

	function onAppearanceChanged( _appearance, _setDirty = true )
	{
		this.actor.onAppearanceChanged(_appearance, false);
		this.setDirty(true);
	}

	function assignRandomEquipment()
	{
		local w;
		if (this.Math.rand(1, 100) <= 20)
		{
			w = [
			"weapons/goedendag",
			"weapons/billhook",
			"weapons/woodcutters_axe",
			"weapons/hooked_blade",
			"weapons/pike",
			"weapons/warbrand",
			"weapons/longaxe",
			"weapons/two_handed_wooden_hammer",
			"weapons/two_handed_wooden_flail",
			"weapons/two_handed_mace",
			"weapons/longsword",
			"weapons/longaxe"
			];
			w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
			this.m.Items.equip(w);
		}
		else
		{
			w = [
			"weapons/shortsword",
			"weapons/hand_axe",
			"weapons/boar_spear",
			"weapons/morning_star",
			"weapons/falchion",
			"weapons/arming_sword",
			"weapons/flail",
			"weapons/scramasax",
			"weapons/military_pick"
			];
			w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
			this.m.Items.equip(w);
			if (this.Math.rand(1, 100) <= 75)
			{
				if (this.Math.rand(1, 100) <= 75)
				{
					this.m.Items.equip(this.new("scripts/items/shields/wooden_shield"));
				}
				else
				{
					this.m.Items.equip(this.new("scripts/items/shields/kite_shield"));
				}
			}
		}

		if (this.getIdealRange() == 1 && this.Math.rand(1, 100) <= 35)
		{
			w = [
			"weapons/javelin",
			"weapons/throwing_axe"
			];
			if (this.Const.DLC.Unhold)
			{
				w.push("weapons/throwing_spear")
			}
			w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
			this.m.Items.addToBag(w);
		}

		if (this.Math.rand(1, 100) <= 70)
		{
			w = [
			"helmets/hood",
			"helmets/open_leather_cap",
			"helmets/full_leather_cap",
			"helmets/aketon_cap",
			"helmets/headscarf",
			"helmets/mouth_piece",
			"helmets/nasal_helmet",
			"helmets/dented_nasal_helmet",
			"helmets/nasal_helmet_with_rusty_mail",
			"helmets/rusty_mail_coif"
			];
			w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
			w.m.IsDroppedAsLoot = false;
			this.m.Items.equip(w);
		}

		w = [
			"armor/thick_tunic",
			"armor/leather_wraps",
			"armor/blotched_gambeson",
			"armor/ragged_surcoat",
			"armor/padded_leather",
			"armor/worn_mail_shirt",
			"armor/patched_mail_shirt",
			"armor/worn_mail_shirt",
			"armor/patched_mail_shirt",
			"armor/werewolf_hide_armor",
			"armor/werewolf_mail_armor",
			"armor/leather_lamellar",
			"armor/basic_mail_shirt"
		];
		w = this.new("scripts/items/" + w[this.Math.rand(0, w.len() - 1)]);
		w.m.IsDroppedAsLoot = false;
		this.m.Items.equip(w);
	}

});

