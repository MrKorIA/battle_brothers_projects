::TheSkaven.HooksMod.hook("scripts/skills/racial/trickster_god_racial", function(q) {
	q.create = @(__original) function()
	{
		__original();
		this.m.Name = "Варп-регенерация";
		this.m.Description = "Варп-энергия заращивает полученные раны. В начале каждого хода восстанавливает 6% от максимального количества ОЗ.";
		this.m.IconMini = "status_effect_79_mini";
		this.m.IsHidden = false;
	}
});
