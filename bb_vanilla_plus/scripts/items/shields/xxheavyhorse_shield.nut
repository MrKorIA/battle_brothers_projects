this.xxheavyhorse_shield <- this.inherit("scripts/items/shields/shield", {
	m = {},
	function create()
	{
		this.item.create();
		this.m.ID = "shield.xxheavyhorse_shield";
		this.m.Name = "Бронированная боевая лошадь";
		this.m.Description = "Боевой конь в тяжелых доспехах. Обеспечивает высокую мобильность и боевую мощь, а также отличается прочностью. \n\n+10 к навыку ближнего боя, движение стоит на 1 AP меньше, не вызывает усталости от движения, -10 к защите от дальних атак, этот предмет классифицируется как щит.";
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = true;
		this.m.SlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Tool;
		this.m.Variant = 1;
		this.updateVariant();
		this.m.Value = 10000;
		this.m.MeleeDefense = 10;
		this.m.RangedDefense = -10;
		this.m.StaminaModifier = 0;
		this.m.Condition = 170;
		this.m.ConditionMax = 170;
		this.m.SoundOnHit = [
			"sounds/fantasyhorse/fantasyarmorhorse_hurt_01.wav",
			"sounds/fantasyhorse/fantasyarmorhorse_hurt_02.wav",
			"sounds/fantasyhorse/fantasyarmorhorse_hurt_03.wav",
			"sounds/fantasyhorse/fantasyarmorhorse_hurt_04.wav"
		];
		this.m.SoundOnDestroyed = [
			"sounds/fantasyhorse/fantasyhorse_death_01.wav",
			"sounds/fantasyhorse/fantasyhorse_death_02.wav"
		];
	}

	function updateVariant()
	{
		this.m.Sprite = "xxheavyhorse_" + this.m.Variant;
		this.m.SpriteDamaged = "xxheavyhorse_" + this.m.Variant + "_damaged";
		this.m.IconLarge = "shields/inventory_xxheavyhorse_shield_" + this.m.Variant + ".png";
		this.m.Icon = "shields/icon_xxheavyhorse_shield_" + this.m.Variant + ".png";
	}

	function updateAppearance()
	{
		if (this.getContainer() == null || !this.isEquipped())
		{
			return;
		}
		if (this.m.ShowOnCharacter)
		{
			local app = this.getContainer().getAppearance();
			if (this.m.Condition == 0)
			{
				app.Shield = "";
			}
			else if (this.m.Condition <= 50)
			{
				app.Shield = this.m.SpriteDamaged;
			}
			else
			{
				app.Shield = this.m.Sprite;
			}
			this.getContainer().updateAppearance();
		}
	}

	function onBeforeDamageReceived( _attacker, _skill, _hitInfo, _properties )
	{
		if (this.getContainer() == null || !this.isEquipped())
		{
			return;
		}
		if (this.m.Condition <= 0)
		{
			return;
		}
		local damage = _hitInfo.DamageRegular * 0.5;
		if (damage <= 5)
		{
			return;
		}
		this.m.Condition = this.Math.max(1, this.m.Condition - damage);
		local actor = this.getContainer().getActor();
		if (this.m.Condition <= 1 && !this.m.IsIndestructible)
		{
		        this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(actor) + "\'s " + this.getName() + " is hit for [b]" + this.Math.floor(damage) + "[/b] damage and has been struck down!");
			this.Sound.play(this.m.SoundOnDestroyed[this.Math.rand(0, this.m.SoundOnDestroyed.len() - 1)], this.Const.Sound.Volume.Skill, actor.getPos());
			if (actor.getFaction() == this.Const.Faction.Player && this.Math.rand(1, 100) <= 65)
			{
				local dead_drop = this.new("scripts/items/shields/xxheavyhorse_shield");
				local tile = actor.getTile();
				dead_drop.m.Condition = 0;
				dead_drop.drop(tile);
				dead_drop.m.Variant = this.m.Variant;
				dead_drop.updateVariant();
			}
			this.removeSelf();
		}
		else
		{
			this.Tactical.EventLog.logEx(this.Const.UI.getColorizedEntityName(actor) + "\'s " + this.getName() + " is hit for [b]" + this.Math.floor(damage) + "[/b] damage");
			this.Sound.play(this.m.SoundOnHit[this.Math.rand(0, this.m.SoundOnHit.len() - 1)], this.Const.Sound.Volume.Skill * 0.5, actor.getPos());
		}
		this.updateAppearance();
	}

	function isDroppedAsLoot()
	{
		return this.item.isDroppedAsLoot();
	}

	function applyShieldDamage( _damage, _playHitSound = true )
	{
	}

	function onEquip()
	{
		this.item.onEquip();
		this.addGenericItemSkill();
		this.updateAppearance();
		this.addSkill(this.new("scripts/skills/actives/xxitem_horse_skill"));
		this.addSkill(this.new("scripts/skills/actives/xxitem_horseaa_skill"));
		local actor = this.getContainer().getActor();
		if (actor.getSkills().hasSkill("effects.sb_wolfride_effect"))
		{
			actor.getSkills().removeByID("effects.sb_wolfride_effect");
		}
		if (actor.isAlliedWithPlayer())
		{
			actor.setSpriteOffset("arms_icon", this.createVec(-15, 0));
		}
		else
		{
			actor.setSpriteOffset("arms_icon", this.createVec(15, 0));
		}
		actor.setAlwaysApplySpriteOffset(true);
	}

	function onUnequip()
	{
		this.item.onUnequip();
		if (this.m.ShowOnCharacter)
		{
			local app = this.getContainer().getAppearance();
			app.Shield = "";
			app.RaiseShield = false;
			this.getContainer().updateAppearance();
		}
		local actor = this.getContainer().getActor();
		actor.setSpriteOffset("arms_icon", this.createVec(0, 0));
		actor.setAlwaysApplySpriteOffset(false);
	}

	function onUpdateProperties( _properties )
	{
		this.item.onUpdateProperties(_properties);
		_properties.MeleeSkill += 10;
		_properties.MovementAPCostAdditional -= 1;
		_properties.MovementFatigueCostMult *= 0;
		_properties.MeleeDefense += this.m.MeleeDefense;
		_properties.RangedDefense += this.m.RangedDefense;
		_properties.Stamina += this.m.StaminaModifier;
	}

});

