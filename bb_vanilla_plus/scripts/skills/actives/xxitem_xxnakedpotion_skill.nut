this.xxitem_xxnakedpotion_skill <- this.inherit("scripts/skills/skill", {
	m = {	},
	function create()
	{
		this.m.ID = "effects.xxitem_xxnakedpotion_skill";
		this.m.Name = "Nudist";
		this.m.Description = "Cannot wear helmet or armor.";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Icon = "ui/backgrounds/background_64.png";
		this.m.IsActive = false;
		this.m.IsStacking = false;
	}

	function onAdded()
	{
		local items = this.getContainer().getActor().getItems();
		items.getData()[this.Const.ItemSlot.Head][0] = -1;
		items.getData()[this.Const.ItemSlot.Body][0] = -1;
	}

});

