#include "script_component.hpp"

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    if (isServer) then { [FUNC(publishStats), 5] call CBA_fnc_addPerFrameHandler };
    if (!hasInterface) exitWith {};

    // Zeus debug text above nearby civilians
    addMissionEventHandler ["Draw3D", { call FUNC(draw3D) }];

    // Main map
    [{ !isNull ((findDisplay 12) displayCtrl 51) }, {
        ((findDisplay 12) displayCtrl 51) ctrlAddEventHandler ["Draw", { [_this select 0, false] call FUNC(draw) }];
    }] call CBA_fnc_waitUntilAndExecute;

    // Zeus map, every time it opens
    ["zen_curatorDisplayLoaded", {
        params ["_display"];
        (_display displayCtrl 50) ctrlAddEventHandler ["Draw", { [_this select 0, true] call FUNC(draw) }];
    }] call CBA_fnc_addEventHandler;
}] call CBA_fnc_addEventHandler;
