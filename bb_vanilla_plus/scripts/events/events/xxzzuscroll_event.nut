this.xxzzuscroll_event <- this.inherit("scripts/events/event", {
	m = {
		Bought = 0,
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.xxzzuscroll_event";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_137.png[/img]Выберите снаряжение для усиления",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Оружие",
					function getResult( _event )
					{
						_event.m.Bought = 1;
						_event.EnhanceGo();
						return 0;
					}
				},
				{
					Text = "Доспех",
					function getResult( _event )
					{
						_event.m.Bought = 2;
						_event.EnhanceGo();
						return 0;
					}
				},
				{
					Text = "Шлем",
					function getResult( _event )
					{
						_event.m.Bought = 3;
						_event.EnhanceGo();
						return 0;
					}
				},
				{
					Text = "Отмена",
					function getResult( _event )
					{
						_event.m.Bought = 0;
						_event.EnhanceGo();
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
			}
		});
	}

	function EnhanceGo()
	{
		local mitem;
		local mtype;
		local actor = this.m.HedgeKnight1;
		actor.getSkills().removeByID("effects.xxzzcheck_skill");
		if (this.m.Bought == 1)
		{
			mitem = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);
		}
		else if (this.m.Bought == 2)
		{
			mitem = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Body);
		}
		else if (this.m.Bought == 3)
		{
			mitem = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Head);
		}
		if (mitem != null && mitem.isItemType(this.Const.Items.ItemType.Named))
		{

			if (this.Math.rand(1, 100) <= 70)
			{
				this.Sound.play("sounds/bottle_01.wav", 1.1);
				if (this.m.Bought == 2 || this.m.Bought == 3)
				{
					local r = this.Math.rand(1, 10) * 0.01;
					mitem.m.ConditionMax = this.Math.max(this.Math.floor(mitem.m.ConditionMax * r), 1) + mitem.m.ConditionMax;
					mitem.m.Condition = mitem.m.ConditionMax;
				}
				else if (mitem.isItemType(this.Const.Items.ItemType.Weapon) && this.m.Bought == 1)
				{
					local r = this.Math.rand(5, 10) * 0.01;
					mitem.m.RegularDamage = this.Math.max(this.Math.floor(mitem.m.RegularDamage * r), 1) + mitem.m.RegularDamage;
					mitem.m.RegularDamageMax = this.Math.max(this.Math.floor(mitem.m.RegularDamageMax * r), 1) +  mitem.m.RegularDamageMax;
				}
			}
			else
			{
				if (this.Math.rand(1, 100) <= 7)
				{
					this.Sound.play("sounds/combat/acid_flask_impact_04.wav", 1.1);
					this.Sound.play("sounds/humans/0/human_death_03.wav", 0.8);
					actor.getItems().unequip(mitem);
				}
				else
				{
					this.Sound.play("sounds/combat/reap_hit_01.wav", 0.5);
				}
			}
		}
		else
		{
			::Sound.play("sounds/combat/lute_break_01.wav", 1.0);
			this.World.Assets.getStash().add(this.new("scripts/items/misc/xxuscroll"));
		}
		this.endS();
	}

	function onDetermineStartScreen()
	{
		return "A";
	}

	function onUpdateScore()
	{
		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		foreach (bro in brothers)
		{
			if (bro.getSkills().hasSkill("effects.xxzzcheck_skill"))
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() == 0)
		{
			candidates = brothers;
		}
		local rr = this.Math.rand(0, candidates.len() - 1);
		this.m.HedgeKnight1 = candidates[rr];
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
		this.m.HedgeKnight1 = null;
	}
});

