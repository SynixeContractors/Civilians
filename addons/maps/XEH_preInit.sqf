#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

// Created early so point modules can register before postInit
GVAR(points) = createHashMap;    // id -> record
GVAR(byCell) = createHashMap;    // cell key -> [ids]
GVAR(byType) = createHashMap;    // type -> [ids]
GVAR(cells) = createHashMap;     // cell key -> cell data
GVAR(claims) = createHashMap;    // id -> count (local to the civ owner)
GVAR(curatedTypes) = createHashMap;
GVAR(initialized) = false;

ADDON = true;
