local gt = this.getroottable();

//gt.Const.ProjectileType.xxempty <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxgreenspear <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxmagicspear <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_01 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_02 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_03 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_04 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_05 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.xxprojectile_06 <- gt.Const.ProjectileType.len() - 1;
//gt.Const.ProjectileType.COUNT += 9;
//
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//gt.Const.ProjectileDecals.push([""]);
//
//gt.Const.ProjectileSprite.push("bust_slime_dead");
//gt.Const.ProjectileSprite.push("blood_spray_green_01");
//gt.Const.ProjectileSprite.push("effect_lightning_02");
//gt.Const.ProjectileSprite.push("xxprojectile_01");
//gt.Const.ProjectileSprite.push("xxprojectile_02");
//gt.Const.ProjectileSprite.push("xxprojectile_03");
//gt.Const.ProjectileSprite.push("xxprojectile_04");
//gt.Const.ProjectileSprite.push("xxprojectile_05");
//gt.Const.ProjectileSprite.push("xxprojectile_06");

local function addProjectileType( _key, _decals, _sprite )
{
    local targetSize = ::Const.ProjectileType.COUNT;

    while (::Const.ProjectileDecals.len() < targetSize)
    {
        ::Const.ProjectileDecals.push([]);
    }

    while (::Const.ProjectileSprite.len() < targetSize)
    {
        ::Const.ProjectileSprite.push("");
    }

    ::Const.ProjectileType[_key] <- ::Const.ProjectileType.COUNT;
    ::Const.ProjectileType.COUNT += 1;
    ::Const.ProjectileDecals.push(_decals);
    ::Const.ProjectileSprite.push(_sprite);
}

addProjectileType("xxempty", [""], "bust_slime_dead");
addProjectileType("xxgreenspear", [""], "blood_spray_green_01");
addProjectileType("xxmagicspear", [""], "effect_lightning_02");
addProjectileType("xxprojectile_01", [""], "xxprojectile_01");
addProjectileType("xxprojectile_02", [""], "xxprojectile_02");
addProjectileType("xxprojectile_03", [""], "xxprojectile_03");
addProjectileType("xxprojectile_04", [""], "xxprojectile_04");
addProjectileType("xxprojectile_05", [""], "xxprojectile_05");
addProjectileType("xxprojectile_06", [""], "xxprojectile_06");

//::Const.FactionTrait.Actions[::Const.FactionTrait.Beasts].extend(["scripts/factions/actions/send_vanilla_beast_roamers_action"]);

