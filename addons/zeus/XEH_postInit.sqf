#include "script_component.hpp"

[QGVAR(makeInformant), { _this call FUNC(makeInformant) }] call CBA_fnc_addEventHandler;

if (isServer) then {
    // Timed map points (Zeus points of interest) are removed by the server
    [QGVAR(removePointLater), {
        params ["_id", "_delay"];
        [{ [_this] call EFUNC(maps,removePointGlobal) }, _id, _delay] call CBA_fnc_waitAndExecute;
    }] call CBA_fnc_addEventHandler;
};

["CBA_settingsInitialized", {
    if (!hasInterface) exitWith {};
    call FUNC(registerModules);
}] call CBA_fnc_addEventHandler;
