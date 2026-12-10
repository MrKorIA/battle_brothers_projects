this.legend_hexe_ichor_potion_effect <- this.inherit("scripts/skills/skill", {
	m = { TurnsLeft = 8 },
	function create() {
		this.m.ID = "effects.legend_hexe_ichor_potion";
		this.m.Name = "Зелье ихора ведьмы";
		this.m.Icon = "skills/ichor_potion_circle.png";
		this.m.IconMini = "status_effect_89_mini";
		this.m.Overlay = "status_effect_89";
		this.m.Type = ::Const.SkillType.StatusEffect | ::Const.SkillType.DrugEffect;
		this.m.Order = ::Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getDescription() {
		return "Зелье ведьмы ускоряет восстановление здоровья и выносливости ещё [color=" + ::Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] хода(ов).";
	}

	function onUpdate(_properties) {
		_properties.FatigueRecoveryRate += 20;
		_properties.HitpointsRecoveryRate += 20;
	}

	function onTurnEnd() {
		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}
});