gt.Const.Tactical.AlpFogParticles <- [
	{
		Delay = 0,
		Quantity = 50,
		LifeTimeQuantity = 0,
		SpawnRate = 9,
		Brushes = [
			"ash_light_01",
			"ash_light_02"
		],
		Stages = [
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("000000cc"),
				ColorMax = this.createColor("031c02cc"),
				ScaleMin = 0.4,
				ScaleMax = 0.6,
				RotationMin = 0,
				RotationMax = 359,
				TorqueMin = -10,
				TorqueMax = 10,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.5, 0.5),
				DirectionMax = this.createVec(0.5, 0.5),
				SpawnOffsetMin = this.createVec(-50, -40),
				SpawnOffsetMax = this.createVec(50, 20),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 2.0,
				LifeTimeMax = 3.0,
				ColorMin = this.createColor("000000ff"),
				ColorMax = this.createColor("031c02ff"),
				ScaleMin = 0.5,
				ScaleMax = 0.7,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("00000080"),
				ColorMax = this.createColor("031c0280"),
				ScaleMin = 0.6,
				ScaleMax = 0.8,
				VelocityMin = 10,
				VelocityMax = 30,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			}
		]
	},
	{
		Delay = 0,
		Quantity = 10,
		LifeTimeQuantity = 0,
		SpawnRate = 2,
		Brushes = [
			"dust_light_01",
			"dust_light_02"
		],
		Stages = [
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("000000cc"),
				ColorMax = this.createColor("031c02cc"),
				ScaleMin = 0.4,
				ScaleMax = 0.6,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.5, 0.5),
				DirectionMax = this.createVec(0.5, 0.5),
				SpawnOffsetMin = this.createVec(-50, -40),
				SpawnOffsetMax = this.createVec(50, 10),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 2.0,
				LifeTimeMax = 3.0,
				ColorMin = this.createColor("000000ff"),
				ColorMax = this.createColor("031c02ff"),
				ScaleMin = 0.5,
				ScaleMax = 0.7,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("00000080"),
				ColorMax = this.createColor("031c0280"),
				ScaleMin = 0.6,
				ScaleMax = 0.8,
				VelocityMin = 10,
				VelocityMax = 30,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			}
		]
	}
];
gt.Const.Tactical.RaiseUndeadParticles2 <- [
	{
		Delay = 0,
		Quantity = 100,
		LifeTimeQuantity = 100,
		SpawnRate = 100,
		Brushes = [
			"effect_fire_01",
			"effect_fire_02",
			"effect_fire_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.1,
				ColorMin = this.createColor("00000000"),
				ColorMax = this.createColor("031c0200"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				TorqueMin = -10,
				TorqueMax = 10,
				VelocityMin = 110,
				VelocityMax = 130,
				DirectionMin = this.createVec(-0.1, 0.8),
				DirectionMax = this.createVec(0.1, 0.8),
				SpawnOffsetMin = this.createVec(-50, -40),
				SpawnOffsetMax = this.createVec(50, 10),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 0)
			},
			{
				LifeTimeMin = 0.7,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("000000ff"),
				ColorMax = this.createColor("031c02ff"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				VelocityMin = 160,
				VelocityMax = 200,
				DirectionMin = this.createVec(-0.1, 0.8),
				DirectionMax = this.createVec(0.1, 0.8),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 0)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("00000000"),
				ColorMax = this.createColor("031c0200"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				VelocityMin = 160,
				VelocityMax = 200,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 0)
			}
		]
	},
	{
		Delay = 0,
		Quantity = 100,
		LifeTimeQuantity = 100,
		SpawnRate = 100,
		Brushes = [
			"effect_fire_01",
			"effect_fire_02",
			"effect_fire_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.1,
				ColorMin = this.createColor("00000000"),
				ColorMax = this.createColor("031c0200"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				TorqueMin = -10,
				TorqueMax = 10,
				VelocityMin = 100,
				VelocityMax = 150,
				DirectionMin = this.createVec(-0.2, 0.2),
				DirectionMax = this.createVec(0.2, 0.2),
				SpawnOffsetMin = this.createVec(-50, -30),
				SpawnOffsetMax = this.createVec(50, 20),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10)
			},
			{
				LifeTimeMin = 0.7,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("000000ff"),
				ColorMax = this.createColor("031c02ff"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				VelocityMin = 100,
				VelocityMax = 150,
				DirectionMin = this.createVec(-0.2, 0.3),
				DirectionMax = this.createVec(0.2, 0.3),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("00000000"),
				ColorMax = this.createColor("031c0200"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				VelocityMin = 100,
				VelocityMax = 150,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10)
			}
		]
	}
];
gt.Const.Tactical.MortarImpactParticles2 <- [
	{
		Delay = 0,
		Quantity = 250,
		LifeTimeQuantity = 250,
		SpawnRate = 512,
		Brushes = [
			"effect_fire_01",
			"effect_fire_02",
			"effect_fire_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("cff9ff00"),
				ColorMax = this.createColor("cff9ff00"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				SpawnOffsetMin = this.createVec(-20, -60),
				SpawnOffsetMax = this.createVec(20, -20),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("3decffff"),
				ColorMax = this.createColor("3decffff"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("52f1fcf0"),
				ColorMax = this.createColor("52f1fcf0"),
				ScaleMin = 1.0,
				ScaleMax = 1.25,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.3,
				ColorMin = this.createColor("00d1d800"),
				ColorMax = this.createColor("00d1d800"),
				ScaleMin = 1.25,
				ScaleMax = 1.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			}
		]
	},
	{
		Delay = 0,
		Quantity = 75,
		LifeTimeQuantity = 75,
		SpawnRate = 512,
		Brushes = [
			"blood_splatter_sand_01",
			"blood_splatter_sand_02",
			"blood_splatter_bones_01",
			"blood_splatter_bones_01",
			"blood_splatter_red_08",
			"blood_splatter_red_09"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("fffffff00"),
				ColorMax = this.createColor("fffffff00"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				SpawnOffsetMin = this.createVec(-20, -60),
				SpawnOffsetMax = this.createVec(20, -20),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("ffffffff"),
				ColorMax = this.createColor("ffffffff"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("fffffff0"),
				ColorMax = this.createColor("fffffff0"),
				ScaleMin = 1.0,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				ForceMin = this.createVec(0, -90),
				ForceMax = this.createVec(0, -90)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.3,
				ColorMin = this.createColor("ffffff00"),
				ColorMax = this.createColor("ffffff00"),
				ScaleMin = 1.0,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 500,
				VelocityMax = 600,
				ForceMin = this.createVec(0, -90),
				ForceMax = this.createVec(0, -90)
			}
		]
	},
	{
		Delay = 0,
		Quantity = 80,
		LifeTimeQuantity = 80,
		SpawnRate = 512,
		Brushes = [
			"explosion_01",
			"explosion_01",
			"explosion_02"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("cff9ff00"),
				ColorMax = this.createColor("cff9ff00"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				SpawnOffsetMin = this.createVec(-20, -60),
				SpawnOffsetMax = this.createVec(20, -20),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.3,
				ColorMin = this.createColor("3decffff"),
				ColorMax = this.createColor("3decffff"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				DirectionMin = this.createVec(-1.0, 0.25),
				DirectionMax = this.createVec(1.0, 1.0),
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.3,
				ColorMin = this.createColor("52f1fcf0"),
				ColorMax = this.createColor("52f1fcf0"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			},
			{
				LifeTimeMin = 0.3,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("00d1d800"),
				ColorMax = this.createColor("00d1d800"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				ForceMin = this.createVec(0, 90),
				ForceMax = this.createVec(0, 90)
			}
		]
	},
	{
		Delay = 0,
		Quantity = 12,
		LifeTimeQuantity = 12,
		SpawnRate = 512,
		Brushes = [
			"explosion_01",
			"explosion_02",
			"explosion_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("51e4e800"),
				ColorMax = this.createColor("51e4e800"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				DirectionMin = this.createVec(-1.25, 0.25),
				DirectionMax = this.createVec(1.25, 0.25),
				SpawnOffsetMin = this.createVec(-10, -50),
				SpawnOffsetMax = this.createVec(10, -30),
				ForceMin = this.createVec(0, 10),
				ForceMax = this.createVec(0, 10)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("99fcff30"),
				ColorMax = this.createColor("99fcff30"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				DirectionMin = this.createVec(-1.25, 0.25),
				DirectionMax = this.createVec(1.25, 0.25),
				ForceMin = this.createVec(0, 10),
				ForceMax = this.createVec(0, 10)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("99fcff00"),
				ColorMax = this.createColor("99fcff00"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 300,
				VelocityMax = 400,
				ForceMin = this.createVec(0, 10),
				ForceMax = this.createVec(0, 10)
			}
		]
	},
	{
		Delay = 125,
		Quantity = 100,
		LifeTimeQuantity = 100,
		SpawnRate = 512,
		Brushes = [
			"ash_01",
			"ash_02",
			"ash_light_01",
			"ash_light_02"
		],
		Stages = [
			{
				LifeTimeMin = 0.25,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("ffffff00"),
				ColorMax = this.createColor("ffffff00"),
				ScaleMin = 0.5,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 200,
				VelocityMax = 300,
				DirectionMin = this.createVec(-1.0, -0.25),
				DirectionMax = this.createVec(1.0, 0.25),
				SpawnOffsetMin = this.createVec(-50, -60),
				SpawnOffsetMax = this.createVec(50, 30),
				ForceMin = this.createVec(0, 45),
				ForceMax = this.createVec(0, 45)
			},
			{
				LifeTimeMin = 0.25,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("ffffffff"),
				ColorMax = this.createColor("ffffffff"),
				ScaleMin = 1.0,
				ScaleMax = 1.25,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 75,
				VelocityMax = 150,
				DirectionMin = this.createVec(-0.5, -0.25),
				DirectionMax = this.createVec(0.5, 0.25),
				ForceMin = this.createVec(0, 45),
				ForceMax = this.createVec(0, 45)
			},
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("fffffff0"),
				ColorMax = this.createColor("fffffff0"),
				ScaleMin = 1.25,
				ScaleMax = 1.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 50,
				VelocityMax = 100,
				DirectionMin = this.createVec(0.0, 0.0),
				DirectionMax = this.createVec(0.0, 0.0),
				ForceMin = this.createVec(0, 45),
				ForceMax = this.createVec(0, 45)
			},
			{
				LifeTimeMin = 1.0,
				LifeTimeMax = 2.0,
				ColorMin = this.createColor("ffffff00"),
				ColorMax = this.createColor("ffffff00"),
				ScaleMin = 1.5,
				ScaleMax = 1.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 50,
				VelocityMax = 100,
				DirectionMin = this.createVec(0.0, 0.0),
				DirectionMax = this.createVec(0.0, 0.0),
				ForceMin = this.createVec(0, 45),
				ForceMax = this.createVec(0, 45)
			}
		]
	}
];
gt.Const.Tactical.AttackEffectThresh2 <- [
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	},
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	},
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	},
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	},
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	},
	{
		Brush = "effect_thresh2",
		Movement0 = this.createVec(0, 0),
		Movement1 = this.createVec(0, 0),
		Offset = this.createVec(0, 0)
	}
];
gt.Const.Tactical.HellFireParticles <- [
	{
		Delay = 0,
		Quantity = 230,
		LifeTimeQuantity = 0,
		SpawnRate = 156,
		Brushes = [
			"effect_fire_01",
			"effect_fire_02",
			"effect_fire_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.1,
				ColorMin = this.createColor("efffcf00"),
				ColorMax = this.createColor("ecffcf00"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 60,
				VelocityMax = 100,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				SpawnOffsetMin = this.createVec(-50, -45),
				SpawnOffsetMax = this.createVec(50, 5),
				ForceMin = this.createVec(0, 50),
				ForceMax = this.createVec(0, 80)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("dbff3dff"),
				ColorMax = this.createColor("eeffa1ff"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 60,
				VelocityMax = 100,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				ForceMin = this.createVec(0, 50),
				ForceMax = this.createVec(0, 80)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("fcf653f0"),
				ColorMax = this.createColor("c1fc53f0"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 60,
				VelocityMax = 100,
				ForceMin = this.createVec(0, 50),
				ForceMax = this.createVec(0, 80)
			},
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("c3d90000"),
				ColorMax = this.createColor("c3d90000"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 60,
				VelocityMax = 100,
				ForceMin = this.createVec(0, 50),
				ForceMax = this.createVec(0, 80)
			}
		]
	},
	{
		Delay = 100,
		Quantity = 40,
		LifeTimeQuantity = 0,
		SpawnRate = 21,
		Brushes = [
			"ash_01"
		],
		Stages = [
			{
				LifeTimeMin = 0.1,
				LifeTimeMax = 0.2,
				ColorMin = this.createColor("c1ff0000"),
				ColorMax = this.createColor("c1ff0000"),
				ScaleMin = 0.5,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				VelocityMin = 60,
				VelocityMax = 100,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				SpawnOffsetMin = this.createVec(-35, -45),
				SpawnOffsetMax = this.createVec(35, 0)
			},
			{
				LifeTimeMin = 2.0,
				LifeTimeMax = 3.0,
				ColorMin = this.createColor("e6ff9cff"),
				ColorMax = this.createColor("a4db00ff"),
				ScaleMin = 0.5,
				ScaleMax = 0.75,
				VelocityMin = 60,
				VelocityMax = 100,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10)
			},
			{
				LifeTimeMin = 0.2,
				LifeTimeMax = 0.3,
				ColorMin = this.createColor("f7ffde00"),
				ColorMax = this.createColor("97bf1b00"),
				ScaleMin = 0.75,
				ScaleMax = 1.0,
				VelocityMin = 0,
				VelocityMax = 0,
				ForceMin = this.createVec(0, -80),
				ForceMax = this.createVec(0, -80)
			}
		]
	}
];
gt.Const.Tactical.BeartrapParticles <- [
	{
		Delay = 0,
		Quantity = 30,
		LifeTimeQuantity = 0,
		SpawnRate = 5,
		Brushes = [
			"effect_lightning_01",
			"effect_lightning_02",
			"effect_lightning_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.45,
				LifeTimeMax = 0.65,
				ColorMin = this.createColor("9d821700"),
				ColorMax = this.createColor("f5e6aa00"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				TorqueMin = -10,
				TorqueMax = 10,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.5, 0.5),
				DirectionMax = this.createVec(0.5, 0.5),
				SpawnOffsetMin = this.createVec(-50, -40),
				SpawnOffsetMax = this.createVec(50, 20),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 2.0,
				LifeTimeMax = 3.0,
				ColorMin = this.createColor("9d82172d"),
				ColorMax = this.createColor("f5e6aa2d"),
				ScaleMin = 0.5,
				ScaleMax = 1.0,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 0.3,
				LifeTimeMax = 0.5,
				ColorMin = this.createColor("9d821700"),
				ColorMax = this.createColor("f5e6aa00"),
				ScaleMin = 0.5,
				ScaleMax = 1.0,
				VelocityMin = 10,
				VelocityMax = 30,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			}
		]
	},
	{
		Delay = 0,
		Quantity = 20,
		LifeTimeQuantity = 0,
		SpawnRate = 4,
		Brushes = [
			"miasma_effect_02",
			"miasma_effect_03"
		],
		Stages = [
			{
				LifeTimeMin = 0.75,
				LifeTimeMax = 1.25,
				ColorMin = this.createColor("9d821700"),
				ColorMax = this.createColor("f5e6aa00"),
				ScaleMin = 0.25,
				ScaleMax = 0.5,
				RotationMin = 0,
				RotationMax = 359,
				TorqueMin = -10,
				TorqueMax = 10,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.5, 0.5),
				DirectionMax = this.createVec(0.5, 0.5),
				SpawnOffsetMin = this.createVec(-50, -40),
				SpawnOffsetMax = this.createVec(50, 20),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 4.0,
				LifeTimeMax = 6.0,
				ColorMin = this.createColor("9d82172d"),
				ColorMax = this.createColor("f5e6aa2d"),
				ScaleMin = 0.5,
				ScaleMax = 1.0,
				VelocityMin = 10,
				VelocityMax = 30,
				DirectionMin = this.createVec(-0.4, 0.6),
				DirectionMax = this.createVec(0.4, 0.6),
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			},
			{
				LifeTimeMin = 0.5,
				LifeTimeMax = 1.0,
				ColorMin = this.createColor("9d821700"),
				ColorMax = this.createColor("f5e6aa00"),
				ScaleMin = 0.5,
				ScaleMax = 1.0,
				VelocityMin = 10,
				VelocityMax = 30,
				ForceMin = this.createVec(0, 0),
				ForceMax = this.createVec(0, 10),
				FlickerEffect = false
			}
		]
	}
];

