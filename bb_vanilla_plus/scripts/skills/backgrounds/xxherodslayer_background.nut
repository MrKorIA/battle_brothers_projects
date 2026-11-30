this.xxherodslayer_background <- this.inherit("scripts/skills/backgrounds/character_background", {
	m = {},
	function create()
	{
		this.character_background.create();
		this.m.ID = "background.xxherosp";
		this.m.Name = "Demon Slayer";
		this.m.Icon = "ui/traits/trait_icon_26.png";
		this.m.BackgroundDescription = "To stand against the threats to humanity, Demon Slayers are those who have chosen the path of the half-demon through ancient magic. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
		this.m.GoodEnding = "%name% retired from %companyname%. After retirement, he continued his life as a mercenary and adventurer, gaining fame for his many exploits, and his stories became legendary and passed down to future generations.";
		this.m.BadEnding = "%name% retired from %companyname%. Since then, no one has heard any news about %name%";
		this.m.HiringCost = 100000;
		this.m.DailyCost = 35;
		this.m.Excluded = [
			"trait.dumb",
			"trait.greedy",
			"trait.night_blind",
			"trait.short_sighted",
			"trait.superstitious",
			"trait.paranoid",
			"trait.disloyal",
			"trait.fear_undead",
			"trait.fear_beasts",
			"trait.fear_greenskins",
			"trait.ailing",
			"trait.clubfooted",
			"trait.irrational",
			"trait.hesitant",
			"trait.tiny",
			"trait.fragile",
			"trait.clumsy",
			"trait.fainthearted",
			"trait.craven",
			"trait.bleeder",
			"trait.dastard",
			"trait.insecure",
			"trait.asthmatic"
		];
		this.m.Faces = this.Const.Faces.AllMale;
		this.m.Hairs = this.Const.Hair.Military;
		this.m.HairColors = this.Const.HairColors.All;
		this.m.Beards = null;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.BeardChance = 0;
		this.m.Names = this.Const.Strings.AncientDeadNames;
	}

	function getTooltip()
	{
		return [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=#135213]+20%[/color] Damage"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=#135213]+2[/color] Vision"
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/special.png",
				text = "[color=#135213]+5[/color] Fatigue regeneration per turn"
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "When killing enemy : [color=#135213]2[/color] AP recovery"
			}
		];
	}

	function onBuildDescription()
	{
		return "To stand against the threats to humanity, %name% has chosen the path of the half-demon through ancient magic. [color=" + this.Const.UI.Color.NegativeValue + "](Warning: This character cannot use skill books.)[/color]";
	}

	function onChangeAttributes()
	{
		local c = {
			Hitpoints = [
				20,
				20
			],
			Bravery = [
				10,
				10
			],
			Stamina = [
				10,
				10
			],
			MeleeSkill = [
				10,
				10
			],
			RangedSkill = [
				20,
				20
			],
			MeleeDefense = [
				0,
				0
			],
			RangedDefense = [
				0,
				0
			],
			Initiative = [
				10,
				10
			]
		};
		return c;
	}

	function onSetAppearance()
	{
		local actor = this.getContainer().getActor();
		local body = actor.getSprite("body");
		local head = actor.getSprite("head");
		local tattoo_body = actor.getSprite("tattoo_body");
		local tattoo_head = actor.getSprite("tattoo_head");
		body.Saturation = 0.2;
		head.Saturation = body.Saturation;
		if (this.Math.rand(0, 1) == 1)
		{
			tattoo_head.setBrush("warpaint_02_head");
			tattoo_body.setBrush("tattoo_0" + this.Math.rand(6, 6) + "_" + body.getBrush().Name);
			tattoo_head.Saturation = 2.5;
			tattoo_body.Saturation = 2.0;
		}
		else
		{
			if (this.Math.rand(0, 1) == 1)
			{
				tattoo_head.setBrush("tattoo_01_head");
			}
			else
			{
				tattoo_head.setBrush("bust_skeleton_head_detail_01");
			}
			tattoo_body.setBrush("tattoo_03_" + body.getBrush().Name);
			tattoo_head.Saturation = 5.5;
			tattoo_body.Saturation = 3.5;
		}
		tattoo_head.Visible = true;
		tattoo_head.Color = this.createColor("#8cff00");
		tattoo_body.Visible = true;
		tattoo_body.Color = this.createColor("#8cff00");
		actor.getSprite("permanent_injury_4").setBrush("zombie_rage_eyes");
		actor.getSprite("permanent_injury_4").Visible = true;
		actor.getSprite("permanent_injury_4").Color = this.createColor("#1aff00");
		actor.getSprite("permanent_injury_4").Saturation = 0.7;
	}

	function onAddEquipment()
	{
		local items = this.getContainer().getActor().getItems();
		local r = this.new("scripts/items/helmets/mouth_piece");
		r.setVariant(41);
		items.equip(r);
		items.equip(this.new("scripts/items/weapons/ancient/crypt_cleaver"));
		local sks = [
			"sb_acidbomb_skill",
			"sb_blackbomb_skill",
			"sb_firebomb_skill",
			"sb_waterbomb_skill",
			"sb_concent_skill",
			"sb_great_skill",
			"sb_mark_skill",
			"sb_march_skill"
		];
		sks = this.new("scripts/skills/actives/" + sks[this.Math.rand(0, sks.len() - 1)]);
		this.m.Container.add(sks);
		this.m.Container.add(this.new("scripts/skills/actives/sb_unlrage_skill"));
		this.m.Container.add(this.new("scripts/skills/perks/perk_nine_lives"));
	}

	function onUpdate( _properties )
	{
		this.character_background.onUpdate(_properties);
		_properties.DamageTotalMult += 0.2;
		_properties.FatigueRecoveryRate += 5;
		_properties.Vision += 2;
	}

	function onTargetKilled( _targetEntity, _skill )
	{
		local actor = this.getContainer().getActor();
		if (actor.isAlliedWith(_targetEntity))
		{
			return;
		}
		if (this.Tactical.TurnSequenceBar.getActiveEntity() != null && this.Tactical.TurnSequenceBar.getActiveEntity().getID() == actor.getID())
		{
			actor.setActionPoints(this.Math.min(actor.getActionPointsMax(), actor.getActionPoints() + 2));
			this.spawnIcon("status_effect_29", this.m.Container.getActor().getTile());
			actor.setDirty(true);
		}
	}

});

