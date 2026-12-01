#include "script_component.hpp"

// These run wherever the civilian is local
[QGVAR(adopt), { _this call FUNC(adopt) }] call CBA_fnc_addEventHandler;
[QGVAR(react), { _this call FUNC(react) }] call CBA_fnc_addEventHandler;
[QGVAR(command), { _this call FUNC(command) }] call CBA_fnc_addEventHandler;
[QGVAR(addFear), { _this call FUNC(addFear) }] call CBA_fnc_addEventHandler;
[QGVAR(doActivity), { _this call FUNC(doActivity) }] call CBA_fnc_addEventHandler;

// ACE civilian interactions
["ace_interaction_sendAway", {
    params ["_unit", "_pos"];
    if (local _unit && {IS_MANAGED(_unit)}) then { [_unit, "sentAway", [_pos]] call FUNC(react) };
}] call CBA_fnc_addEventHandler;
["ace_interaction_getDown", {
    params ["_unit"];
    if (local _unit && {IS_MANAGED(_unit)}) then { [_unit, "getDown", []] call FUNC(react) };
}] call CBA_fnc_addEventHandler;
