this.xxsbook_z <- this.inherit("scripts/items/item", {
	m = {
		CodeName = ""
	},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.xxsbook_z";
		this.m.Name = "Свиток навыка";
		this.m.Description = "Изучить";
		this.m.Icon = "xx_item_11_70x70.png";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsAllowedInBag = false;
		this.m.IsUsable = true;
		this.m.Value = 1;
		this.m.ConditionMax = 1.0;
		this.m.CodeName = "sb_acciattack_skill";
	}

	function getTooltip()
	{
		local result = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			}
		];
		result.push({
			id = 66,
			type = "text",
			text = this.getValueString()
		});
		result.push({
			id = 3,
			type = "image",
			image = this.getIcon()
		});
		if (this.m.ConditionMax == 1.0)
		{
			result.push({
				id = 65,
				type = "text",
				text = "Содержит особый навык. Щёлкните правой кнопкой мыши, чтобы изучить его. Можно выучить не более 2 особых навыков; при превышении предела изученные навыки сбрасываются. Использование увеличивает ежедневное жалованье на 10 крон либо требует дополнительно 1000. (Недоступно особым наёмникам.)"
			});
		}
		else
		{
			result.push({
				id = 65,
				type = "text",
				text = "Содержит особый навык. Щёлкните правой кнопкой мыши, чтобы изучить его. Можно выучить не более 2 особых навыков; при превышении предела изученные навыки сбрасываются. (Недоступно особым наёмникам.)"
			});
		}
		return result;
	}

	function playInventorySound( _eventType )
	{
		this.Sound.play("sounds/combat/armor_leather_impact_03.wav", this.Const.Sound.Volume.Inventory);
	}

	function onUse( _actor, _item = null )
	{
		local chk = _actor.getSkills();
		foreach ( s in this.FantasyChampList )
		{
			if (chk.hasSkill(s))
			{
				::Sound.play("sounds/combat/lute_break_01.wav", 1.0);
				return false;
			}
		}

		local ax = _actor.getFlags().getAsInt("xxSkillBookTraining");
		if (ax < 9999989)
		{
		}
		else
		{
			return false;
		}

		if (this.m.ConditionMax == 1.0)
		{
			if (_actor.getCurrentProperties().DailyWage <= 0)
			{
				this.World.Assets.addMoney(-1000);
			}
			else
			{
				_actor.getBaseProperties().DailyWage += 10;
			}
		}

		chk.add(this.new("scripts/skills/actives/xxzzcheck_skill"));
		_actor.getFlags().set("xxsbook", this.m.CodeName);
	        ::World.State.getMenuStack().popAll(true);
		::World.Events.fire("event.xxzzskillbookz_event");
		return true;
	}

	function onSerialize( _out )
	{
		_out.writeString(this.m.Name);
		_out.writeString(this.m.Description);
		_out.writeString(this.m.CodeName);
		_out.writeF32(this.m.ConditionMax);
	}

	function onDeserialize( _in )
	{
		this.m.Name = _in.readString();
		this.m.Description = _in.readString();
		this.m.CodeName = _in.readString();
		this.m.ConditionMax = _in.readF32();
	}

});

