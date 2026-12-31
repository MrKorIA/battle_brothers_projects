local function mergeUnique(_first, _second)
{
	local ret = [];
	foreach (item in _first)
	{
		if (ret.find(item) == null)
			ret.push(item);
	}
	foreach (item in _second)
	{
		if (ret.find(item) == null)
			ret.push(item);
	}
	return ret;
}

local function appendMissing(_target, _items)
{
	foreach (item in _items)
	{
		if (_target.find(item) == null)
			_target.push(item);
	}
	return _target;
}

local function defineConstArray(_table, _key, _items)
{
	if (!(_key in _table))
		_table[_key] <- clone _items;
	else
		appendMissing(_table[_key], _items);
	return _table[_key];
}

if (!("Faces" in ::Const))
	::Const.Faces <- {};
if (!("Bodies" in ::Const))
	::Const.Bodies <- {};
if (!("Hair" in ::Const))
	::Const.Hair <- {};
if (!("Beards" in ::Const))
	::Const.Beards <- {};
if (!("HairColors" in ::Const))
	::Const.HairColors <- {};
if (!("Strings" in ::Const))
	::Const.Strings <- {};

local heads = [
	"bust_head_001", "bust_head_002", "bust_head_003", "bust_head_004", "bust_head_005",
	"bust_head_006", "bust_head_007", "bust_head_008", "bust_head_009", "bust_head_010",
	"bust_head_011", "bust_head_012", "bust_head_013", "bust_head_014", "bust_head_015",
	"bust_head_016", "bust_head_017", "bust_head_018", "bust_head_019", "bust_head_020",
	"bust_head_021"
];
local bodies = [
	"bust_naked_body_001",
	"bust_naked_body_002",
	"bust_naked_body_003"
];

// Суффиксы без "hair_<color>_" и "beard_<color>_": ванильные human.nut и character_background.nut
// собирают полный brush как "hair_" + color + "_" + entry и "beard_" + color + "_" + entry.
local hairElite = ["21", "001", "004", "005"];
local hairCommon = ["02", "04", "05", "06", "08", "10", "13", "15",  "17", "18", "19", "20", "002", "003"];
local beardElite = ["002", "003", "004", "005", "006", "008", "009", "010"];
local beardCommon = ["03", "001", "007", "011", "012", "013", "014"];
local hairAll = mergeUnique(hairElite, hairCommon);
local beardAll = mergeUnique(beardElite, beardCommon);
local hairColors = ["black", "grey", "blonde", "brown", "red"];

defineConstArray(::Const.Faces, "Zwerg", heads);
defineConstArray(::Const.Bodies, "Zwerg", bodies);
defineConstArray(::Const.Hair, "ZwergCommon", hairCommon);
defineConstArray(::Const.Hair, "ZwergElite", hairElite);
defineConstArray(::Const.Hair, "ZwergAll", hairAll);
defineConstArray(::Const.Beards, "ZwergCommon", beardCommon);
defineConstArray(::Const.Beards, "ZwergElite", beardElite);
defineConstArray(::Const.Beards, "ZwergAll", beardAll);
defineConstArray(::Const.HairColors, "Zwerg", hairColors);


