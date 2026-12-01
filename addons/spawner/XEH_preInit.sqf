#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

GVAR(registry) = [];             // server: [unit, home, areaId, role, anchor, flags]
GVAR(pending) = createHashMap;   // server: request id -> [time, pos, areaId]
GVAR(owners) = createHashMap;    // server: owner id -> [fps, count, time]
GVAR(capCache) = createHashMap;  // server: cell key -> [time, capacity]
GVAR(filters) = [];
GVAR(flagProviders) = [];
GVAR(kinds) = createHashMap;     // owner: spawn kind -> code
GVAR(queue) = [];                // owner: [kind, data]
GVAR(nextRequest) = 0;
GVAR(roundRobin) = 0;
GVAR(lastDespawn) = 0;
if (isNil QGVAR(active)) then { GVAR(active) = true };

ADDON = true;
