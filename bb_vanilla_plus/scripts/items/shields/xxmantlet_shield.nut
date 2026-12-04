this.xxmantlet_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.shield.create();
		this.m.ID = "shield.xxmantlet_shield";
		this.m.Name = "Передвижной частокол";
		this.m.Description = "Большой передвижной щит, защищающий нескольких союзников от дальних атак.\n\n-50% к урону атак\nДвижение стоит на 1 ОД больше\nСоюзники в радиусе 1 клетки получают +25 к защите в дальнем бою (кроме призванных)\n\n[color=" + this.Const.UI.Color.NegativeValue + "]Нельзя поместить в сумку. В бою нельзя снять или заменить, пока не будет разрушен.[/color]";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = true;
		this.m.Value = 900;
		this.m.MeleeDefense = 10;
		this.m.RangedDefense = 25;
		this.m.StaminaModifier = -30;
		this.m.Condition = 60;
		this.m.ConditionMax = 60;
		this.m.IsChangeableInBattle = false;
		this.m.IsAllowedInBag = false;
		this.m.Sprite = "xxshield_2";
		this.m.SpriteDamaged = "xxshield_2_damaged";
		this.m.IconLarge = "shields/inventory_xxshield_2.png";
		this.m.Icon = "shields/icon_xxshield_2.png";
	}

	function moveActorSprites(_actor, _offsetx,  _offsety)
	{
		local sprites = [
		        "background",
		        "quiver",
		        "body",
		        "tattoo_body",
		        "scar_body",
		        "injury_body",
		        "armor",
		        "surcoat",
		        "armor_upgrade_back",
		        "armor_upgrade_front",
		        "shaft",
		        "head",
		        "closed_eyes",
		        "eye_rings",
		        "tattoo_head",
		        "scar_head",
		        "injury",
		        "beard",
		        "hair",
		        "helmet",
		        "helmet_damage",
		        "beard_top",
		        "body_blood",
		        "accessory",
		        "accessory_special",
		        "dirt",
		        "permanent_injury_1",
		        "permanent_injury_2",
		        "permanent_injury_3",
		        "permanent_injury_4",
		        "bandage_1",
		        "bandage_2",
		        "bandage_3",
			"arms_icon"
		];
		foreach (sprite in sprites)
		{
			if (_actor.hasSprite(sprite))
			{
				_actor.setSpriteOffset(sprite, this.createVec(_offsetx, _offsety));
			}
		}
	}

	function onEquip()
	{
		this.shield.onEquip();
		this.addSkill(this.new("scripts/skills/actives/xxitem_mantlet_skill"));
		local actor = this.getContainer().getActor();
		if (actor.isAlliedWithPlayer())
		{
			this.moveActorSprites(actor, -30, 5);
		}
		else
		{
			this.moveActorSprites(actor, 30, 5);
		}
		actor.setAlwaysApplySpriteOffset(true);
	}

	function onUnequip()
	{
		this.shield.onUnequip();
		local actor = this.getContainer().getActor();
		this.moveActorSprites(actor, 0, 0);
		actor.setAlwaysApplySpriteOffset(false);
	}

	function onCombatStarted()
	{
		local actors = this.Tactical.Entities.getInstancesOfFaction(this.getContainer().getActor().getFaction());
		foreach( a in actors )
		{
			if (a.getFaction() == this.getContainer().getActor().getFaction() && !a.getSkills().hasSkill("effects.ai_mantlet_effect"))
			{
				local item = a.getItems().getItemAtSlot(this.Const.ItemSlot.Offhand);
				if (item != null && item.getID() == "shield.xxmantlet_shield")
				{
				}
				else
				{
					a.getSkills().add(this.new("scripts/skills/effects/ai_mantlet_effect"));
				}
			}
		}
		return true;
	}

	function onUpdateProperties( _properties )
	{
		this.shield.onUpdateProperties(_properties);
		_properties.DamageTotalMult *= 0.5;
		_properties.MovementAPCostAdditional += 1;
	}

});

