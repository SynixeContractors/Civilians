#include "script_component.hpp"

[QGVAR(levels), {
    params ["_key", "_level"];
    if (_level == 0) then {
        GVAR(levels) deleteAt _key;
    } else {
        GVAR(levels) set [_key, _level];
    };
}] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    if (isServer) then {
        [QGVAR(addHeat), { _this call FUNC(addHeat) }] call CBA_fnc_addEventHandler;
        [QGVAR(setHeat), { _this call FUNC(setHeat) }] call CBA_fnc_addEventHandler;
        addMissionEventHandler ["EntityKilled", { _this call FUNC(onEntityKilled) }];
        [FUNC(update), 15] call CBA_fnc_addPerFrameHandler;

        // Late joiners (HCs, Zeus) get the current levels
        addMissionEventHandler ["PlayerConnected", {
            params ["", "", "", "", "_owner"];
            {
                [QGVAR(levels), [_x, _y], _owner] call CBA_fnc_ownerEvent;
            } forEach GVAR(levels);
        }];
    };
}] call CBA_fnc_addEventHandler;
