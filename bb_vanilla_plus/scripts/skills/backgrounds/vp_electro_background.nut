this.vp_electro_background <- this.inherit("scripts/skills/backgrounds/character_background", {
    m = {},
    function create()
    {
        this.character_background.create();
        this.m.ID = "vp.electro.background";
        this.m.Icon = "ui/backgrounds/backgrounds_electro.png";
        this.m.Name = "Громовержец";
		this.m.BackgroundDescription = "Громовержцы — северные маги, обученные повелевать молниями и служить благородным домам. Прогневав своего правителя, такой чародей нанимается в отряд ради жалованья и поисков древних знаний и артефактов.";
		this.m.GoodEnding = "Покинув отряд %companyname%, громовержец по имени %name% обосновался в заброшенной башне маяка на северном побережье. Там он собрал библиотеку древних трактатов и научился пробуждать грозовые артефакты, а местные жители научились не строить поблизости ничего выше холма. Бывший сюзерен попытался вернуть чародея на службу, но посольство вернулось с опалённым гербом и коротким отказом. С тех пор правитель называет его предателем, а остальные — хозяином самой грозной башни на побережье.";
		this.m.BadEnding = "Покинув отряд %companyname%, громовержец по имени %name% попытался купить прощение сюзерена картой древних гробниц. Правитель простил его, но велел носить железный ошейник и снова служить благородному дому осадным орудием. Во время первой же осады чародей направил молнию в собственные оковы, и взрыв унёс его жизнь вместе с жизнями надсмотрщиков. В летописи рода его назвали верным слугой, погибшим при исполнении долга. Надсмотрщиков в ту же летопись не внесли: благородный дом и после смерти умел напомнить людям их место.";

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
            "Фульгур",
            "Дуга",
            "Громкий",
            "Яркий",
        ];
		this.m.Faces = this.Const.Faces.WildMale;
		this.m.Hairs = this.Const.Hair.WildMale;
		this.m.HairColors = this.Const.HairColors.Old;
		this.m.Beards = this.Const.Beards.All;
		this.m.Bodies = this.Const.Bodies.Skinny;
		this.m.BeardChance = 0;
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
        return "{%name% обучался магии молний в башне одного благородного дома, где чародеев ценили за способность решать осады без долгих приготовлений. | С юных лет %name% постигал искусство грома у наставников на жалованье северного сюзерена, а взамен служил его роду советом и молнией. | Когда северный лорд разглядел в нём редкий дар, %name% получил место среди придворных учёных, древние рукописи и обязанность вызывать бурю по первому приказу. | %name% прошёл ученичество у громовержцев старого рода, после чего помогал благородному дому защищать замки и наводить страх на непокорных вассалов. | В архивах северного замка %name% изучал древние трактаты о молниях, а во дворе учился тому, что знатный род прощает чародею меньше, чем платит ему. | %name% служил благородному дому громовержцем: охранял обозы, разгонял бунтовщиков и по праздникам расписывал ночное небо молниями для гостей сюзерена. | Родом с севера, %name% был обучен магии электричества для службы знатному роду и быстро усвоил, что власть правителя, как и буря, редко спрашивает, куда ей бить. | За годы учёбы при дворе %name% научился направлять молнии и угадывать расположение сюзерена — второе оказалось куда менее надёжным искусством.} {Но однажды он отказался поразить молнией пленных, которых сюзерен велел казнить для назидания остальным. Правитель сочёл неповиновение изменой, и чародею пришлось бежать из замка. С тех пор он продаёт своё искусство наёмникам. | Однако он тайно снял печать с фамильного артефакта, надеясь понять, как древние мастера заключали в нём бурю. Разряд уничтожил реликвию вместе с половиной лаборатории, а сюзерен отвернулся от исследователя и чуть не лишил его головы. Бывший придворный маг спасся и теперь ищет место в наёмном отряде. | Но на празднике в честь сюзерена его молния ударила не в железную мишень, а в серебряный кубок правителя. Тот провёл остаток пира с обожжённой рукой и без прежней любви к чудесам. Маг бежал до рассвета и с тех пор предлагает свои услуги тем, кто платит без приглашения на пир. | Однажды древняя рукопись убедила его, что славный предок сюзерена был не избранником богов, а удачливым сборщиком податей. Правитель не стал оспаривать выводы, а просто велел сжечь рукопись вместе с исследователем. Тот успел исчезнуть и теперь нанимается туда, где ценят знания, хотя бы как способ заработать. | Но опыт по укрощению молний закончился пожаром, уничтожившим зимние запасы замка. Сюзерен потерял провиант, а чародей — покровителя и всякую надежду на снисхождение. Теперь он зарабатывает на жизнь грозами, служа наёмным отрядам. | Однако сюзерен узнал, что его маг переписывается с чужеземными учёными о фамильных артефактах. Правитель сочёл обмен знаниями шпионажем и велел схватить чародея. Тот успел бежать и теперь ищет среди наёмников не только жалованье, но и спутников для новых исследований. | Но однажды он задержался в древней гробнице, разбирая надписи на стенах, и не явился к началу сражения. Сюзерен проиграл бой, а виновником назначил отсутствующего чародея. Маг предпочёл не ждать суда и с тех пор продаёт молнии тем, кто не требует отчёта о каждой прочитанной строке. | Однако во время осады его разряд поразил собственную осадную башню вместо вражеских ворот. Правитель лишился башни, а маг — расположения сюзерена и желания объяснять разницу между замыслом и результатом. С тех пор он предлагает своё ремесло наёмникам, которые знают, что осадные башни и без молний горят отлично.} {Жалованье наёмника он называет средством для продолжения учёбы, хотя больше всего тратит на медную проволоку, стеклянные сосуды и чужие секреты. | На картах он прежде всего отмечает места, где молнии бьют в одну и ту же скалу. По его словам, природа так просто не повторяется, а вот древние мастера — вполне. | %name% бережёт в дорожном сундучке катушки медной проволоки, обломки древних реликвий и трактат без последней страницы. Больше всего его тревожит именно недостающая страница. | При встрече он то и дело поглядывает на небо, хотя над городом нет ни тучи. Лишь когда его пальцы начинают потрескивать от искр, понимаешь, что непогоду он носит с собой. | Вы замечаете, что металлические предметы возле него слегка дрожат, а волосы у собеседников встают дыбом. Он делает вид, что не понимает причину, но улыбку скрыть не может. | %name% уверяет, что готов служить без придворных почестей, если ему оставят право изучать найденные реликвии. В его голосе слышно, что второе условие для него куда важнее первого. | Он больше не желает служить знатному роду, но охотно странствует с теми, чья дорога пролегает через древние руины. Командирская грамота его не интересует, а вот ключ от запертого склепа — очень. | Говорит он спокойно и рассудительно, пока речь не заходит о древних артефактах или глупости властителей. Тогда между его пальцами проскакивает искра, и вы решаете не выяснять, кого именно он считает глупцом.}";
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
        this.m.Container.add(::new("scripts/skills/actives/sb_electric_skill"));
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
		xbody.Saturation = 0.2;
		xhead.Saturation = xbody.Saturation;
		if (this.Math.rand(0, 1) == 1)
		{
			actor.getSprite("tattoo_head").setBrush("warpaint_02_head");
			actor.getSprite("tattoo_body").setBrush("tattoo_0" + this.Math.rand(6, 6) + "_" + actor.getSprite("body").getBrush().Name);
			actor.getSprite("tattoo_head").Saturation = 2.5;
			actor.getSprite("tattoo_body").Saturation = 2;
		}
		else
		{
			if (this.Math.rand(0, 1) == 1)
			{
				actor.getSprite("tattoo_head").setBrush("tattoo_01_head");
			}
			else
			{
				actor.getSprite("tattoo_head").setBrush("bust_skeleton_head_detail_01");
			}
			actor.getSprite("tattoo_body").setBrush("tattoo_03_" + actor.getSprite("body").getBrush().Name);
			actor.getSprite("tattoo_head").Saturation = 5.5;
			actor.getSprite("tattoo_body").Saturation = 3.5;
		}
		actor.getSprite("tattoo_head").Visible = true;
		actor.getSprite("tattoo_head").Color = this.createColor("#8cff00");
		actor.getSprite("tattoo_body").Visible = true;
		actor.getSprite("tattoo_body").Color = this.createColor("#8cff00");
		actor.getSprite("permanent_injury_4").setBrush("zombie_rage_eyes");
		actor.getSprite("permanent_injury_4").Visible = true;
		actor.getSprite("permanent_injury_4").Color = this.createColor("#1aff00");
		actor.getSprite("permanent_injury_4").Saturation = 0.7;
    }

    function onAddEquipment()
    {
        local items = this.getContainer().getActor().getItems();
        local roll = ::Math.rand(1, 3);
        items.equip(::new("scripts/items/weapons/xxmstaff"));
        if (roll == 1) {
            items.equip(::new("scripts/items/armor/wizard_robe"));
        } else if (roll == 2) {
            items.equip(::new("scripts/items/armor/wizard_robe"));
            items.equip(::new("scripts/items/helmets/wizard_hat"));

        } else {
            items.equip(::new("scripts/items/armor/wizard_robe"));
            items.equip(::new("scripts/items/helmets/xxhat_hairband"));
        }
    }

});
