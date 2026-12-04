this.xxzzskillbookz_event <- this.inherit("scripts/events/event", {
	m = {
		Bought = 0,
		HedgeKnight1 = null
	},
	function create()
	{
		this.m.ID = "event.xxzzskillbookz_event";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "GG",
			Text = "",
			Image = "",
			List = [],
			Characters = [],
			Options = [],
			function start(_event)
			{
				local actor = _event.m.HedgeKnight1;
				local chk = actor.getSkills();
				local sk_type = actor.getFlags().get("xxsbook");
				local skName = this.new("scripts/skills/actives/" + sk_type).getName();
				local same_skill = false;
				local ownerName = "";
				if (actor.getSkills().hasSkill("actives." + sk_type))
				{
					sk_type = "sbp_allrounder_skill";
					same_skill = true;
					ownerName = actor.getName();
				}
				local exceptions = [
					"sbp_allrounder_skill",
					"sb_holyspear_skill"
				];
				if (!same_skill && exceptions.find(sk_type) == null)
				{
					local brothers = this.World.getPlayerRoster().getAll();
					foreach (bro in brothers)
					{
						if (bro.getID() == actor.getID() || this.FantasyChampList.find(bro.getBackground().getID()) != null || bro.getFlags().getAsInt("xxSkillBookTraining") >= 9999989)
						{
							continue;
						}
						if (bro.getSkills().hasSkill("actives." + sk_type))
						{
							sk_type = "sbp_allrounder_skill";
							same_skill = true;
							ownerName = bro.getName();
							break;
						}
					}
				}
				local sk_path = this.new("scripts/skills/actives/" + sk_type);
				actor.getFlags().increment("xxSkillBookTraining", 1);
				local ax = _event.m.HedgeKnight1.getFlags().getAsInt("xxSkillBookTraining");
				local axd = 2;
				if (chk.hasSkill("effects.xxzzlimitpotion_skill"))
				{
					axd = ++axd;
				}
				actor.getFlags().remove("xxsbook");
				actor.getSkills().removeByID("effects.xxzzcheck_skill");
				this.Characters.push(_event.m.HedgeKnight1.getImagePath());
				if (same_skill)
				{
					this.Text = "[color=#f55951]" + ownerName + "[/color] уже владеет навыком [color=#3fcc69]" + skName + "[/color].\n\nЗаменить его навыком [color=#3fcc69]" + sk_path.getName() + "[/color]? Если отказаться, новый навык не будет изучен, а свиток пропадёт.";
					this.Options.push({
						Text = "Изучить",
						function getResult(_event)
						{
							if (ax > axd)
							{
								actor.getFlags().set("xxSkillBookTraining", 1);
								this.FantasySpellbookact(actor);
							}
							chk.add(sk_path);
							this.endS();
							return 0;
						}
					});
					this.Options.push({
						Text = "Отмена",
						function getResult(_event)
						{
							_event.m.HedgeKnight1.getFlags().increment("xxSkillBookTraining", -1);
							this.endS();
							return 0;
						}
					});
				}
				else
				{
					this.Text = "%hedgeknight1% освоил новый навык.\n\n[color=#3fcc69]" + sk_path.getName() + "[/color]";
					this.Options.push({
						Text = "Хорошо",
						function getResult(_event)
						{
							if (ax > axd)
							{
								actor.getFlags().set("xxSkillBookTraining", 1);
								this.FantasySpellbookact(actor);
							}
							chk.add(sk_path);
							this.endS();
							return 0;
						}
					});
				}
			}
		});
	}

	function onDetermineStartScreen()
	{
		return "GG";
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
		this.m.HedgeKnight1 = candidates[this.Math.rand(0, candidates.len() - 1)];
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

