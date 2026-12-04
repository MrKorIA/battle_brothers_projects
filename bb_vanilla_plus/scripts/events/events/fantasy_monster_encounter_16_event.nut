this.fantasy_monster_encounter_16_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_16_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_158.png[/img]{На дороге вам встречается группа {беженцев | наёмников | ополченцев | торговцев | крестьян | солдат | путников}. Обе стороны поначалу хватаются за оружие, но вскоре понимают, что вражды между ними нет.%SPEECH_ON%{Эй, наёмники. Как нынче платят за вашу работу? Потолкуем о том о сём? | Приветствуем вас. Мы идём с {востока | запада | севера | юга}. Там свирепствуют {варвары | орки | гоблины | бандиты}, вот мы и бежим от их набегов. А что слышно у вас? Есть добрые вести?}%SPEECH_OFF%Вы обмениваетесь новостями. Незнакомцы благодарят вас за полезные сведения и делятся припасами.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Прощайте",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local food = [
					"scripts/items/supplies/beer_item",
					"scripts/items/supplies/bread_item",
					"scripts/items/supplies/black_marsh_stew_item",
					"scripts/items/supplies/cured_rations_item",
					"scripts/items/supplies/cured_venison_item",
					"scripts/items/supplies/dates_item",
					"scripts/items/supplies/dried_fish_item",
					"scripts/items/supplies/dried_fruits_item",
					"scripts/items/supplies/dried_lamb_item",
					"scripts/items/supplies/fermented_unhold_heart_item",
					"scripts/items/supplies/goat_cheese_item",
					"scripts/items/supplies/ground_grains_item",
					"scripts/items/supplies/mead_item",
					"scripts/items/supplies/pickled_mushrooms_item",
					"scripts/items/supplies/preserved_mead_item",
					"scripts/items/supplies/rice_item",
					"scripts/items/supplies/roots_and_berries_item",
					"scripts/items/supplies/smoked_ham_item",
					"scripts/items/supplies/strange_meat_item",
					"scripts/items/supplies/wine_item",
					"scripts/items/supplies/ground_grains_item",
					"scripts/items/supplies/ground_grains_item",
					"scripts/items/supplies/ground_grains_item",
					"scripts/items/supplies/strange_meat_item",
					"scripts/items/supplies/strange_meat_item"
				];
				food = this.new(food[this.Math.rand(0, food.len() - 1)]);
				this.World.Assets.getStash().add(food);
				this.List.push({
					id = 10,
					icon = "ui/items/" + food.getIcon(),
					text = "Вы получаете " + food.getName()
				});
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 10)
		{
			return;
		}

		this.m.Score = 3;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
	}

	function onClear()
	{
	}

});

