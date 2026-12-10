this.legend_skin_ghoul_blood_effect <- this.inherit("scripts/skills/skill", {
	m = { TurnsLeft = 4 },
	function create() {
		this.m.ID = "effects.legend_skin_ghoul_blood";
		this.m.Name = "Кровь кожаного упыря";
		this.m.Description = "Плоть восстанавливается на 10% от максимального здоровья каждый ход. Осталось [color=" + ::Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] хода(ов).";
		this.m.Icon = "skills/status_effect_93.png";
		this.m.IconMini = "status_effect_93_mini";
		this.m.Overlay = "status_effect_93";
		this.m.Type = ::Const.SkillType.StatusEffect | ::Const.SkillType.DrugEffect;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function onTurnStart() {
		local actor = this.getContainer().getActor();
		if (actor.getSkills().hasSkill("effects.spider_poison"))
			return;
		local healthAdded = ::Math.min(actor.getHitpointsMax() - actor.getHitpoints(), ::Math.floor(actor.getHitpointsMax() * 0.10));
		if (healthAdded <= 0)
			return;
		actor.setHitpoints(actor.getHitpoints() + healthAdded);
		actor.setDirty(true);
		if (!actor.isHiddenToPlayer()) {
			this.spawnIcon("status_effect_79", actor.getTile());
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(actor) + " восстанавливает " + healthAdded + " ОЗ");
		}
	}

	function onTurnEnd() {
		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}
});
