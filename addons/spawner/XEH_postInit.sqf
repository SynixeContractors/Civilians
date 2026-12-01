#include "script_component.hpp"

["civ", FUNC(ownerSpawn)] call FUNC(registerKind);

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    if (IS_CIV_HOST) then {
        [QGVAR(spawn), {
            params ["_kind", "_data"];
            GVAR(queue) pushBack [_kind, _data];
        }] call CBA_fnc_addEventHandler;
        [FUNC(ownerQueue), 0] call CBA_fnc_addPerFrameHandler;

        // Tell the server how busy this machine is
        [{
            [QGVAR(ownerStats), [clientOwner, diag_fps, count EGVAR(brain,civs)]] call CBA_fnc_serverEvent;
        }, 10] call CBA_fnc_addPerFrameHandler;
        [QGVAR(ownerStats), [clientOwner, diag_fps, 0]] call CBA_fnc_serverEvent;
    };

    if (isServer) then {
        [QGVAR(ownerStats), {
            params ["_owner", "_fps", "_count"];
            GVAR(owners) set [_owner, [_fps, _count, CBA_missionTime]];
        }] call CBA_fnc_addEventHandler;
        [QGVAR(spawned), { _this call FUNC(onSpawned) }] call CBA_fnc_addEventHandler;
        [QGVAR(setEnabled), { _this call FUNC(setEnabled) }] call CBA_fnc_addEventHandler;
        [QGVAR(spawnRequest), { _this call FUNC(spawn) }] call CBA_fnc_addEventHandler;
        [FUNC(director), 1 / GVAR(spawnRate)] call CBA_fnc_addPerFrameHandler;
        INFO("Civilian director started");
    };
}] call CBA_fnc_addEventHandler;
