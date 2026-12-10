this.legend_ijirok_armor <- this.inherit("scripts/items/armor_upgrades/armor_upgrade", {
	m = {},
	function create()
	{
		this.armor_upgrade.create();
		this.m.ID = "armor_upgrade.legend_ijirok_armor";
		this.m.Name = "Доспех Иджирока";
		this.m.Description = "Этот варварский доспех, некогда разбитый в битве, был омыт кровью легендарного Иджирока. Непостижимые силы вновь сделали его целым и так же будут залечивать любые раны его владельца.";
		this.m.ArmorDescription = "Включает варварский доспех, омытый кровью легендарного Иджирока.";
		this.m.Variant = 101;
		this.updateVariant();
		this.m.ImpactSound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.InventorySound = this.Const.Sound.ArmorHalfplateImpact;
		this.m.Value = 20000;
		this.m.ConditionModifier = 220;
		this.m.StaminaModifier = 20;
		this.m.ItemType = this.m.ItemType | this.Const.Items.ItemType.Legendary;
	}

	function updateVariant()
	{
		this.m.SpriteBack = "bust_body_98";
		this.m.SpriteDamagedBack = "bust_body_98_damaged";
		this.m.SpriteCorpseBack = "bust_body_98_dead";
		this.m.Icon = "armor/icon_body_armor_98.png";
		this.m.IconLarge = "armor/inventory_body_armor_98.png";
		this.m.OverlayIcon = "armor/icon_body_armor_98.png";
		this.m.OverlayIconLarge = "armor/inventory_body_armor_98.png";
	}

	function getTooltip()
	{
		local result = this.armor_upgrade.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/health.png",
			text = "Восстанавливает [color=%positive%]10[/color] здоровья владельца каждый ход"
		});
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/health.png",
			text = "Восстанавливает [color=%positive%]10[/color] здоровья владельца каждый ход"
		});
	}

	function onCombatFinished()
	{
		if (::MSU.isNull(this.getContainer()))
			return;

		local actor = this.getContainer().getActor();

		if (::MSU.isNull(actor))
			return;

		if (actor.isAlive() && !actor.isDying()) {
			actor.setHitpoints(actor.getHitpointsMax());
			actor.setDirty(true);
		}
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		local healthMissing = actor.getHitpointsMax() - actor.getHitpoints();
		local healthAdded = this.Math.min(healthMissing, 10);

		if (healthAdded <= 0)
		{
			return;
		}

		actor.setHitpoints(actor.getHitpoints() + healthAdded);
		actor.setDirty(true);

		if (!actor.isHiddenToPlayer())
		{
			this.Tactical.spawnIconEffect("status_effect_79", actor.getTile(), this.Const.Tactical.Settings.SkillIconOffsetX, this.Const.Tactical.Settings.SkillIconOffsetY, this.Const.Tactical.Settings.SkillIconScale, this.Const.Tactical.Settings.SkillIconFadeInDuration, this.Const.Tactical.Settings.SkillIconStayDuration, this.Const.Tactical.Settings.SkillIconFadeOutDuration, this.Const.Tactical.Settings.SkillIconMovement);
			this.Sound.play("sounds/enemies/unhold_regenerate_01.wav", this.Const.Sound.Volume.RacialEffect * 1.25, actor.getPos());
			this.Tactical.EventLog.log(this.Const.UI.getColorizedEntityName(actor) + " восстанавливает " + healthAdded + " ед. здоровья");
		}
	}

});
