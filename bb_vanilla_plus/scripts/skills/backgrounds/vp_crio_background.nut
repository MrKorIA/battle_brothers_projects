this.vp_crio_background <- this.inherit("scripts/skills/backgrounds/character_background", {
    m = {},
    function create()
    {
        this.character_background.create();
        this.m.ID = "vp.crio.background";
        this.m.Icon = "ui/backgrounds/backgrounds_crio.png";
        this.m.Name = "Буревестник";
		this.m.BackgroundDescription = "Буревестники — маги природы, чей дар заставил их искать уединения вдали от людей. Странствуя в поисках древних знаний и артефактов, такой отшельник готов продать своё искусство наёмникам — хотя бы ради регулярной еды.";
		this.m.GoodEnding = "Покинув отряд %companyname%, буревестник по имени %name% нашёл долину, где древние деревья помнили имена забытых мастеров. Он построил там хижину, разложил найденные артефакты по пенькам и впервые за долгие годы перестал считать дни до следующего обеда. Путники рассказывают, что отшельник по-прежнему встречает гостей без радости, зато кормит их до отвала. Особенно тех, кто приносит ему новую книгу и не спрашивает, почему суп растёт прямо в котле.";
		this.m.BadEnding = "Покинув отряд %companyname%, буревестник по имени %name% отправился в древний лес за артефактом, способным накормить любого странника. Артефакт оказался семенем, которое прорастает в том, кто его съест. Через несколько лет караванщики нашли на месте его лагеря дерево с корой, похожей на лицо, и ветками, полными спелых плодов. Путники до сих пор едят их и хвалят щедрость природы. Лишь иногда среди ветвей слышен голос отшельника, просящий принести ему наконец что-нибудь мясное.";

        this.m.HiringCost = 100;
        this.m.DailyCost = 35;
        this.m.ExcludedTalents = [
            ::Const.Attributes.Hitpoints
        ];
        this.m.Excluded = [
            "trait.impatient"
            "trait.iron_jaw"
            "trait.clubfooted"
            "trait.dumb"
            "trait.insecure"
            "trait.loyal"
            "trait.fainthearted"
            "trait.brute"
            "trait.superstitious"
        ];
        this.m.Titles = [
            "Хлад",
            "Бурлящий",
            "Серый",
            "Ветролом",
        ];
		this.m.Faces = this.Const.Faces.WildMale;
		this.m.Hairs = this.Const.Hair.WildMale;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Beards = this.Const.Beards.WildExtended;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.BeardChance = 100;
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
            }
        ];
    }

	function getGenericTooltip()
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
				text = this.getBackgroundDescription()
			}
		];
	}

    function onBuildDescription()
    {
        return "{Когда %name% одним словом заставил сад расцвести посреди зимы, он понял, что дар природы не сделает его жизнь среди людей спокойнее, и ушёл в лес отшельником. | После того как %name% одним прикосновением заставил засохший дуб пустить корни сквозь церковный порог, он решил, что лучшими собеседниками будут деревья, и поселился вдали от селений. | %name% обнаружил в себе магию природы в ту ночь, когда за его спиной начали распускаться мёртвые цветы. С тех пор он отшельник, хотя сам утверждает, что просто устал объяснять соседям происходящее. | %name% обнаружил свой дар, когда гроза послушалась его зова, а односельчане встретили чудо криками о колдовстве. В тот же год он покинул деревню и стал отшельником. | %name% однажды пожелал дождя над иссохшим полем, и ливень залил и поле, и половину деревни. После долгих споров о плате за спасённый урожай он ушёл жить в чащу. | В юности %name% научился слышать рост корней и разговаривать с ветром, но люди вокруг слышали лишь колдовство. Он выбрал одиночество и сделал лес своим домом. | %name% был ещё мальчиком, когда птицы начали приносить ему семена невиданных растений. Став взрослым, он ушёл от людей, чтобы выращивать их без советов местной стражи. | Сначала %name% считал умение врачевать травами обычной сноровкой, пока однажды вся роща не склонилась к нему ветвями. С тех пор он живёт отшельником и предпочитает общество тех, кто не задаёт вопросов.} {Годы уединения он посвятил изучению старых рощ, но однажды деревья принесли ему слух о руинах за морем. Пришлось признать, что корни могут ждать, а древние знания — не всегда, и он отправился странствовать. | Однако книги в его хижине кончились раньше, чем вопросы. Ради древних рукописей и артефактов он покинул насиженное место и с тех пор переходит от одних развалин к другим. | Но со временем он понял, что даже самый мудрый лес знает только то, что видел сам. Теперь он путешествует по свету, собирая семена, трактаты и обломки вещей, которым не находит названия. | Однажды в дупле старого дерева он нашёл карту с отметками древних святилищ. Оставаться отшельником с такой картой оказалось выше его сил, и начались долгие странствия. | Однако отшельничество не научило его понимать найденный в роще артефакт. Чтобы разгадать его устройство, он покинул лес и отправился искать знания у тех, кто всё ещё живёт среди людей. | Но когда его запасы съели мыши, а огород затоптал дикий кабан, он вспомнил, что уединение не отменяет голода. С тех пор он странствует, ищет древние знания и не брезгует работой, за которую кормят. | Однажды он обнаружил, что местные крестьяне перестали бояться его и начали приходить за советом каждое утро. Считая такое соседство слишком шумным, он ушёл странствовать, заодно надеясь отыскать рукописи древних природных магов. | Однако зов неизведанного оказался сильнее привычки к одиночеству: он сменил хижину на дорогу, а знакомые тропы — на карту древних руин. С тех пор путешествует там, где можно найти знания, артефакты или хотя бы крышу над головой.} {Теперь он готов наняться к любому, кто кормит отряд регулярно. Древние артефакты — дело святое, но, как он заметил, голодные исследователи читают гораздо хуже. | Он утверждает, что жалованье ему нужно на покупку редких трав и книг. При этом первым делом спрашивает, когда в отряде обедают и положена ли добавка. | %name% носит в дорожном мешке сушёные травы, обломки древних реликвий и две потрёпанные книги. Остальную библиотеку он когда-то обменял на хлеб и до сих пор считает ту сделку поспешной. | Вы замечаете, что дорожный плащ ему заменяет и одежду, и одеяло, а посох одинаково часто служит оружием и поварёшкой. Наёмное ремесло интересует его прежде всего как способ есть не только то, что выросло само. | При встрече он расспрашивает о руинах в округе, ценах на старинные безделушки и отрядном котле. Последняя тема занимает его ничуть не меньше первых двух. | %name% говорит, что ищет не богатства, а знания, но еду предпочитает брать вперёд. По его опыту, древние руины полны чудес, а вот бесплатных ужинов там почему-то нет. | Он по-прежнему недолюбливает шумные города, зато охотно слушает рассказы наёмников о дальних дорогах. Особенно о тех, где встречаются древние святилища, и о тех, где дешевле стоит каша. | На вопрос, зачем отшельнику наёмный отряд, он отвечает просто: в лесу много знаний, но мало крон. Вы склонны считать это самым здравым доводом из всех, что слышали от магов.}";
    }

    function onChangeAttributes()
    {
        local c = {
            Hitpoints = [-10, 0]
            Bravery = [10, 20]
            Stamina = [-5, 10]
            MeleeSkill = [0, 0]
            RangedSkill = [10, 10]
            MeleeDefense = [0, 3]
            RangedDefense = [-3, 3]
            Initiative = [0, 10]
        };

        return c;
    }

    function onAdded()
    {
        this.character_background.onAdded();
        this.m.Container.add(::new("scripts/skills/actives/sb_gale_skill"));
        if (!this.m.Container.hasSkill("trait.bright"))
        {
            this.m.Container.add(this.new("scripts/skills/traits/bright_trait"));
        }
    }

    function onSetAppearance()
    {
		local actor = this.getContainer().getActor();
		local xhead = actor.getSprite("head");
		local xbody = actor.getSprite("body");
		local xhair = actor.getSprite("hair");
		local xbeard = actor.getSprite("beard");
		local xbeard_top = actor.getSprite("beard_top");
		local tattoo_body = actor.getSprite("tattoo_body");
		local hair_type = [
			"southern_03",
			"southern_03",
			"southern_03",
			"03",
			"18",
			"21"
		];
		hair_type = hair_type[this.Math.rand(0, hair_type.len() - 1)];
		local beard_type = [
			"southern_01",
			"southern_02"
		];
		beard_type = beard_type[this.Math.rand(0, beard_type.len() - 1)];
		local pp;

		actor.getSprite("hair").setBrush("hair_grey_" + hair_type);
		pp = this.Math.rand(1, 3);
		if (pp == 1)
		{
			actor.getSprite("beard").setBrush("beard_grey_" + beard_type);
			actor.getSprite("beard_top").setBrush(actor.getSprite("beard").getBrush().Name + "_top");
		}
		tattoo_body.setBrush("tattoo_0" + this.Math.rand(2, 4) + "_" + actor.getSprite("body").getBrush().Name);
		tattoo_body.Visible = true;
		if (this.Math.rand(0, 1) != 1)
		{
			xhead.Color = this.createColor("#73a6ff");
			xhead.setBrightness(1.1);
			xbody.setBrightness(1.1);
		}
		else
		{
			xhead.Color = this.createColor("#669eff");
		}
		xbody.Color = xhead.Color;
		xhair.Color = this.createColor("#faffff");
		xbeard.Color = xhair.Color;
		xbeard_top.Color = xhair.Color;
		xhead.Saturation = 0.9;
		xbody.Saturation = xhead.Saturation;
		xhair.Saturation = 2.0;
		xbeard.Saturation = xhair.Saturation;
		xbeard_top.Saturation = xhair.Saturation;
    }

    function onAddEquipment()
    {
        local items = this.getContainer().getActor().getItems();
        local roll = ::Math.rand(1, 3);
        items.equip(::new("scripts/items/weapons/xxarcanespear"));
        if (roll == 1) {
            items.equip(::new("scripts/items/armor/thick_dark_tunic"));
        } else if (roll == 2) {
            items.equip(::new("scripts/items/armor/ragged_dark_surcoat"));
            items.equip(::new("scripts/items/helmets/hood"));

        } else {
            items.equip(::new("scripts/items/armor/thick_dark_tunic"));
            items.equip(::new("scripts/items/helmets/barbarians/leather_headband"));
        }
    }

});