local commonNames = [
	"Гольдемар", "Лаурин", "Гибих", "Хайлинг", "Рюбецаль", "Кноблох", "Пингель", "Пумпе",
	"Мейцелин", "Эшенцельт", "Муггаштуц", "Эльберих", "Ходенмар", "Шильбунг", "Нибе",
	"Бюхунг", "Гюбих", "Зиннельс", "Батберан", "Вальберанд", "Гольдбемар", "Фергмэннхен", "Фергмёнх",
	"Бергмэннхен", "Унтерридише", "Вихте", "Бильвиц", "Хайнцельман", "Вихтельман", "Польтергайст",
	"Попанц", "Буцеман", "Татерман", "Румпельгайст", "Клабаутерман", "Пук", "Брауни", "Гюбих",
	"Шильбунг", "Нибе", "Бюхунг", "Эльберих", "Ходенмар", "Зиннельс", "Батберан", "Вальберанд",
	"Гольдбемар", "Фергмэннхен", "Фергмёнх", "Бергмэннхен"
];
local nobleNames = [
	"Гольдемар Кобольд", "Лаурин Железностоп", "Гибих Камнелом", "Хайлинг Златобород",
	"Рюбецаль Исполинский", "Эльберих Железный Кулак", "Альберих Молотобоец", "Шильбунг Громовержец",
	"Громбриндал", "Бюхунг Варр", "Гюбих Рунный Клык", "Зиннельс Стальной Лоб",
	"Вальберанд Белобород", "Фергмэннхен Рудный", "Бергмэннхен Рудный", "Вихте Подземный",
	"Хайнцельман Домовой", "Польтергайст Пук", "Румпельгайст Домовой", "Харгрим Домовой"
];
local spiderNames = [
	"МК-01 \'Гончая\'", "МК-02 \'Клещ\'", "МК-04 \'Жнец\'", "МК-06 \'Кусака\'",
	"МК-09 \'Стрекот\'", "МК-11 \'Цепень\'", "МК-14 \'Молотилка\'", "МК-17 \'Скосарь\'",
	"МК-21 \'Дробилка\'", "МК-25 \'Хватайка\'", "МК-30 \'Пилорез\'",
	"РЗ-03 \'Зубец\'", "РЗ-08 \'Оса\'", "РЗ-12 \'Жало\'", "РЗ-15 \'Сверло\'",
	"РЗ-19 \'Шип\'", "РЗ-23 \'Крюк\'", "РЗ-27 \'Тёрка\'", "РЗ-34 \'Клык\'",
	"РЗ-41 \'Иглохват\'",
	"СВ-05 \'Разведчик\'", "СВ-09 \'Соглядатай\'", "СВ-12 \'Шнырь\'",
	"СВ-20 \'Капкан\'", "СВ-24 \'Силок\'", "СВ-31 \'Засада\'", "СВ-38 \'Тень\'",
	"ПЛ-02 \'Пластун\'", "ПЛ-07 \'Ползун\'", "ПЛ-13 \'Шнырок\'", "ПЛ-18 \'Заползень\'",
	"ТХ-01 \'Тихоход\'", "ТХ-06 \'Шептун\'", "ТХ-10 \'Скрад\'"
];
local automatonNames = [
	"АТ-I \'Голиаф\'", "АТ-II \'Колосс\'", "АТ-III \'Бастион\'", "АТ-IV \'Твердыня\'",
	"АТ-V \'Молотобоец\'", "АТ-VI \'Стенолом\'", "АТ-VII \'Костолом\'",
	"БМ-101 \'Железнобок\'", "БМ-104 \'Громовержец\'", "БМ-107 \'Кузнец\'",
	"БМ-112 \'Наковальня\'", "БМ-118 \'Молот\'", "БМ-125 \'Горн\'",
	"РМ-01 \'Прототип\'", "РМ-02 \'Опытный\'", "РМ-05 \'Испытательный\'",
	"РМ-09 \'Сборный\'", "ТН-01 \'Тяжеловес\'", "ТН-08 \'Ломовик\'",
	"ОС-02 \'Осадный\'", "ОС-06 \'Таран\'", "ОС-11 \'Стенобит\'",
	"ГР-03 \'Громила\'", "ГР-07 \'Разрушитель\'", "ГР-12 \'Сокрушитель\'"
];

defineConstArray(::Const.Strings, "ZwergCommonNames", commonNames);
defineConstArray(::Const.Strings, "ZwergNobleNames", nobleNames);
defineConstArray(::Const.Strings, "ZwergSpiderNames", spiderNames);
defineConstArray(::Const.Strings, "ZwergAutomatonNames", automatonNames);

local forbiddenTraits = [
	"trait.dexterous",
	"trait.sure_footing",
	"trait.swift",
	"trait.tiny"
];
local hateMechanismsID = "trait.fd_hate_mechanisms";
local fearMechanismsID = "trait.fd_fear_mechanisms";
local hateMechanismsPath = "scripts/skills/traits/fd_hate_mechanisms_trait";
local fearMechanismsPath = "scripts/skills/traits/fd_fear_mechanisms_trait";

::FromTheDeep.Config.Zwerg <- {
	Appearance = {
		Heads = heads,
		Bodies = bodies,
		Hair = {
			Common = hairCommon,
			Elite = hairElite,
			All = hairAll
		},
		Beard = {
			Common = beardCommon,
			Elite = beardElite,
			All = beardAll
		},
		HairColors = hairColors
	},
	Names = {
		Common = ::Const.Strings.ZwergCommonNames,
		Noble = ::Const.Strings.ZwergNobleNames,
		Spider = ::Const.Strings.ZwergSpiderNames,
		Automaton = ::Const.Strings.ZwergAutomatonNames
	},
	PrototypeName = "РМ-01 \'Прототип\'",
	PrototypeFlag = "fd_prototype_granted",
	ForbiddenTraits = forbiddenTraits,
	Traits = {
		HateMechanisms = hateMechanismsID,
		FearMechanisms = fearMechanismsID,
		HateMechanismsPath = hateMechanismsPath,
		FearMechanismsPath = fearMechanismsPath
	}
};

foreach (pair in [[hateMechanismsID, hateMechanismsPath], [fearMechanismsID, fearMechanismsPath]])
{
	local exists = false;
	foreach (entry in ::Const.CharacterTraits)
	{
		if (entry[0] == pair[0])
		{
			exists = true;
			break;
		}
	}
	if (!exists)
		::Const.CharacterTraits.push(pair);
}
