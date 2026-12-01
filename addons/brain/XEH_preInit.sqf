#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

GVAR(civs) = [];               // [[unit, id], ...] civilians simulated on this machine
GVAR(states) = createHashMap;  // id -> state
GVAR(nextId) = 0;
GVAR(index) = 0;
GVAR(pfh) = -1;
GVAR(hooks) = [];              // code run on every think, [state] call
GVAR(activities) = createHashMap;
GVAR(reactions) = createHashMap;
GVAR(heatReports) = createHashMap;

ADDON = true;
