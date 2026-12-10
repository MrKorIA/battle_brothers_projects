this.legend_greenwood_sap_effect <- this.inherit("scripts/skills/skill", {
	m = { TurnsLeft = 3 },
	function create() {
		this.m.ID = "effects.legend_greenwood_sap";
		this.m.Name = "Сок сердцеводного лешего";
		this.m.Description = "Время словно остановилось. Все навыки стоят половину обычных очков действия.";
		this.m.Icon = "ui/perks/perfectfocus_circle.png";
		this.m.IconMini = "perk_37_mini";
		this.m.Overlay = "perk_37";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function onUpdate(_properties) {
		if (!this.isGarbage())
			_properties.IsSkillUseHalfCost = true;
	}

	function onTurnEnd() {
		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}
});
