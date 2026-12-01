#include "script_component.hpp"

// switchMove has local effect, so ambient animations are broadcast through this
[QGVAR(switchMove), {
    params ["_unit", "_anim"];
    if (isNull _unit) exitWith {};
    _unit switchMove _anim;
}] call CBA_fnc_addEventHandler;
