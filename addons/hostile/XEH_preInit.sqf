#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

if (isNil QGVAR(protests)) then { GVAR(protests) = [] }; // [id, pos, radius, size, intensity, endTime, dir, state]
GVAR(nextProtest) = 0;

ADDON = true;
