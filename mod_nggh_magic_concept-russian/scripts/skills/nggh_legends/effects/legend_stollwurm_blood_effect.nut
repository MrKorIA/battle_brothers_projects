this.legend_stollwurm_blood_effect <- this.inherit("scripts/skills/skill", {
	m = { TurnsLeft = 3 },
	function create() {
		this.m.ID = "effects.legend_stollwurm_blood";
		this.m.Name = "Кровь штольвурма";
		this.m.Description = "Персонаж становится почти неуязвимым.";
		this.m.Icon = "ui/perks/perk_30.png";
		this.m.IconMini = "perk_30_mini";
		this.m.Overlay = "perk_30";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsActive = false;
		this.m.IsRemovedAfterBattle = true;
	}

	function getTooltip() {
		return [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 6, type = "text", icon = "ui/icons/special.png", text = "Получает [color=" + ::Const.UI.Color.PositiveValue + "]50%[/color] урона" },
			{ id = 6, type = "text", icon = "ui/icons/special.png", text = "Невосприимчивость к оглушению" },
			{ id = 6, type = "text", icon = "ui/icons/special.png", text = "Невосприимчивость к отбрасыванию и захватам" }
		];
	}

	function onUpdate(_properties) {
		_properties.DamageReceivedTotalMult *= 0.5;
		_properties.IsImmuneToStun = true;
		_properties.IsImmuneToKnockBackAndGrab = true;
		_properties.TargetAttractionMult *= 0.5;
	}

	function onTurnEnd() {
		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}
});
