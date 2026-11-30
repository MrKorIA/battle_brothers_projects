this.sbp_selfcare_skill <- this.inherit("scripts/skills/skill", {
	m = {},
	function create()
	{
		this.m.ID = "actives.sbp_selfcare_skill";
		this.m.Name = "103. Забота о себе (пассивная)";
		this.m.Icon = "ui/xxp1.png";
		this.m.Description = "В конце битвы: Полностью восстановить броню, шлем, ОЗ";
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

	function onCombatFinished()
	{
		local actor = this.getContainer().getActor();
		if (!actor.isPlacedOnMap())
		{
			return false;
		}
		local gg = 0;
		foreach(e in this.Tactical.Entities.getAllInstancesAsArray())
		{
			if (!actor.isAlliedWith(e))
			{
				gg = 1;
				break;
			}
		}
		if (gg == 1)
		{
			return false;
		}
		if (this.Math.rand(1, 100) <= 5)
		{
			actor.getSkills().removeByType(this.Const.SkillType.Injury);
			actor.getSkills().removeByID("trait.old");
			actor.getSkills().removeByID("trait.addict");
			actor.getSkills().removeByID("effects.hangover");
			actor.getSkills().removeByID("effects.exhausted");
			actor.getFlags().set("PotionsUsed", 0);
			actor.getFlags().set("IsRejuvinated", true);
			actor.getSprite("permanent_injury_1").Visible = false;
			actor.getSprite("permanent_injury_2").Visible = false;
			actor.getSprite("permanent_injury_3").Visible = false;
			actor.getSprite("permanent_injury_4").Visible = false;
			actor.getSprite("permanent_injury_1").resetBrush();
			actor.getSprite("permanent_injury_2").resetBrush();
			actor.getSprite("permanent_injury_3").resetBrush();
			actor.getSprite("permanent_injury_4").resetBrush();
		}
		else
		{
			actor.getSkills().removeByType(this.Const.SkillType.TemporaryInjury);
			actor.getSkills().removeByType(this.Const.SkillType.SemiInjury);
		}
		local items = actor.getItems().getAllItems();
		foreach( item in items )
		{
			item.setCondition(item.getConditionMax());
			local slotType = item.getSlotType();
			if (slotType == this.Const.ItemSlot.Head || slotType == this.Const.ItemSlot.Body)
			{
				item.setArmor(item.getArmorMax());
			}
		}
		actor.setHitpoints(actor.getHitpointsMax());
	}

});

