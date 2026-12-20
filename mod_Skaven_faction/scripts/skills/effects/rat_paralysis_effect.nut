this.rat_paralysis_effect <- this.inherit("scripts/skills/effects/stunned_effect", {
	m = {
		TurnsLeft = 1
	},
	function create()
	{
		this.stunned_effect.create();
		this.m.Name = "Парализован";
	}

	function getDescription()
	{
		return "Варп-энергия сковала тело этого персонажа. Он не может действовать в течение [color=" + this.Const.UI.Color.NegativeValue + "]" + this.m.TurnsLeft + "[/color] ход(а,ов).";
	}

});
