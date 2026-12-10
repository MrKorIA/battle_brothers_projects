this.legend_intensive_training_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create() {
		this.character_trait.create();
		this.m.ID = "trait.legend_intensive_training";
		this.m.Name = "Интенсивная подготовка";
		this.m.Icon = "ui/traits/IntensiveTrainingCompleted.png";
		this.m.Description = "Базовая подготовка завершена. Весь получаемый опыт увеличен на 5%.";
	}

	function onUpdate(_properties) {
		_properties.XPGainMult *= 1.05;
	}
});
