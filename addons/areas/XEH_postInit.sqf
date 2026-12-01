#include "script_component.hpp"

if (isServer) then {
    [QGVAR(add), { _this call FUNC(add) }] call CBA_fnc_addEventHandler;
    [QGVAR(addExclusion), { _this call FUNC(addExclusion) }] call CBA_fnc_addEventHandler;
    [QGVAR(remove), { _this call FUNC(remove) }] call CBA_fnc_addEventHandler;
    [QGVAR(clear), { call FUNC(clear) }] call CBA_fnc_addEventHandler;
};
