#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"
#include "initSettings.inc.sqf"

if (isNil QGVAR(list)) then { GVAR(list) = [] };
GVAR(nextId) = 0;

ADDON = true;
