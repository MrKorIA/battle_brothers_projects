this.sbp_hunting_skill <- this.inherit("scripts/skills/skill", {
	m = {
		Skillcharge = 0
	},
	function create()
	{
		this.m.ID = "actives.sbp_hunting_skill";
		this.m.Name = "92. Оружие бедняка (пассивное)";
		this.m.Icon = "ui/xxp3.png";
		this.m.Description = "Weapons priced at 900 crowns or below: +10 Melee and Ranged Skills. 50% chance to gain +10–200% Random Damage Bonus at the start of each turn.";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.VeryLast + 100;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsSerialized = true;
		this.m.IsHidden = false;
	}

	function getTooltip()
	{
		local ret = [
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
		return ret;
	}

	function onNewRound()
	{
		if (this.getContainer().getActor().isPlacedOnMap() && this.getContainer().getActor().isAlive() && this.Math.rand(1, 100) <= 50)
		{
			this.m.Skillcharge = this.Math.rand(10, 200) * 0.01;
			this.spawnIcon("perk_36", this.getContainer().getActor().getTile());
		}
		else
		{
			this.m.Skillcharge = 0;
		}
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Mainhand);
		if (item != null && item.m.Value <= 900)
		{
			_properties.MeleeSkill += 10;
			_properties.RangedSkill += 10;
			_properties.DamageTotalMult += this.m.Skillcharge;
		}
	}

});

