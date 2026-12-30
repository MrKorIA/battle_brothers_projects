::include("mod_from_the_deep/config/config");
::include("mod_from_the_deep/config/zwerg");
::include("mod_from_the_deep/config/items");
::include("mod_from_the_deep/zwerg");
::includeFiles(::IO.enumerateFiles("mod_from_the_deep/hooks"));

::Hooks.registerJS("ui/mods/mod_from_the_deep/setup.js");
