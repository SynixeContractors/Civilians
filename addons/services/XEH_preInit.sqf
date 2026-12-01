#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

GVAR(incidents) = [];             // server: [id, service, pos, time, state]
GVAR(recent) = createHashMap;     // server: service + cell -> time of last response
GVAR(nextIncident) = 0;

ADDON = true;