gt.onDeathB <- function ( _killer, _skill, _tile, _fatalityType )
{
	if (_tile != null)
	{
		for( local i = 0; i < this.Const.Tactical.KrakenDevourVictimParticles.len(); i = ++i )
		{
			this.Tactical.spawnParticleEffect(false, this.Const.Tactical.KrakenDevourVictimParticles[i].Brushes, _tile, this.Const.Tactical.KrakenDevourVictimParticles[i].Delay, this.Const.Tactical.KrakenDevourVictimParticles[i].Quantity, this.Const.Tactical.KrakenDevourVictimParticles[i].LifeTimeQuantity, this.Const.Tactical.KrakenDevourVictimParticles[i].SpawnRate, this.Const.Tactical.KrakenDevourVictimParticles[i].Stages);
		}
		for( local i = 0; i < this.Const.Tactical.GruesomeFeastParticles.len(); i = ++i )
		{
			this.Tactical.spawnParticleEffect(false, this.Const.Tactical.GruesomeFeastParticles[i].Brushes, _tile, this.Const.Tactical.GruesomeFeastParticles[i].Delay, this.Const.Tactical.GruesomeFeastParticles[i].Quantity, this.Const.Tactical.GruesomeFeastParticles[i].LifeTimeQuantity, this.Const.Tactical.GruesomeFeastParticles[i].SpawnRate, this.Const.Tactical.GruesomeFeastParticles[i].Stages);
		}
		local flip = this.Math.rand(0, 100) < 50;
		this.m.IsCorpseFlipped = flip;
		this.spawnBloodPool(_tile, 1);
		local decal = _tile.spawnDetail("bust_xxcorpse_0" + this.Math.rand(1, 2), this.Const.Tactical.DetailFlag.Corpse, flip, false);
		decal.Scale = this.Math.rand(1, 10) * 0.01 + 1.1;
		decal.varySaturation(0.2);
		decal.varyColor(0.2, 0.2, 0.2);
		this.spawnTerrainDropdownEffect(_tile);
		local corpse = clone this.Const.Corpse;
		corpse.Faction = this.getFaction();
		corpse.CorpseName = this.getName();
		corpse.Tile = _tile;
		corpse.IsHeadAttached = true;
		corpse.IsConsumable = true;
		corpse.IsResurrectable = false;
		_tile.Properties.set("Corpse", corpse);
		this.Tactical.Entities.addCorpse(_tile);
	}
	this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
}

