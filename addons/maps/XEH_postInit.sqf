#include "script_component.hpp"

[QGVAR(addPoint), { _this call FUNC(addPoint) }] call CBA_fnc_addEventHandler;
[QGVAR(removePoint), { _this call FUNC(removePoint) }] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};
    call FUNC(init);
}] call CBA_fnc_addEventHandler;
