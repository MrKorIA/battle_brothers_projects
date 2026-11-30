this.xxmarketplace_building <- this.inherit("scripts/entity/world/settlements/buildings/building", {
	m = {
		Stash = null
	},
	function getStash()
	{
		return this.m.Stash;
	}

	function create()
	{
		this.building.create();
		this.m.ID = "building.xxmarketplace_building";
		this.m.Name = "Рынок воров";
		this.m.Description = "Здесь вы можете покупать и продавать предметы или ремонтировать оборудование.";
		this.m.UIImage = "ui/settlements/building_06";
		this.m.UIImageNight = "ui/settlements/building_06";
		this.m.Tooltip = "world-town-screen.main-dialog-module.GrandBazaar";
		this.m.TooltipIcon = "ui/icons/special.png";
		this.m.IsRepairOffered = true;
		this.m.Stash = this.new("scripts/items/stash_container");
		this.m.Stash.setID("shop");
		this.m.Stash.setResizable(true);
		this.m.Sounds = [
			{
				File = "ambience/buildings/market_people_00.wav",
				Volume = 0.4,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_01.wav",
				Volume = 0.6,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_02.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_03.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_04.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_05.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_07.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_08.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_09.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_10.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_11.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_12.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_13.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_people_14.wav",
				Volume = 0.8,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_pig_00.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_pig_01.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_pig_02.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_pig_03.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_pig_04.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_00.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_01.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_02.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_03.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_04.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_chicken_05.wav",
				Volume = 0.9,
				Pitch = 1.0
			},
			{
				File = "ambience/buildings/market_bottles_00.wav",
				Volume = 1.0,
				Pitch = 1.0
			}
		];
		this.m.SoundsAtNight = this.m.Sounds;
		this.m.IsClosedAtNight = false;
	}


	function onClicked( _townScreen )
	{
		_townScreen.getShopDialogModule().setShop(this);
		_townScreen.showShopDialog();
		this.pushUIMenuStack();
	}

	function onSettlementEntered()
	{
		foreach( item in this.m.Stash.getItems() )
		{
			if (item != null)
			{
				item.setSold(false);
			}
		}
	}

	function onUpdateShopList()
	{
		local list = [
			{
				S = "weapons/xxcestus"
			},
			{
				S = "weapons/xxcestusb"
			},
			{
				S = "weapons/xxshuriken"
			},
			{
				S = "weapons/xxtorch"
			},
			{
				S = "weapons/xxarcanespear"
			},
			{
				S = "weapons/xxbamboospear"
			},
			{
				S = "weapons/xxdragonsw"
			},
			{
				S = "weapons/xxheavylance"
			},
			{
				S = "weapons/xxkatar"
			},
			{
				S = "weapons/xxkusarigama"
			},
			{
				S = "weapons/xxlefts"
			},
			{
				S = "weapons/xxmagicstaff"
			},
			{
				S = "weapons/xxmeteor"
			},
			{
				S = "weapons/xxmstaff"
			},
			{
				S = "weapons/xxnodachi"
			},
			{
				S = "weapons/xxrifle"
			},
			{
				S = "weapons/xxringblade"
			},
			{
				S = "weapons/xxruneblade"
			},
			{
				S = "shields/xxhorse_shield"
			},
			{
				S = "shields/xxheavyhorse_shield"
			},
			{
				S = "shields/xxmantlet_shield"
			},
			{
				S = "special/bodily_reward_item"
			}
		];
		list.extend([
			{
				S = "accessory/xxdefring"
			},
			{
				S = "accessory/xxbloodring"
			},
			{
				S = "accessory/falcon_item"
			},
			{
				S = "ammo/quiver_of_arrows"
			},
			{
				S = "ammo/quiver_of_bolts"
			},
			{
				S = "ammo/powder_bag"
			},
			{
				S = "accessory/bandage_item"
			},
			{
				S = "accessory/antidote_item"
			},
			{
				S = "tools/throwing_net"
			},
			{
				S = "supplies/ground_grains_item"
			},
			{
				S = "supplies/medicine_item"
			},
			{
				S = "supplies/ammo_item"
			},
			{
				S = "supplies/armor_parts_item"
			}
		]);
		this.m.Settlement.onUpdateShopList(this.m.ID, list);
		this.XfillStash(list, this.m.Stash);
	}

	function fillStash( _list, _stash, _priceMult, _allowDamagedEquipment )
	{
		return;
	}

	function XfillStash( _list, _stash)
	{
		_stash.clear();
		foreach( i in _list )
		{
			for (local num = 0; num < 5; ++num)
			{
				local item = this.new("scripts/items/" + i.S);
				_stash.add(item);
			}
		}
		_stash.sort();
	}

	function onSerialize( _out )
	{
		this.building.onSerialize(_out);
		this.m.Stash.onSerialize(_out);
	}

	function onDeserialize( _in )
	{
		this.building.onDeserialize(_in);
		this.m.Stash.onDeserialize(_in);
	}

});

