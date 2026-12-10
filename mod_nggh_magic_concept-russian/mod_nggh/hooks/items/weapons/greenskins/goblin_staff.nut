::Nggh_MagicConcept.HooksMod.hook("scripts/items/weapons/greenskins/goblin_staff", function(q) 
{
	q.create = @(__original) function()
	{
		__original();
		this.m.Categories = "Булава, Посох, Магический посох";
	}
	
});