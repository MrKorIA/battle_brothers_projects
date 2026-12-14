::ReforgedLite.getTooltipSetting <- function( _id )
{
	return this.Mod.ModSettings.getSetting(_id).getValue();
}

local page = ::ReforgedLite.Mod.ModSettings.addPage("Tooltips", "Подсказки");
page.addTitle("Tooltips_Title_General", "Общие");
page.addBooleanSetting("NestedTooltips_LinkifySkills", true, "Автоматические ссылки в описаниях", "Добавлять вложенные ссылки на известные игровые термины в описания навыков ванильной игры и поддерживаемых модов.");
page.addBooleanSetting("TacticalTooltip_ActorEffectLinks", true, "Ссылки на эффекты персонажа", "Превращать названия эффектов в тактическом тултипе персонажа во вложенные ссылки.");
page.addBooleanSetting("Contracts_ExtendedTooltip", true, "Расширенные тултипы контрактов", "Показывать маршрут, срок, оплату, сложность и связанную ситуацию в тултипе контракта, а также включать фокус на целях активного контракта.");
page.addBooleanSetting("Contracts_LastVisitInfo", true, "Сведения о последнем посещении", "Показывать в тултипе поселения замеченные при последнем посещении ситуации и контракты.");
page.addBooleanSetting("Contracts_KnownContracts", true, "Известные контракты у целей", "Показывать в тултипах локаций и отрядов известные контракты, связанные с ними.");
page.addBooleanSetting("Events_NestedTooltips", true, "Ссылки в событиях и интерфейсах", "Добавлять вложенные ссылки на персонажей, предметы, навыки, фракции и поселения в сцены событий и контрактов, а также на связанные портреты и баннеры.");
page.addBooleanSetting("Events_DetailedActorTooltip", true, "Подробный тултип персонажа в событиях", "Показывать характеристики, черты, эффекты, навыки и снаряжение братьев при наведении на их портреты и имена в событиях.");
page.addBooleanSetting("Items_ShowCraftingRecipes", true, "Рецепты в тултипах предметов", "Показывать предметы, которые можно создать с использованием выбранного компонента. Подхватываются рецепты ванильной игры и модов, зарегистрированные в менеджере крафта.");

page.addDivider("Tooltips_Divider_Character");
page.addTitle("Tooltips_Title_CharacterScreen", "Экран персонажа");
page.addBooleanSetting("CharacterScreen_ImprovedDescriptions", true, "Улучшенные описания характеристик", "Добавлять ссылки и пояснения в описания опыта, уровня, решимости и ограничения защиты.");
page.addBooleanSetting("CharacterScreen_ShowBaseAttributeValues", true, "База и модификатор характеристик", "Показывать базовое значение и общий модификатор в тултипах характеристик выбранного персонажа.");
page.addBooleanSetting("CharacterScreen_ShowPotentialOnBars", true, "Ожидаемые значения на полосах", "Показывать на полосах характеристик ожидаемое среднее значение на целевом уровне с учётом текущих модификаторов. Во время повышения уровня прогноз учитывает фактически выбранный бросок.");
page.addBooleanSetting("CharacterScreen_ShowRollEvaluation", true, "Оценка бросков при повышении", "Показывать иконку, если выпавший прирост выше или ниже среднего для текущего количества звёзд таланта.");
page.addBooleanSetting("CharacterScreen_ShowBackgroundProperties", true, "Дополнительные свойства предыстории", "Показывать отношение к насилию, боевой опыт и социальное происхождение в тултипе предыстории.");
page.addBooleanSetting("CharacterScreen_ShowAttributeProjection", true, "Показать прогноз характеристик", "В тултипе предыстории показывать прогнозируемые значения характеристик на уровне " + ::Const.XP.MaxLevelWithPerkpoints + " с учётом черт и постоянных травм.");
page.addBooleanSetting("CharacterScreen_ShowBaseAttributeRangesHiring", true, "Диапазоны характеристик при найме", "Показывать минимальный и максимальный диапазоны базовых характеристик предыстории во время найма.");
page.addEnumSetting("CharacterScreen_ShowBaseAttributeRangesRegular", "Only New Recruits", ["Always", "Only New Recruits", "Never"], "Диапазоны характеристик в отряде", "Always — всегда; Only New Recruits — только до первого распределения повышения уровня; Never — не показывать.");

page.addDivider("Tooltips_Divider_Tactical");
page.addTitle("Tooltips_Title_Tactical", "Бой");
page.addBooleanSetting("TacticalTooltip_ActorPerks", true, "Навыки персонажа", "Показывать перки и расовые навыки в тактическом тултипе персонажа со вложенными ссылками.");
page.addBooleanSetting("TacticalTooltip_HitFactorValues", true, "Числа в факторах попадания", "Показывать числовые бонусы умения, высоты и окружения в списке факторов попадания.");
page.addBooleanSetting("TacticalTooltip_HeadshotInfo", true, "Информация о попадании в голову", "Показывать шанс попадания в голову и соответствующий множитель урона.");
page.addBooleanSetting("TacticalTooltip_IgnoreShield", true, "Игнорирование щита", "Показывать величину защиты щита, игнорируемую атакой.");
page.addBooleanSetting("TacticalTooltip_MoveWarningsToEnd", true, "Предупреждения в конце тултипа", "Переносить предупреждения о невозможности применить эффект в конец тултипа умения.");
