::include("mod_from_the_deep/config/config");
::includeFiles(::IO.enumerateFiles("mod_from_the_deep/hooks"));

::Hooks.registerJS("ui/mods/mod_from_the_deep/setup.js");
