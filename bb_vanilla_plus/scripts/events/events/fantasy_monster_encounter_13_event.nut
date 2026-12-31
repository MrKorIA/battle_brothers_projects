this.fantasy_monster_encounter_13_event <- this.inherit("scripts/events/event", {
	m = {
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.fantasy_monster_encounter_13_event";
		this.m.Title = "На привале...";
		this.m.Cooldown = 30.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_39.png[/img]{Отряд \'%companyname%\' останавливается на привал. Пока одни разжигают костёр и ставят палатки, другие готовят еду или отдыхают каждый по-своему. У вас тоже выдалась свободная минута.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Посмотреть, чем заняты братья.",
					function getResult( _event )
					{
						switch(this.Math.rand(1, 4))
						{
							case 1:	return "B";
							case 2:	return "C";
							default:	return "B";
						}
					}
				},
				{
					Text = "Отдохни в одиночестве.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
			}
		});
		this.m.Screens.push({
			ID = "B",
			Text = "[img]gfx/ui/events/event_26.png[/img]{%SPEECH_ON%{И я ей говорю: \'В моих штанах спрятан сияющий священный меч. Он светится так ярко, что любая женщина сдастся без боя. Даже дракониха задрожит перед ним\'. Одна красотка попросила показать чудо-клинок, так что я снял комнату и велел ей принести выпивку. | Клянусь, я видел это собственными глазами. Двое сплелись в объятиях и так визжали от похоти, что не поймёшь, кто из них женщина. Может, там и вовсе были двое мужчин. Стонали громче, чем я трещу по швам после недельного запора. | Если у твари голова курицы, а тело льва — это грифон? Или кокатрис? Интересно, какова она на вкус. Ради такого мяса и жизнью рискнуть не жалко, а? | Северные варвары совсем пить не умеют. Один хлебнул стакан эля \'Василиск\', выблевал всё нутро и умолял спасти его. Блядь. А южные мудаки не смыслят ни в выпивке, ни в женщинах, так что о них и говорить нечего. | Да, он был редкостным мудаком. Однажды попытался переспать с мёртвой нежитью. Этот ублюдок готов трахнуть любую дырку. Наверное, и заразу свою подхватил, когда лез в задницу дохлого унхолда. | Волшебникам доверять нельзя. Ты хоть раз видел чародея с женщиной? Говорят, им нельзя спать с бабами, иначе магия иссякнет. А я думаю, они каждую ночь крадут кобыл, утоляют с ними свою грязную похоть и высасывают из них жизненную силу. Прямо как некроманты. Видел ли я это сам? А ты видел Бога, раз веришь в него и молишься? | В прошлый раз я напился до чёртиков и переспал со старой ведьмой. Проснулся — будто на кладбище рядом со скелетом лежу. Худшее утро в моей жизни. Хоть в лошадь или дыню член не засунул, и на том спасибо. Иначе пришлось бы повеситься. Что? Она вообще не была женщиной? Блядь. Теперь точно придётся. | Ты ничего не понимаешь. Трахнешь раз мужика в задницу — и женщины тебе больше не понравятся. Что? Думаешь, я стану трахать своих братьев? Да пошёл ты, у меня тоже есть глаза. И не мечтай, что я засуну член в твою грязную задницу. | Мой первый раз? Я дрочил, глядя на {лошадь | корову | козу | собаку | кошку}, и представлял её {задницу | вагину}. Потом в комнату ворвался {отец | брат | дядя | дед}. С тех пор моя жизнь пошла к чёрту, и вот теперь я убиваю людей за деньги, блядь. | Пьянство, бабы и дети — не для меня. Живым я чувствую себя только в бою. Нет большего наслаждения, чем видеть, как враг умирает на твоём клинке, зная, что следующим можешь быть ты. Потому я и не могу бросить это ремесло. | Что для меня отставка, {Одинокий | Воинственный | Безжалостный | Непобедимый | Холодный} {Искатель приключений | Игрок | Холостяк | Охотник | Волк | Убийца}? {Жениться на простой бабе, настрогать детей и подохнуть в постели, как любой смертный. | Встретить достойного врага и пасть после ожесточённой битвы. | Стоять с ухмылкой, пока босс выгоняет тебя из отряда. Вот и вся отставка.} Впрочем, куда больше меня волнует, не принесут ли сегодня ту же дрянь, которой кормили вчера.}%SPEECH_OFF%%randombrother% взахлёб болтал у костра. Братья смеялись и подшучивали. Вы слушали, пока не была готова еда.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ха, забавно",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local brothers = this.World.getPlayerRoster().getAll();
				foreach( bro in brothers )
				{
					if (this.Math.rand(1, 100) <= 25)
					{
						bro.worsenMood(0.5, "Чувствует себя хуже");
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
					else
					{
						bro.improveMood(0.5, "Чувствует себя лучше");
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "[img]gfx/ui/events/event_26.png[/img]{%hedgeknight1% орёт и ругается. Снадобье, купленное вчера у {торговца | алхимика}, подействовало не так, как обещал продавец. Несчастный лишился всей растительности на теле. %hedgeknight1% теперь похож на ощипанного альпа. Братья покатываются со смеху. %hedgeknight1% не разделяет общего веселья, зато настроение у остальных отличное. | Возле шумной кучки наёмников вы видите, что %hedgeknight1% снова взялся за старое.%SPEECH_ON%Ну, ребята, на этот раз всё получится. Ставьте на меня! Готовы? Начали!%SPEECH_OFF%%hedgeknight1% поджигает несколько мечей и принимается жонглировать. Вскоре он теряет равновесие, роняет клинки и подпаливает себе волосы на теле. Жив остался, а зрители получили представление получше обещанного. | Братья затеяли пьяный спор. Хвастливый %hedgeknight1% выходит вперёд.%SPEECH_ON%Эй, ребята, я ещё ни разу в жизни не был пьян!%SPEECH_OFF%Он осушает бочонок крепкого эля, издаёт громоподобный рык и исторгает всё содержимое желудка. И рёв, и вид у него — хоть сейчас на герб \'Блевотного дракона\'. Братья валяются от смеха. Эль \'Василиск\' оказался так крепок, что у бедолаги полезли волосы по всему телу. Зато с завтрашнего дня мыть голову станет проще.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Ха, забавно",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local actor = _event.m.HedgeKnight1;
				this.Characters.push(actor.getImagePath());
				local brothers = this.World.getPlayerRoster().getAll();
				foreach( bro in brothers )
				{
					if (bro == actor)
					{
						bro.worsenMood(1, "Чувствует себя хуже");
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
					else
					{
						bro.improveMood(1, "Чувствует себя лучше");
						this.List.push({
							id = 10,
							icon = this.Const.MoodStateIcon[bro.getMoodState()],
							text = bro.getName() + this.Const.MoodStateEvent[bro.getMoodState()]
						});
					}
				}
				local injury = actor.addInjury(this.Const.Injury.Brawl);
				this.List.push({
					id = 10,
					icon = injury.getIcon(),
					text = actor.getName() + " страдает от " + injury.getNameOnly()
				});
				actor.addLightInjury();
			}
		});
	}

	function onUpdateScore()
	{
		if (this.World.getTime().Days < 10)
		{
			return;
		}

		local brothers = this.World.getPlayerRoster().getAll();
		local candidates = [];
		local rr = 2;
		foreach( bro in brothers )
		{
			if (bro.getSkills().hasSkill("trait.player"))
			{
				continue;
			}
			if (!bro.getSkills().hasSkill("trait.lucky"))
			{
				candidates.push(bro);
			}
		}
		if (candidates.len() < rr)
		{
			return;
		}
		rr = this.Math.rand(0, candidates.len() - 1);
		this.m.HedgeKnight1 = candidates[rr];
		candidates.remove(rr);
		this.m.Score = 3;
	}

	function onPrepare()
	{
	}

	function onPrepareVariables( _vars )
	{
		_vars.push([
			"hedgeknight1",
			this.m.HedgeKnight1.getName()
		]);
	}

	function onClear()
	{
		this.m.HedgeKnight1 = null;
	}

});

