::MSU.AI.addBehavior("RF_AncestralSummons", "RF.AncestralSummons", ::Const.AI.Behavior.Order.RaiseUndead, ::Const.AI.Behavior.Score.RaiseUndead);
::MSU.AI.addBehavior("RF_SanguineCurse", "RF.SanguineCurse", ::Const.AI.Behavior.Order.Hex, ::Const.AI.Behavior.Score.Hex);
::MSU.AI.addBehavior("RF_Bodyguard", "RF.Bodyguard", ::Const.AI.Behavior.Order.Protect, ::Const.AI.Behavior.Score.Protect);

::MSU.Table.merge(::Const.AI.Agent.ID, {
	RF_Draugr = "agent.rf_draugr",
	RF_DraugrBodyguard = "agent.rf_draugr.bodyguard"
});
