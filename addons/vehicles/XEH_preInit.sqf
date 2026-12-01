#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

GVAR(spots) = createHashMap;   // server: park point id -> [state, class, vehicle, until]
GVAR(scanned) = createHashMap; // server: cells scanned for parking
GVAR(trafficList) = [];        // server: [vehicle, spawnTime]
GVAR(nextTraffic) = 0;

ADDON = true;
