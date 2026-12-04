this.fantasy_monster_encounter_6_event <- this.inherit("scripts/events/event", {
	m = {
		Champion = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_6_event";
		this.m.Title = "По пути...";
		this.m.Cooldown = 999999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_115.png[/img]{В глуши ваш отряд находит небольшую хижину. Внутри пыль, паутина и высушенные растения, а на лавке лежит человеческий скелет. Рядом — флакон с неизвестным снадобьем и записка.%SPEECH_ON%Я посвятил жизнь поискам способа превзойти слабую человеческую плоть. После бесчисленных опытов над растениями и животными я наконец создал нужную настойку. Увы, для человека она слишком ядовита. Если выдержать её несколько веков, яд ослабнет. Надеюсь, однажды кто-нибудь исполнит мою мечту и увидит, на что способно это зелье.%SPEECH_OFF%Вы ещё раздумываете над этим бредом, а %chosen% уже снимает с флакона крышку.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Позволить %chosen% выпить зелье.",
					function getResult( _event )
					{
						return "B";
					}
				},
				{
					Text = "Прекрати, %chosen%!",
					function getResult( _event )
					{
						return "C";
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Champion.getImagePath());
			}
		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_115.png[/img]{%SPEECH_ON%Ааа! Тело горит! Помогите!%SPEECH_OFF%%chosen% корчится и стонет, пока не теряет сознание. Вы уже решаете, что он мёртв, но он ещё дышит. Позже %chosen% приходит в себя и говорит, что чувствует перемены во всём теле. Оно действительно изменилось до неузнаваемости. Лучше ему пока не смотреть в зеркало.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ещё повезло, что остался жив.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local actor = _event.m.Champion;
				local body = actor.getSprite("body");
				local head = actor.getSprite("head");
				local tattoo_head = actor.getSprite("tattoo_head");
				if (this.Math.rand(1, 2) == 2)
				{
					body.Saturation = 0.5;
					body.varySaturation(0.2);
					body.Color = this.createColor("#c1ddaa");
					body.varyColor(0.05, 0.05, 0.05);
					head.Saturation = body.Saturation;
					head.Color = body.Color;
				}
				local r = this.Math.rand(1, 4);
				if (r == 1)
				{
					r = 7;
					_event.m.Champion.getBaseProperties().MeleeSkill += r;
					_event.m.Champion.getBaseProperties().RangedSkill += r;
					_event.m.Champion.getBaseProperties().MeleeDefense += r;
					_event.m.Champion.getBaseProperties().RangedDefense += r;
					_event.m.Champion.getBaseProperties().Hitpoints += r;
					_event.m.Champion.getBaseProperties().Stamina += r;
					_event.m.Champion.getBaseProperties().Initiative += r;
					_event.m.Champion.getBaseProperties().Bravery += r;
				}
				else if (r == 2)
				{
					r = 5;
					_event.m.Champion.getBaseProperties().MeleeSkill = r;
					_event.m.Champion.getBaseProperties().RangedSkill = r;
					_event.m.Champion.getBaseProperties().MeleeDefense = r;
					_event.m.Champion.getBaseProperties().RangedDefense = r;
					_event.m.Champion.getBaseProperties().Hitpoints = r;
					_event.m.Champion.getBaseProperties().Stamina = r;
					_event.m.Champion.getBaseProperties().Initiative = r;
					_event.m.Champion.getBaseProperties().Bravery = r;
				}
				else
				{
					_event.m.Champion.getBaseProperties().Hitpoints += 10;
					_event.m.Champion.getBaseProperties().Stamina += 10;
				}
				_event.m.Champion.getSkills().update();
				this.List.push({
					id = 16,
					icon = "ui/icons/special.png",
					text = "Изменения произошли в теле" + _event.m.Champion.getName() + "а!"
				});
				this.Characters.push(_event.m.Champion.getImagePath());
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_115.png[/img]{Вы выбиваете флакон из рук %chosen%. Снадобье разливается по полу, шипит и выжигает в досках глубокую выемку. Над остатками зелья поднимается едкий пар.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ты только что чуть не умер, идиот!",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				this.Characters.push(_event.m.Champion.getImagePath());
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 100)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		foreach( bro in brothers )
		{
			if (!bro.getSkills().hasSkill("trait.player"))
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() > 0)
		{
			this.m.Champion = candidates[this.Math.rand(0, candidates.len() - 1)];
		}
		else
		{
			return;
		}
		this.m.Score = 5;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"chosen",
			this.m.Champion != null ? this.m.Champion.getName() : ""
		]);
	}

	function onClear()
	{
		this.m.Champion = null;
	}

});