gt.onDeathH <- function ( _killer, _skill, _tile, _fatalityType )
{
	local appearance = this.getItems().getAppearance();
	local flip = this.Math.rand(0, 100) < 50;
	this.m.IsCorpseFlipped = flip;

	if (_tile != null)
	{
		local sprite_body = this.getSprite("body");
		local sprite_head = this.getSprite("head");
		local sprite_hair = this.getSprite("hair");
		local sprite_beard = this.getSprite("beard");
		local sprite_beard_top = this.getSprite("beard_top");
		local sprite_surcoat = this.getSprite("surcoat");
		local sprite_accessory = this.getSprite("accessory");
		local sprite_accessory_special = this.getSprite("accessory_special");
		local sprite_body_tattoo = this.getSprite("tattoo_body");
		local sprite_head_tattoo = this.getSprite("tattoo_head");
		local decal = _tile.spawnDetail(sprite_body.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
		decal.Color = sprite_head.Color;
		decal.Saturation = sprite_head.Saturation;
		decal.Scale = 0.9;
		decal.setBrightness(0.9);

		if (sprite_body_tattoo.HasBrush && this.doesBrushExist(sprite_body_tattoo.getBrush().Name + "_dead"))
		{
			local decal = _tile.spawnDetail(sprite_body_tattoo.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Color = sprite_head.Color;
			decal.Saturation = sprite_head.Saturation;
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
		}

		if (appearance.CorpseArmor != "")
		{
			decal = _tile.spawnDetail(appearance.CorpseArmor, this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
		}

		if (this.m.Surcoat != null && this.doesBrushExist(sprite_surcoat.getBrush().Name + "_dead"))
		{
			decal = _tile.spawnDetail("surcoat_" + (this.m.Surcoat < 10 ? "0" + this.m.Surcoat : this.m.Surcoat) + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
		}

		if (sprite_accessory.HasBrush && this.doesBrushExist(sprite_accessory.getBrush().Name + "_dead"))
		{
			decal = _tile.spawnDetail(sprite_accessory.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
		}

		if (sprite_accessory_special.HasBrush && this.doesBrushExist(sprite_accessory_special.getBrush().Name + "_dead"))
		{
			decal = _tile.spawnDetail(sprite_accessory_special.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Scale = 0.9;
			decal.setBrightness(0.9);
		}

		if (_fatalityType == this.Const.FatalityType.None && (!_skill || _skill.getProjectileType() == this.Const.ProjectileType.None) && this.Math.rand(1, 100) <= 33)
		{
			decal = _tile.spawnDetail("dead_body_splatter", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Alpha = 160;
		}

		if (_fatalityType == this.Const.FatalityType.Disemboweled)
		{
			decal = _tile.spawnDetail("bust_body_guts_0" + this.Math.rand(1, 3), this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
			decal.Scale = 0.9;
		}


		if (_fatalityType != this.Const.FatalityType.Decapitated)
		{
			if (!appearance.HideCorpseHead)
			{
				local decal = _tile.spawnDetail(sprite_head.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Color = sprite_head.Color;
				decal.Saturation = sprite_head.Saturation;
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			}

			if (sprite_head_tattoo.HasBrush && this.doesBrushExist(sprite_head_tattoo.getBrush().Name + "_dead"))
			{
				local decal = _tile.spawnDetail(sprite_head_tattoo.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Color = sprite_head.Color;
				decal.Saturation = sprite_head.Saturation;
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			}

			if (!appearance.HideBeard && !appearance.HideCorpseHead && sprite_beard.HasBrush)
			{
				local decal = _tile.spawnDetail(sprite_beard.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Color = sprite_beard.Color;
				decal.Saturation = sprite_beard.Saturation;
				decal.Scale = 0.9;
				decal.setBrightness(0.9);

				if (sprite_beard_top.HasBrush)
				{
					local decal = _tile.spawnDetail(sprite_beard_top.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
					decal.Color = sprite_beard.Color;
					decal.Saturation = sprite_beard.Saturation;
					decal.Scale = 0.9;
					decal.setBrightness(0.9);
				}
			}

			if (!appearance.HideHair && !appearance.HideCorpseHead && sprite_hair.HasBrush)
			{
				local decal = _tile.spawnDetail(sprite_hair.getBrush().Name + "_dead", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Color = sprite_hair.Color;
				decal.Saturation = sprite_hair.Saturation;
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			}

			if (_fatalityType == this.Const.FatalityType.Smashed)
			{
				decal = _tile.spawnDetail("bust_head_smashed_01", this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Scale = 0.9;
			}
			else if (appearance.HelmetCorpse != "")
			{
				local decal = _tile.spawnDetail(this.getItems().getAppearance().HelmetCorpse, this.Const.Tactical.DetailFlag.Corpse, flip, false, this.Const.Combat.HumanCorpseOffset);
				decal.Scale = 0.9;
				decal.setBrightness(0.9);
			}
		}
		else if (_fatalityType == this.Const.FatalityType.Decapitated)
		{
			local layers = [];

			if (!appearance.HideCorpseHead)
			{
				layers.push(sprite_head.getBrush().Name + "_dead");
			}

			if (!appearance.HideCorpseHead && sprite_head_tattoo.HasBrush && this.doesBrushExist(sprite_head_tattoo.getBrush().Name + "_dead"))
			{
				layers.push(sprite_head_tattoo.getBrush().Name + "_dead");
			}

			if (!appearance.HideBeard && sprite_beard.HasBrush)
			{
				layers.push(sprite_beard.getBrush().Name + "_dead");
			}

			if (!appearance.HideHair && sprite_hair.HasBrush)
			{
				layers.push(sprite_hair.getBrush().Name + "_dead");
			}

			if (appearance.HelmetCorpse.len() != 0)
			{
				layers.push(appearance.HelmetCorpse);
			}

			if (!appearance.HideBeard && sprite_beard_top.HasBrush)
			{
				layers.push(sprite_beard_top.getBrush().Name + "_dead");
			}

			local decap = this.Tactical.spawnHeadEffect(this.getTile(), layers, this.createVec(0, 0), -90.0, "bust_head_dead_bloodpool");
			local idx = 0;

			if (!appearance.HideCorpseHead)
			{
				decap[idx].Color = sprite_head.Color;
				decap[idx].Saturation = sprite_head.Saturation;
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
				idx = ++idx;
			}

			if (!appearance.HideCorpseHead && sprite_head_tattoo.HasBrush && this.doesBrushExist(sprite_head_tattoo.getBrush().Name + "_dead"))
			{
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
				idx = ++idx;
			}

			if (!appearance.HideBeard && sprite_beard.HasBrush)
			{
				decap[idx].Color = sprite_beard.Color;
				decap[idx].Saturation = sprite_beard.Saturation;
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
				idx = ++idx;
			}

			if (!appearance.HideHair && sprite_hair.HasBrush)
			{
				decap[idx].Color = sprite_hair.Color;
				decap[idx].Saturation = sprite_hair.Saturation;
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
				idx = ++idx;
			}

			if (appearance.HelmetCorpse.len() != 0)
			{
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
				idx = ++idx;
			}

			if (!appearance.HideBeard && sprite_beard_top.HasBrush)
			{
				decap[idx].Color = sprite_beard.Color;
				decap[idx].Saturation = sprite_beard.Saturation;
				decap[idx].Scale = 0.9;
				decap[idx].setBrightness(0.9);
			}
		}

		this.spawnTerrainDropdownEffect(_tile);
		this.spawnBloodPool(_tile, 1);
		this.spawnFlies(_tile);
		local corpse = clone this.Const.Corpse;
		corpse.Faction = this.getFaction();
		corpse.CorpseName = this.getName();
		corpse.Tile = _tile;
		corpse.IsHeadAttached = _fatalityType != this.Const.FatalityType.Decapitated;
		corpse.IsConsumable = _fatalityType != this.Const.FatalityType.Unconscious;
		corpse.IsResurrectable = false;
		_tile.Properties.set("Corpse", corpse);
		this.Tactical.Entities.addCorpse(_tile);
	}

	this.actor.onDeath(_killer, _skill, _tile, _fatalityType);
}

gt.FantasyBody <- function( _actor, _type, _name )
{
	if (_type == 0)
	{
		local r;
		if (this.Math.rand(1, 100) <= 30)
		{
			r = [];
			for (local j = 1; j <= 2; j++)
			{
				for (local i = 9; i <= 12; i++)
				{
					r.push(i);
				}
			}
			r.push(12);
			r = r[this.Math.rand(0, r.len() - 1)];
		}
		else
		{
			if (this.Math.rand(1, 100) <= 25)
			{
				r = this.Math.rand(100, 108);
			}
			else
			{
				if (this.Math.rand(1, 100) <= 30)
				{
					r = this.Math.rand(6, 8);
				}
				else
				{
					r = this.Math.rand(1, 5);
				}
			}
		}	
		_type = r;
	}
	local actor = _actor;
	local body = actor.getSprite("body");
	local head = actor.getSprite("head");
	local hair = actor.getSprite("hair");
	local beard = actor.getSprite("beard");
	local beard_top = actor.getSprite("beard_top");
	local tattoo_body = actor.getSprite("tattoo_body");
	local tattoo_head = actor.getSprite("tattoo_head");
	local accessory_special = actor.getSprite("accessory_special");
	local permanent_injury_4 = actor.getSprite("permanent_injury_4");
	body.setBrush("");
	head.setBrush("");
	hair.setBrush("");
	beard.setBrush("");
	beard_top.setBrush("");
	tattoo_body.setBrush("");
	tattoo_head.setBrush("");
	accessory_special.setBrush("");
	permanent_injury_4.setBrush("");
	local pp;
	local hair_type;
	local beard_type;
	local body_type;
	local hair_color;
	body.Color = this.createColor("#ffffff");
	head.Color = body.Color;
	hair.Color = body.Color;
	beard.Color = body.Color;
	beard_top.Color = body.Color;
	tattoo_body.Color = body.Color;
	tattoo_head.Color = body.Color;
	accessory_special.Color = body.Color;
	permanent_injury_4.Color = body.Color;
	body.Saturation = 1;
	head.Saturation = 1;
	hair.Saturation = 1;
	beard.Saturation = 1;
	beard_top.Saturation = 1;
	tattoo_head.Saturation = 1;
	tattoo_body.Saturation = 1;
	accessory_special.Saturation = 1;
	permanent_injury_4.Saturation = 1;
	tattoo_body.Scale = 1.0;
	if (actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
	{
		actor.getSkills().removeByID("effects.xxzzvoice_skill");
		actor.getFlags().remove("xxzzvoice");
	}
	if (_type == 1)	// Beastkin
	{
		hair_type = [
			"hair_brown_02",
			"hair_brown_03",
			"hair_brown_04",
			"hair_brown_08",
			"hair_brown_21",
			"hair_beast_01",
			"hair_beast_02",
			"hair_beast_03",
			"hair_beast_04",
			"hair_beast_04",
			"hair_beast_05",
			"hair_beast_05",
			"hair_beast_05"
		];
		hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
		body_type = [
			"7873",
			"7873",
			"7874"
		];
		body_type = body_type[this.Math.rand(0, body_type.len() - 1)];
		body.setBrush("bust_naked_body_" + body_type);
		head.setBrush("bust_head_788" + this.Math.rand(0, 2));
		hair.setBrush(hair_type);
		pp = this.Math.rand(1, 3);
		if (pp == 1)
		{
			tattoo_body.setBrush("tattoo_0" + this.Math.rand(2, 4) + "_bust_naked_body_02");
			tattoo_head.setBrush("tattoo_01_head");
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
		}
		else
		if (pp == 2)
		{
			tattoo_body.setBrush("warpaint_01_bust_naked_body_02");
			tattoo_head.setBrush("warpaint_01_head");
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
		}
		head.varyColor(0.05, 0.05, 0.05);
		body.Color = head.Color;
	}
	else if (_type == 2)	// Elf Male
	{
		head.setBrush(this.Const.Faces.SmartMale[this.Math.rand(0, this.Const.Faces.SmartMale.len() - 1)]);
		body.setBrush(this.Const.Bodies.Skinny[this.Math.rand(0, this.Const.Bodies.Skinny.len() - 1)]);
		pp = this.Math.rand(0, 3);
		if (pp == 1)
		{
			tattoo_body.setBrush("warpaint_01_" + body.getBrush().Name);
			tattoo_body.Visible = true;
			tattoo_head.setBrush("warpaint_01_head");
			tattoo_head.Visible = true;
		}
		else
		if (pp == 2)
		{
			tattoo_body.setBrush("tattoo_02_" + body.getBrush().Name);
			tattoo_body.Visible = true;
			tattoo_head.setBrush("tattoo_02_head");
			tattoo_head.Visible = true;
		}
		hair_type = [
			"04",
			"10",
			"19",
			"21",
			"southern_03"
		];
		hair.setBrush("hair_" + this.Const.HairColors.All[this.Math.rand(0, this.Const.HairColors.All.len() - 1)] + "_" + hair_type[this.Math.rand(0, hair_type.len() - 1)]);
		hair.varyColor(0.1, 0.1, 0.1);
		hair.varyBrightness(0.1);
		head.varyColor(0.05, 0.05, 0.05);
		head.varySaturation(0.1);
		body.Color = head.Color;
		body.Saturation = head.Saturation;
		accessory_special.setBrush("ear_elf");
		accessory_special.Visible = true;
		accessory_special.Color = head.Color;
		accessory_special.Saturation = head.Saturation;
	}
	else if (_type == 3)	// Goblin
	{
		if (!actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
		{
			actor.getSkills().add(this.new("scripts/skills/actives/xxzzvoice_skill"));
			actor.getFlags().set("xxzzvoice", 2);
		}
		body.setBrush("bust_naked_body_7871");
		head.setBrush("xxgoblin_head_" + this.Math.rand(100, 103));
		body.Saturation = 0.9;
		body.varySaturation(0.1);
		body.varyColor(0.025, 0.025, 0.025);
		head.Color = body.Color;
		head.Saturation = body.Saturation;
	}
	else if (_type == 4)	// Lizardman
	{
		if (!actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
		{
			actor.getSkills().add(this.new("scripts/skills/actives/xxzzvoice_skill"));
			actor.getFlags().set("xxzzvoice", 5);
		}
		body.setBrush("bust_naked_body_7890");
		head.setBrush("bust_head_791" + this.Math.rand(0, 4));
		if (this.Math.rand(1, 3) == 1)
		{
			tattoo_body.setBrush("tattoo_0" + this.Math.rand(2, 4) + "_bust_naked_body_02");
			tattoo_head.setBrush("tattoo_01_head");
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
			tattoo_body.Scale = 0.9;
			tattoo_head.Scale = 0.9;
		}
		body.varySaturation(0.1);
		body.varyColor(0.025, 0.025, 0.025);
		head.Color = body.Color;
		head.Saturation = body.Saturation;
	}
	else if (_type == 5)	// Orc
	{
		if (!actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
		{
			actor.getSkills().add(this.new("scripts/skills/actives/xxzzvoice_skill"));
			actor.getFlags().set("xxzzvoice", 3);
		}
		hair_color = [
			"black",
			"grey",
			"brown"
		];
		hair_color = hair_color[this.Math.rand(0, hair_color.len() - 1)];
		hair_type = [
			"09",
			"19",
			"21"
		];
		body.setBrush("bust_naked_body_7872");
		head.setBrush("bust_head_790" + this.Math.rand(0, 2));
		pp = this.Math.rand(1, 2);
		if (pp == 1)
		{
			pp = this.Math.rand(0, hair_type.len() - 1);
			hair_type = hair_type[pp];
			hair.setBrush("hair_" + hair_color + "_" + hair_type);
			if (pp == 1)
			{
				beard.setBrush("beard_" + hair_color + "_08");
				beard.Visible = true;
			}
		}		
		pp = this.Math.rand(1, 3);
		if (pp == 1)
		{
			tattoo_body.setBrush("scar_01_bust_naked_body_southern_02");
			tattoo_head.setBrush("scar_02_head");
			tattoo_head.Saturation = 1.2;
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
		}
		else
		if (pp == 2)
		{
			tattoo_body.setBrush("warpaint_01_bust_naked_body_02");
			tattoo_head.setBrush("warpaint_01_head");
			tattoo_body.Color = this.createColor("#ff0000");
			tattoo_head.Color = this.createColor("#ff0000");
			tattoo_body.Saturation = 1.2;
			tattoo_head.Saturation = 1.2;
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
		}
		body.varySaturation(0.1);
		body.varyColor(0.025, 0.025, 0.025);
		head.Color = body.Color;
		head.Saturation = body.Saturation;
	}
	else if (_type >= 6 && _type <= 8)		// Undead (6 Skeleton, 7 Zombie, 8Vamp)
	{
		if (!actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
		{
			actor.getSkills().add(this.new("scripts/skills/actives/xxzzvoice_skill"));
			actor.getFlags().set("xxzzvoice", 4);
		}
		pp = [];
		pp.extend(this.Const.Faces.AllMale);
		pp.push("bust_head_19");
		pp.push("bust_head_20");
		pp.push("bust_head_necro_01");
		pp.push("bust_head_necro_02");
		head.setBrush(this.Const.Faces.WildMale[this.Math.rand(0, this.Const.Faces.WildMale.len() - 1)]);
		body.setBrush(this.Const.Bodies.Skinny[this.Math.rand(0, this.Const.Bodies.Skinny.len() - 1)]);
		head.Color = this.createColor("#fbffff");
		head.varyColor(0.05, 0.05, 0.05);
		head.varySaturation(0.1);
		body.Color = head.Color;
		body.Saturation = head.Saturation;
		if (_type == 6)	// Skeleton
		{			
			body.setBrush("bust_skeleton_body_0" + this.Math.rand(1, 2));
			body.Saturation = 0.8;
			body.varySaturation(0.2);
			body.varyColor(0.025, 0.025, 0.025);
			head.setBrush("bust_skeleton_head");
			head.Color = body.Color;
			head.Saturation = body.Saturation;
			hair_type = [
				"hair_grey_02",
				"hair_grey_03",
				"hair_grey_06",
				"hair_grey_07",
				"hair_grey_08",
				"hair_grey_09",
				"hair_grey_10",
				"hair_grey_13",
				"hair_grey_14",
				"hair_grey_15",
				"hair_grey_21",
				"hair_black_zombie_02",
				"hair_grey_zombie_03",
				"hair_grey_zombie_04",
				"hair_grey_zombie_05",
				"hair_grey_zombie_06",
				"hair_grey_zombie_07"
			];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			hair.setBrush(hair_type);
			if (this.Math.rand(1, 2) != 2)
			{
				beard_type = [
					"beard_grey_01",
					"beard_grey_07",
					"beard_grey_08",
					"beard_grey_09",
					"beard_grey_12",
					"beard_grey_17"
				];
				beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
				beard_top.setBrush(beard_type);
			}
			if (this.Math.rand(0, 2) == 1)
			{
				beard_type = [
					"bust_skeleton_face_03",
					"bust_skeleton_face_04",
					"bust_skeleton_face_05",
					"zombify_01",
					"zombify_03",
					"zombify_04",
					"zombify_04_injured"
				];
				beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
				tattoo_head.setBrush(beard_type);
			}
		}
		else if (_type == 7)	// Zombie
		{
			permanent_injury_4.setBrush("zombie_rage_eyes");
			permanent_injury_4.Visible = true;
			permanent_injury_4.Color = this.createColor("#333333");
			permanent_injury_4.Saturation = 0.5;
			local tattoo_head_type = [
				"bust_skeleton_face_01",
				"bust_skeleton_face_03",
				"bust_skeleton_face_04",
				"bust_skeleton_face_05",
				"bust_skeleton_face_06",
				"zombify_01",
				"zombify_03",
				"zombify_04",
				"zombify_03_injured",
				"zombify_04_injured",
				"zombify_01",
				"zombify_03"
			];
			tattoo_head.setBrush(tattoo_head_type[this.Math.rand(0, tattoo_head_type.len() - 1)]);
			tattoo_head.Visible = true;
			tattoo_head.Saturation = 0.7;
			head.Saturation = 0.5;
			head.varySaturation(0.1);
			body.Saturation = head.Saturation;
			if (this.Math.rand(0, 1) == 1)
			{
				local r = this.Math.rand(1, 2);
				beard.setBrush("beard_grey_southern_0" + r);
				beard_top.setBrush("beard_grey_southern_0" + r + "_top");
			}
			body.setBrush("bust_naked_body_0" + this.Math.rand(0, 2));
			head.setBrush("bust_head_" + this.Math.rand(10, 20));
			hair.setBrush("hair_grey_zombie_0" + this.Math.rand(1, 7));
		}
		else		// Vampire
		{
			hair_color = this.Const.HairColors.All[this.Math.rand(0, this.Const.HairColors.All.len() - 1)];
			hair_type = [
				"02",
				"03",
				"04",
				"06",
				"07",
				"08",
				"10",
				"13",
				"14",
				"15",
				"16",
				"18",
				"19",
				"southern_03",
				"southern_03",
				"southern_03",
				"southern_03",
				"southern_03",
				"southern_05",
				"southern_05",
				"southern_05",
				"21"
			];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			beard_type = [
				"14",
				"southern_01",
				"southern_02"
			];
			beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
			pp = this.Math.rand(0, 1);
			if (pp == 0)
			{
				pp = this.Math.rand(3, 5);
				head.setBrush("bust_skeleton_head_0" + pp);
				body.setBrush("bust_skeleton_body_0" + pp);
				pp = this.Math.rand(10, 17) * 0.1;
				head.Saturation = pp;
				body.Saturation = pp;
				local hair_type_zombie = [
					"hair_black_zombie_03",
					"hair_black_zombie_05",
					"hair_black_zombie_06",
					"hair_black_zombie_07",
					"hair_grey_zombie_03",
					"hair_grey_zombie_05",
					"hair_grey_zombie_06",
					"hair_grey_zombie_07"
				];
				hair_type_zombie = hair_type_zombie[this.Math.rand(0, hair_type_zombie.len() - 1)];
				hair.setBrush(hair_type_zombie);
			}
			else
			{
				head.setBrush("bust_skeleton_head_05");
				hair.setBrush("hair_" + hair_color + "_" + hair_type);
				pp = this.Math.rand(0, 3);
				if (pp == 0)
				{
					beard.setBrush("");
					beard_top.setBrush("");
				}
				else if (pp == 1)
				{
					beard.setBrush("beard_" + hair_color + "_08");
					beard_top.setBrush("");
				}
				else
				{
					beard.setBrush("beard_" + hair_color + "_" + beard_type);
					beard_top.setBrush(beard.getBrush().Name + "_top");
				}
				body.setBrush("bust_skeleton_body_05");
				pp = this.Math.rand(10, 25) * 0.1;
				head.Saturation = pp;
				body.Saturation = pp;
			}
			pp = this.Math.rand(0, 1);
			if (pp == 0)
			{
				tattoo_body.setBrush("bust_skeleton_detail_03");
				tattoo_head.setBrush("bust_skeleton_head_detail_01");
			}
		}
	}
	else if (_type >= 9 && _type <= 12)		// Female (9 Crimson elf female, 10 Umbra female, 11 Elf female, 12 ETC)
	{
		if (!actor.getSkills().hasSkill("effects.xxzzvoice_skill"))
		{
			actor.getSkills().add(this.new("scripts/skills/actives/xxzzvoice_skill"));
			actor.getFlags().set("xxzzvoice", 1);
		}
		body.setBrush("bust_naked_body_78" + this.Math.rand(69, 70));
		head.setBrush("bust_head_78" + this.Math.rand(63, 71));
		if (_type == 9)	// Crimson elf female
		{
			accessory_special.setBrush("ear_elf");
			body.Color = this.createColor("#e8f6ff");
			head.Color = body.Color;
			accessory_special.Color = body.Color;
			body.Saturation = 0.5;
			head.Saturation = body.Saturation;
			accessory_special.Saturation = body.Saturation;
			hair_color = [
				"grey",
				"blonde",
				"brown",
				"red"
			];
			hair_color = hair_color[this.Math.rand(0, hair_color.len() - 1)];
			hair_type = ["03", "08", "21"];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			hair.setBrush("hair_" + hair_color + "_" + hair_type);
			if (this.Math.rand(1, 100) <= 50)
			{
				tattoo_body.setBrush("tattoo_03_bust_naked_body_00");
				tattoo_head.setBrush("tattoo_0" + this.Math.rand(1, 2) + "_head");
			}
			else
			{
				tattoo_body.setBrush("warpaint_01_bust_naked_body_00");
				tattoo_head.setBrush("warpaint_01_head");
			}
			hair.Color = this.createColor("#ff6a00");
			hair.Saturation = 1.5;
			tattoo_head.Color = this.createColor("#ff0000");
			tattoo_head.Saturation = 3.5;
			tattoo_head.Visible = true;
			tattoo_body.Color = this.createColor("#ff0000");
			tattoo_body.Saturation = 3.5;
			tattoo_body.Visible = true;
			tattoo_body.Scale = 0.8;
		}
		else if (_type == 10)	// Umbra female
		{
			if (this.Math.rand(1, 100) <= 50)
			{
				head.Color = this.createColor("#595350");
				head.Saturation = 0.5;
			}
			else
			{
				head.Color = this.createColor("#784b2f");
				head.Saturation = 0.9;
			}
			body.Color = head.Color;
			body.Saturation = head.Saturation;
			if (this.Math.rand(1, 100) <= 50)
			{
				tattoo_head.setBrush("warpaint_01_head");
				tattoo_body.setBrush("warpaint_01_bust_naked_body_00");
			}
			else
			{
				tattoo_head.setBrush("scar_02_head");
				tattoo_body.setBrush("scar_02_bust_naked_body_00");
			}
			hair_type = [
				"",
				"",
				"hair_black_03",
				"hair_brown_03",
				"hair_grey_03",
				"hair_black_03",
				"hair_brown_03",
				"hair_grey_03",
				"hair_black_southern_05",
				"hair_brown_southern_05",
				"hair_grey_southern_05"
			];
			hair.setBrush(hair_type[this.Math.rand(0, hair_type.len() - 1)]);
			tattoo_head.Visible = true;
			tattoo_body.Visible = true;
			tattoo_body.Scale = 0.8;
		}
		else		// Elf female, ETC
		{
			if (this.Math.rand(1, 100) <= 50)
			{
				head.Color = this.createColor("#ffdeb8");
				body.Color = head.Color;
				head.Saturation = 0.7;
				body.Saturation = head.Saturation;
			}
			if (this.Math.rand(1, 100) <= 37)
			{
				hair.setBrush("hair_black_787" + this.Math.rand(0, 6));
			}
			else
			{
				hair_type = [
					"01",
					"02",
					"03",
					"04",
					"08",
					"10",
					"19",
					"21",
					"southern_03"
				];
				hair.setBrush("hair_" + this.Const.HairColors.All[this.Math.rand(0, 4)] + "_" + hair_type[this.Math.rand(0, hair_type.len() - 1)]);
			}
			if (this.Math.rand(1, 100) <= 45 && _type != 11)
			{
				pp = this.Math.rand(1, 5);
				if (pp == 1)
				{
					tattoo_head.setBrush("bust_head_pox_01");
				}
				else if (pp == 2)
				{
					tattoo_head.setBrush("bust_head_darkeyes_01");
				}
				else if (pp == 3)
				{
					tattoo_body.setBrush("tattoo_03_bust_naked_body_00");
					tattoo_head.setBrush("tattoo_0" + this.Math.rand(1, 2) + "_head");
				}
				else if (pp == 4)
				{
					tattoo_head.setBrush("warpaint_01_head");
					tattoo_body.setBrush("warpaint_01_bust_naked_body_00");
				}
				else
				{
					tattoo_head.setBrush("scar_02_head");
					tattoo_body.setBrush("scar_02_bust_naked_body_00");
				}
				if (pp >= 3)
				{
					tattoo_body.Visible = true;
					tattoo_body.Scale = 0.8;
				}
				tattoo_head.Visible = true;
			}
			if (_type == 11)
			{
				accessory_special.setBrush("ear_elf");
			}
		}						
		body.varyColor(0.05, 0.05, 0.05);
		body.varySaturation(0.1);
		if (actor.hasSprite("accessory_special")) 
		{
			if (accessory_special.HasBrush) 
			{
				accessory_special.Color = body.Color;
				accessory_special.Saturation = body.Saturation;
			}
		}
		head.Color = body.Color;
		head.Saturation = body.Saturation;
	}	// Female End
	else			// Human Male 100~107+-
	{
		local Faces = this.Const.Faces.AllMale;
		local Hairs = this.Const.Hair.AllMale;
		local HairColors = this.Const.HairColors.All;
		local Beards = this.Const.Beards.All;
		local Bodies = this.Const.Bodies.AllMale;
		local BeardChance = 50;
		local Ethnicity = 0;
		if (_type == 100)	// Druid
		{
			Faces = this.Const.Faces.WildMale;
			Hairs = this.Const.Hair.WildMale;
			HairColors = this.Const.HairColors.Young;
			Beards = this.Const.Beards.WildExtended;
			Bodies = this.Const.Bodies.Skinny;
			BeardChance = 100;
		}
		else if (_type == 101)	// dark elf
		{
			pp = [
				"bust_head_southern_01",
				"bust_head_southern_02",
				"bust_head_southern_04",
				"bust_head_southern_05",
				"bust_head_southern_07",
				"bust_head_southern_08"
			];
			Faces = pp;
			Hairs = this.Const.Hair.Military;
			HairColors = this.Const.HairColors.All;
			Beards = null;
			pp = [
				"bust_naked_body_southern_00",
				"bust_naked_body_southern_00",
				"bust_naked_body_southern_01"
			];
			Bodies = pp;
		}
		else if (_type == 102)	// jotun
		{
			Faces = this.Const.Faces.WildMale;
			Hairs = this.Const.Hair.WildMale;
			HairColors = this.Const.HairColors.Old;
			Beards = this.Const.Beards.WildExtended;
			Bodies = this.Const.Bodies.Muscular;
			BeardChance = 100;
		}
		else if (_type == 103) // gray clan
		{
			pp = [];
			pp.extend(this.Const.Faces.Necromancer);
			pp.extend(this.Const.Faces.Necromancer);
			pp.push("bust_head_01");
			pp.push("bust_head_03");
			pp.push("bust_head_04");
			pp.push("bust_head_09");
			pp.push("bust_head_12");
			pp.push("bust_head_13");
			pp.push("bust_head_17");
			pp.push("bust_head_18");
			Faces = pp;
			Hairs = this.Const.Hair.Necromancer;
			HairColors = this.Const.HairColors.Old;
			Beards = this.Const.Beards.Raider;
			Bodies = this.Const.Bodies.Skinny;
			BeardChance = 50;
		}
		else if (_type == 104) // umbra male
		{
			Faces = this.Const.Faces.WildMale;
			Hairs = null;
			HairColors = this.Const.HairColors.Zombie;
			Beards = null;
			Bodies = this.Const.Bodies.Skinny;
		}
		else if (_type == 105) // maskman
		{
			Faces = this.Const.Faces.AllMale;
			Hairs = null;
			HairColors = this.Const.HairColors.All;
			Beards = null;
			Bodies = this.Const.Bodies.Muscular;
		}
		else if (_type == 106) // wulin
		{
			Faces = this.Const.Faces.SmartMale;
			Hairs = null;
			HairColors = this.Const.HairColors.Zombie;
			Beards = null;
			Bodies = this.Const.Bodies.Skinny;
		}
		else if (_type == 107) // dwarf
		{
			Faces = this.Const.Faces.WildMale;
			Hairs = null;
			HairColors = this.Const.HairColors.SouthernYoung;
			Beards = this.Const.Beards.WildExtended;
			Bodies = this.Const.Bodies.Thick;
			BeardChance = 100;
		}

		////////////////// Base Maker Start //////////////
		local hairColor;
		if (HairColors != null)
		{
			hairColor = HairColors[this.Math.rand(0, HairColors.len() - 1)];
		}

		if (Faces != null)
		{
			head.setBrush(Faces[this.Math.rand(0, Faces.len() - 1)]);
			head.Color = this.createColor("#fbffff");
			head.varyColor(0.05, 0.05, 0.05);
			head.varySaturation(0.1);
			body.Color = head.Color;
			body.Saturation = head.Saturation;
		}

		if (Hairs != null && this.Math.rand(0, Hairs.len()) != Hairs.len())
		{
			hair.setBrush("hair_" + hairColor + "_" + Hairs[this.Math.rand(0, Hairs.len() - 1)]);
			if (hairColor != "grey")
			{
				hair.varyColor(0.1, 0.1, 0.1);
			}
			else
			{
				hair.varyBrightness(0.1);
			}
		}

		if (Beards != null)
		{
			beard.setBrush("beard_" + hairColor + "_" + Beards[this.Math.rand(0, Beards.len() - 1)]);
			beard.Color = hair.Color;
			if (this.doesBrushExist(beard.getBrush().Name + "_top"))
			{
				beard_top.setBrush(beard.getBrush().Name + "_top");
				beard_top.Color = hair.Color;
			}
		}

		if (Ethnicity == 1 && hairColor != "grey")
		{
			hair.Saturation = 0.8;
			hair.setBrightness(0.4);
			beard.Color = hair.Color;
			beard.Saturation = hair.Saturation;
			beard_top.Color = hair.Color;
			beard_top.Saturation = hair.Saturation;
		}

		if (Bodies != null)
		{
			local body_type = Bodies[this.Math.rand(0, Bodies.len() - 1)];
			body.setBrush(body_type);
			actor.getSprite("injury_body").setBrush(body_type + "_injured");
		}
		////////////////// Base Maker End //////////////

		if (_type == 100) // druid
		{
			hair_color = ["blonde", "brown", "red"];
			hair_color = hair_color[this.Math.rand(0, hair_color.len() - 1)];
			hair_type = ["03", "08", "18", "21"];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			beard_type = ["12", "13", "14", "15", "17"];
			beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
			tattoo_body.setBrush("tattoo_04_" + body.getBrush().Name);
			tattoo_body.Visible = true;
			tattoo_head.setBrush("warpaint_02_head");
			tattoo_head.Visible = true;
			permanent_injury_4.setBrush("hair_black_zombie_04");
			permanent_injury_4.Visible = true;
			hair.setBrush("hair_" + hair_color + "_" + hair_type);
			beard.setBrush("beard_" + hair_color + "_" + beard_type);
			beard_top.setBrush(beard.getBrush().Name + "_top");
			hair.Color = this.createColor("#61b06d");
			beard.Color = this.createColor("#61b06d");
			beard_top.Color = this.createColor("#61b06d");
		}
		else if (_type == 101) // dark elf
		{
			if (this.Math.rand(0, 1) == 1)
			{
				tattoo_body.setBrush("warpaint_02_" + body.getBrush().Name);
				tattoo_head.setBrush("warpaint_02_head");
				tattoo_body.Visible = true;
				tattoo_head.Visible = true;
				tattoo_body.Saturation = 5;
				tattoo_head.Saturation = 4;
				tattoo_body.Color = this.createColor("#f5ff38");
				tattoo_head.Color = this.createColor("#f5ff38");
			}
			else
			{
				tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
				tattoo_head.setBrush("scar_02_head");
				tattoo_body.Visible = true;
				tattoo_head.Visible = true;
				tattoo_body.Saturation = 3;
				tattoo_head.Saturation = 3;
				tattoo_body.Color = this.createColor("#c8ff00");
				tattoo_head.Color = this.createColor("#c8ff00");
			}
			permanent_injury_4.setBrush("zombie_rage_eyes");
			permanent_injury_4.Visible = true;
			permanent_injury_4.Color = this.createColor("#ffd500");
			permanent_injury_4.Saturation = 0.5;
			hair_type = [
				"10",
				"19",
				"21",
				"southern_03"
			];
			hair.setBrush("hair_grey_" + hair_type[this.Math.rand(0, hair_type.len() - 1)]);
			hair.Color = this.createColor("#f0ffff");
			hair.Saturation = 3.5;
			hair.varySaturation(0.2);
			hair_type = [
				"#d4bdff",
				"#bd99ff",
				"#99a9ff",
				"#7986cb"
			];
			head.Color = this.createColor(hair_type[this.Math.rand(0, hair_type.len() - 1)]);
			head.varySaturation(0.1);
			body.Color = head.Color;
			body.Saturation = head.Saturation;
			accessory_special.setBrush("ear_elf");
			accessory_special.Visible = true;
			accessory_special.Color = head.Color;
			accessory_special.Saturation = head.Saturation;
		}
		else if (_type == 102) // jotun
		{
			hair_type = ["southern_03", "southern_03", "southern_03", "03", "18", "21"];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			beard_type = ["southern_01", "southern_02"];
			beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
			hair.setBrush("hair_grey_" + hair_type);
			pp = this.Math.rand(1, 3);
			if (pp == 1)
			{
				beard.setBrush("beard_grey_" + beard_type);
				beard_top.setBrush(beard.getBrush().Name + "_top");
				beard.Visible = true;
				beard_top.Visible = true;
			}
			tattoo_body.setBrush("tattoo_0" + this.Math.rand(2, 4) + "_" + body.getBrush().Name);
			tattoo_body.Visible = true;
			if (this.Math.rand(0, 1) != 1)
			{
				head.Color = this.createColor("#73a6ff");
				head.setBrightness(1.1);
				body.setBrightness(1.1);
			}
			else
			{
				head.Color = this.createColor("#669eff");
			}
			body.Color = head.Color;
			hair.Color = this.createColor("#faffff");
			beard.Color = hair.Color;
			beard_top.Color = hair.Color;
			head.Saturation = 0.9;
			body.Saturation = head.Saturation;
			hair.Saturation = 2.0;
			beard.Saturation = hair.Saturation;
			beard_top.Saturation = hair.Saturation;
		}
		else if (_type == 103) // gray clan
		{
			body.Saturation = 0.4;
			head.Saturation = body.Saturation;
			if (this.Math.rand(0, 1) == 1)
			{
				if (this.Math.rand(0, 1) == 0)
				{
					tattoo_head.setBrush("bust_head_pox_01");
				}
				else
				{
					tattoo_head.setBrush("bust_head_darkeyes_01");
				}
				tattoo_head.Visible = true;
			}
		}
		else if (_type == 104) // umbra male
		{
			hair_color = this.Const.HairColors.Zombie[this.Math.rand(0, 1)];
			pp = this.Math.rand(1, 2);
			if (pp == 1)
			{
				head.setBrush(this.Const.Faces.SouthernMale[this.Math.rand(0, this.Const.Faces.SouthernMale.len() - 1)]);
				body.setBrush(this.Const.Bodies.SouthernSkinny[this.Math.rand(0, this.Const.Bodies.SouthernSkinny.len() - 1)]);
				head.Color = this.createColor("#999491");
				head.Saturation = 0.4;
			}
			else
			{
				head.Color = this.createColor("#995c31");
				head.Saturation = 0.8;
			}
			body.Color = head.Color;
			body.Saturation = head.Saturation;
			pp = this.Math.rand(1, 3);
			if (pp == 1)
			{
				tattoo_body.setBrush("tattoo_04_" + body.getBrush().Name);
				tattoo_head.setBrush("tattoo_0" + this.Math.rand(4, 5) + "_head");
			}
			else if (pp == 2)
			{
				tattoo_body.setBrush("warpaint_01_" + body.getBrush().Name);
				tattoo_head.setBrush("warpaint_01_head");
			}
			else
			{
				tattoo_body.setBrush("scar_02_" + body.getBrush().Name);
				tattoo_head.setBrush("scar_02_head");
			}
			tattoo_body.Visible = true;
			tattoo_head.Visible = true;
			pp = this.Math.rand(1, 2);
			if (pp == 1)
			{
				hair.setBrush("hair_" + hair_color + "_" + this.Const.Hair.SouthernMaleOnly[4]);
			}
			pp = this.Math.rand(0, 2);
			if (pp == 0)
			{
				beard.setBrush("beard_" + hair_color + "_" + this.Const.Beards.SouthernOnly[this.Math.rand(0, 1)]);
				beard_top.setBrush(beard.getBrush().Name + "_top");
				beard.Visible = true;
				beard_top.Visible = true;
			}
		}
		else if (_type == 105) // maskman
		{
			hair_type = [
				"01",
				"02",
				"04",
				"06",
				"07",
				"10",
				"13",
				"14",
				"15",
				"19",
				"20",
				"21",
				"southern_03"
			];
			if (this.Math.rand(1, 100) <= 50)
			{
				head.setBrush("bust_head_787" + this.Math.rand(4, 7));
			}
			else
			{
				head.setBrush("bust_head_787" + this.Math.rand(4, 5));
			}
			hair.setBrush("hair_" + this.Const.HairColors.All[this.Math.rand(0, this.Const.HairColors.All.len() - 1)] + "_" + hair_type[this.Math.rand(0, hair_type.len() - 1)]);
		}
		else if (_type == 106) // wulin
		{
			hair_type = [
				"hair_black_8010",
				"hair_black_8011",
				"hair_black_8012",
				"hair_black_8013",
				"hair_black_19"
			];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			beard_type = [
				"xxbeard_black_1000",
				"beard_black_05",
				"beard_black_06",
				"beard_black_07",
				"beard_black_08",
				"beard_black_09"
			];
			beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
			pp = this.Math.rand(1, 3);
			if (pp != 1)
			{
				beard.setBrush(beard_type);
			}
			hair.setBrush(hair_type);
			head.Color = this.createColor("#d6b074");
			body.Color = head.Color;
		}
		else if (_type == 107) // dwarf
		{
			hair.setBrush("hair_beast_0" + this.Math.rand(1, 3));
			pp = this.Math.rand(1, 3);
			if (pp == 1)
			{
				tattoo_body.setBrush("tattoo_0" + this.Math.rand(2, 4) + "_bust_naked_body_02");
				tattoo_head.setBrush("tattoo_01_head");
				tattoo_body.Visible = true;
				tattoo_head.Visible = true;
			}
			else if (pp == 2)
			{
				tattoo_body.setBrush("warpaint_01_bust_naked_body_02");
				tattoo_head.setBrush("warpaint_01_head");
				tattoo_body.Visible = true;
				tattoo_head.Visible = true;
			}
			if (this.Math.rand(1, 3) == 2)
			{
				beard.setBrush("beard_brown_08");
				beard_top.setBrush("");
			}
		}
		else		/// Random Male
		{
			hair_type = [
				"scar_02_head",
				"scar_02_head",
				"scar_02_head",
				"scar_02_head",
				"scar_02_head",
				"bust_head_darkeyes_01",
				"bust_head_pox_01",
				"warpaint_01_head",
				"tattoo_01_head",
				"tattoo_04_head"
			];
			hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
			tattoo_head.setBrush(hair_type);
			tattoo_head.Visible = true;
			tattoo_body.setBrush("scar_0" + this.Math.rand(1, 2) + "_" + body.getBrush().Name);
			tattoo_body.Visible = true;
			if (this.Math.rand(0, 2) == 2)
			{
				head.setBrush("bust_head_" + this.Math.rand(10, 20));
			}
		} 		//// End Random Male work
	}		//// End Total Male work
	if (_name == 0)
	{
		if (_type == 1)
		{
			actor.setName(this.Const.Strings.BarbarianNames[this.Math.rand(0, this.Const.Strings.BarbarianNames.len() - 1)]);
		}
		else if (_type == 2)
		{
			actor.setName(this.Const.Strings.AncientDeadNames[this.Math.rand(0, this.Const.Strings.AncientDeadNames.len() - 1)]);
		}
		else if (_type == 3)
		{
			actor.setName(this.Const.Strings.GoblinNames[this.Math.rand(0, this.Const.Strings.GoblinNames.len() - 1)]);
		}
		else if (_type == 5)
		{
			actor.setName(this.Const.Strings.OrcWarlordNames[this.Math.rand(0, this.Const.Strings.OrcWarlordNames.len() - 1)]);
		}
		else if (_type >= 6 && _type <= 8)
		{
			actor.setName(this.Const.Strings.AncientDeadNames[this.Math.rand(0, this.Const.Strings.AncientDeadNames.len() - 1)]);
		}
		else if (_type >= 9 && _type <= 12)
		{
			actor.setName(this.Const.Strings.CharacterNamesFemale[this.Math.rand(0, this.Const.Strings.CharacterNamesFemale.len() - 1)]);
		}
		else
		{
			local mname = [];
			mname.extend(this.Const.Strings.CharacterNames);
			mname.extend(this.Const.Strings.CharacterNames);
			mname.extend(this.Const.Strings.BarbarianNames);
			mname.extend(this.Const.Strings.BarbarianNames);
			mname.extend(this.Const.Strings.AncientDeadNames);
			actor.setName(mname[this.Math.rand(0, mname.len() - 1)]);
		}
	}		//// End Naming work
	_actor.getFlags().set("race_value", _type);			//// save race value for other modders
};

gt.Const.CharacterBackgrounds.push("xxheroroyal_background");
gt.Const.CharacterBackgrounds.push("xxherohighelf_background");
gt.Const.CharacterBackgrounds.push("xxherocrimson_background");
gt.Const.CharacterBackgrounds.push("xxheroroc_background");
gt.Const.CharacterBackgrounds.push("xxhero_background");
gt.Const.CharacterBackgrounds.push("xxi_female_background");

gt.FantasyChampList <- [
"background.xxheroroyal",
"background.xxherosp"
];

gt.TakedownNum <- function ( _actor )
{
	local ssk = _actor.getSkills();
	local num = 0;
	local takedown = [
		"actives.sb_chokentoss_skill",
		"actives.sb_flingback_skill",
		"actives.sb_judo_skill",
		"actives.sb_linebreaker_skill",
		"actives.sb_sweep_skill",
		"actives.sb_tieup_skill"
	];
	foreach (ssid in takedown)
	{
		if (ssk.hasSkill(ssid))
		{
			num++;
		}
	}
	return num;
};

gt.CureT <- function ( _actor )
{
	while (_actor.getSkills().hasSkill("effects.bleeding"))
	{
		_actor.getSkills().removeByID("effects.bleeding");
	}
	while (_actor.getSkills().hasSkill("effects.spider_poison"))
	{
		_actor.getSkills().removeByID("effects.spider_poison");
	}
	while (_actor.getSkills().hasSkill("effects.goblin_poison"))
	{
		_actor.getSkills().removeByID("effects.goblin_poison");
	}
	while (_actor.getSkills().hasSkill("effects.acid"))
	{
		_actor.getSkills().removeByID("effects.acid");
	}
	_actor.getSkills().removeByType(this.Const.SkillType.DamageOverTime);
	_actor.getSkills().removeByID("effects.stunned");
	_actor.getSkills().removeByID("effects.dazed");
	_actor.getSkills().removeByID("effects.staggered");
	_actor.getSkills().removeByID("effects.chilled");
	_actor.getSkills().removeByID("effects.charmed");
	_actor.getSkills().removeByID("effects.disarmed");
	_actor.getSkills().removeByID("effects.distracted");
	_actor.getSkills().removeByID("effects.hex_slave");
	_actor.getSkills().removeByID("effects.horrified");
	_actor.getSkills().removeByID("effects.insect_swarm");
	_actor.getSkills().removeByID("effects.overwhelmed");
	_actor.getSkills().removeByID("effects.withered");
	_actor.getSkills().removeByID("effects.ai_weak_effect");
	_actor.getSkills().removeByID("effects.ai_soaked_effect");
	_actor.getSkills().removeByID("effects.sb_rain_effect");
};

gt.FantasySkillList <- [
		"sb_acciattack_skill",
		"sb_acidbomb_skill",
		"sb_backstab_skill",
		"sb_beartrap_skill",
		"sb_bkcharge_skill",
		"sb_blackbomb_skill",
		"sb_blessing_skill",
		"sb_bloodletting_skill",
		"sb_bloodlust_skill",
		"sb_bribe_skill",
		"sb_cannon_skill",
		"sb_chokentoss_skill",
		"sb_command_skill",
		"sb_concent_skill",
		"sb_cqcthrowing_skill",
		"sb_cure_skill",
		"sb_demon_skill",
		"sb_devablow_skill",
		"sb_drainblood_skill",
		"sb_earthquake_skill",
		"sb_electric_skill",
		"sb_feast_skill",
		"sb_fireball_skill",
		"sb_firebomb_skill",
		"sb_flamewave_skill",
		"sb_flingback_skill",
		"sb_fonature_skill",
		"sb_frenzy_skill",
		"sb_frostblast_skill",
		"sb_gale_skill",
		"sb_great_skill",
		"sb_headbutt_skill",
		"sb_heal_skill",
		"sb_hide_skill",
		"sb_holyspear_skill",
		"sb_judo_skill",
		"sb_kick_skill",
		"sb_linebreaker_skill",
		"sb_lute_skill",
		"sb_manaforce_skill",
		"sb_march_skill",
		"sb_mark_skill",
		"sb_miracle_skill",
		"sb_moneysteal_skill",
		"sb_multishot_skill",
		"sb_penshot_skill",
		"sb_pincer_skill",
		"sb_pull_skill",
		"sb_pull2_skill",
		"sb_puri_skill",
		"sb_rain_skill",
		"sb_revel_skill",
		"sb_rock_skill",
		"sb_sand_skill",
		"sb_scream_skill",
		"sb_sguard_skill",
		"sb_shadowwalk_skill",
		"sb_shieldbash_skill",
		"sb_shockwave_skill",
		"sb_slander_skill",
		"sb_snake_skill",
		"sb_snow_skill",
		"sb_stormfury_skill",
		"sb_strike_skill",
		"sb_sumfiend_skill",
		"sb_sumskel_skill",
		"sb_sumwolf_skill",
		"sb_swap_skill",
		"sb_sweep_skill",
		"sb_taichi_skill",
		"sb_tieup_skill",
		"sb_unlrage_skill",
		"sb_warcrime_skill",
		"sb_warcry_skill",
		"sb_waterbomb_skill",
		"sb_whirlwind_skill",
		"sb_wolfride_skill",
		"sb_zeroshot_skill",
		"sbp_agile_skill",
		"sbp_allrounder_skill",
		"sbp_banner_skill",
		"sbp_battletrance_skill",
		"sbp_beater_skill",
		"sbp_manamt_skill",
		"sbp_challenger_skill",
		"sbp_counter_skill",
		"sbp_desolator_skill",
		"sbp_drunk_skill",
		"sbp_goblin_skill",
		"sbp_hardenskin_skill",
		"sbp_headcollector_skill",
		"sbp_hunting_skill",
		"sbp_kensei_skill",
		"sbp_laststand_skill",
		"sbp_lifestealer_skill",
		"sbp_maso_skill",
		"sbp_oddball_skill",
		"sbp_orc_skill",
		"sbp_outsider_skill",
		"sbp_overwarmup_skill",
		"sbp_prudence_skill",
		"sbp_rapid_skill",
		"sbp_selfcare_skill",
		"sbp_sharpshooter_skill",
		"sbp_skullsurgery_skill",
		"sbp_spear_skill",
		"sbp_veteran_skill",
		"sbq1_propaganda_skill",
		"sbq2p_honest_skill",
		"sbq3p_shieldf_skill",
		"sbq4_dragonkick_skill",
		"sbq5_wrath_skill",
		"sbq6_bigfire_skill",
		"sbq7_bug_skill",
		"sbq8_uproot_skill",
		"sbq9_domi_skill",
		"sbq10p_bluff_skill",
		"sbq11_poking_skill",
		"sbq12_swipe_skill",
		"sbq13p_rhythm_skill",
		"sbq14p_dgambler_skill",
		"sbq15p_frontliner_skill",
		"sbq16p_bsage_skill",
		"sbq17p_marksmanship_skill",
		"sbq18_mend_skill",
		"sbq19_sumvenomorph_skill",
		"sbq20p_darkaura_skill",
		"sbq21p_fortress_skill",
		"sbq22_kiting_skill",
		"sbq23_rebuild_skill",
		"sbq24_spikeshower_skill",
		"sbq25_battlescar_skill",
		"sbq26p_rodelero_skill",
		"sbq27_psteed_skill",
		"sbq28p_vitality_skill",
		"sbq29p_marathoner_skill"
];

gt.FantasySpellbookact <- function ( _actor ) {
	local chk = _actor.getSkills();
	local sk_type = this.FantasySkillList;
	for( local i = 0; i < sk_type.len(); i = ++i )
	{
		local skname = "actives." + sk_type[i]
		if (chk.hasSkill(skname))
		{
			chk.removeByID(skname);
		}
	}
	while (chk.hasSkill("actives.sbp_allrounder_skill"))
	{
		chk.removeByID("actives.sbp_allrounder_skill");
	}
	this.Sound.play("sounds/inventory/armor_upgrade_use_01.wav", this.Const.Sound.Volume.Inventory);
};

gt.endS <- function() {
	::Time.scheduleEvent(::TimeUnit.Real, 1, function ( _tag )
	{
		if (::World.State != null)
		{
		::World.State.setPause(true);
		::World.State.showCharacterScreen();
		}
	}, null);
};

local function addEntityType(_id, _name, _namePlural, _icon)
{
	if (!("EntityTypeMax" in ::Const))
	{
		local max = 0;
		foreach(key, value in ::Const.EntityType)
		{
			if (typeof value == "integer" && value > max) max = value;
		}
		::Const.EntityTypeMax <- max;
	}
	::Const.EntityType[_id] <- ++::Const.EntityTypeMax;
	::Const.Strings.EntityName.push(_name);
	::Const.Strings.EntityNamePlural.push(_namePlural);
	::Const.EntityIcon.push(_icon);
}

local function addFootprintsType(_id, _name)
{
    ::Const.World.FootprintsType[_id] <- ::Const.World.FootprintsType.COUNT;
    ::Const.World.FootprintsType.COUNT = ::Const.World.FootprintsType.COUNT + 1;
    ::Const.Strings.FootprintsType.push(_name);
}

addFootprintsType("XXMobWhiteWolf", "снежными лютоволками");
addFootprintsType("XXMobBloodsucker", "кровососами");
addFootprintsType("XXMobBoar", "шиповепрями");
addFootprintsType("XXMobTiger", "тиграми");
addFootprintsType("XXMobBear", "медведями");
addFootprintsType("XXMobToad", "гигантскими жабами");
addFootprintsType("XXMobLion", "львами");
addFootprintsType("XXMobAnkheg", "анхегами");

addEntityType("XXMobBoar", "Шиповепрь", "Шиповепрей", "xxmob_boar_orientation");
addEntityType("XXMobAnkheg", "Анхег", "Анхегов", "xxmob_ankheg_orientation");
addEntityType("XXMobLion", "Лев", "Львов", "xxmob_lion_orientation");
addEntityType("XXMobTiger", "Тигр", "Тигров", "xxmob_tiger_orientation");
addEntityType("XXMobBear", "Медведь-Убийца", "Медведей-Убийц", "xxmob_bear_orientation");
addEntityType("XXMobBloodsucker", "Кровосос", "Кровососов", "xxmob_bloodsucker_orientation");
addEntityType("XXMobToad", "Гигантская Жаба", "Гигантских Жаб", "xxmob_toad_orientation");
addEntityType("XXMobWhiteWolf", "Снежный Лютоволк", "Снежных Лютоволков", "xxmob_white_wolf_orientation");
