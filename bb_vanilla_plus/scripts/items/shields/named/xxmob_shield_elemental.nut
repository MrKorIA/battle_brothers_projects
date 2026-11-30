this.xxmob_shield_elemental <- this.inherit("scripts/items/shields/named/named_shield", {
	m = {},
	function create()
	{
		this.named_shield.create();
		this.m.ID = "shield.xxmob_shield_elemental";
		this.m.Name = "Щит Дуллахана";
		this.m.Sprite = "xxshield_1";
		this.m.SpriteDamaged = "xxshield_1_damaged";
		this.m.ShieldDecal = "";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.IsDroppedAsLoot = false;
		this.m.Value = 0;
		this.m.MeleeDefense = 20;
		this.m.RangedDefense = 20;
		this.m.StaminaModifier = 0;
		this.m.Condition = 60;
		this.m.ConditionMax = 60;
		this.m.SoundOnHit = this.Const.Sound.ShieldHitMetal;
	}

	function onUpdateProperties( _properties )
	{
		this.shield.onUpdateProperties(_properties);
		_properties.DamageTotalMult += 0.2;
		_properties.DamageReceivedTotalMult *= 0.5;
	}

	function onEquip()
	{
		this.shield.onEquip();
		this.addSkill(this.new("scripts/skills/actives/knock_back"));
		this.addSkill(this.new("scripts/skills/perks/perk_underdog"));
		this.addSkill(this.new("scripts/skills/perks/perk_crippling_strikes"));
		this.addSkill(this.new("scripts/skills/perks/perk_fearsome"));
		this.addSkill(this.new("scripts/skills/perks/perk_head_hunter"));
	}

	function onShieldHit( _attacker, _skill )
	{
		if (_attacker != null && _attacker.isAlive() && !_attacker.isDying())
		{
			_attacker.getSkills().add(this.new("scripts/skills/effects/dazed_effect"));
			if (_attacker.getTile().IsVisibleForPlayer)
			{
				this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(_attacker) + " is dazed by the Dullahan Shield");
			}
		}
	}

});

