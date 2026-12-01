#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

GVAR(cells) = createHashMap;     // server: key -> [heat, time, casualties, casualtyTime]
GVAR(levels) = createHashMap;    // everywhere: key -> level (only non zero)
GVAR(sideKills) = createHashMap; // server: side string -> civilians killed

ADDON = true;
