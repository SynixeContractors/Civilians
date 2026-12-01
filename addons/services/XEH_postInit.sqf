#include "script_component.hpp"

["service", FUNC(spawnResponse)] call EFUNC(spawner,registerKind);

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled) || {!isServer}) exitWith {};

    [QGVAR(request), { _this call FUNC(request) }] call CBA_fnc_addEventHandler;
    addMissionEventHandler ["EntityKilled", { _this call FUNC(onEntityKilled) }];
    addMissionEventHandler ["BuildingChanged", { _this call FUNC(onBuildingChanged) }];

    // Police respond to theft, rising tension in towns and protests
    [QEVENT(vehicleStolen), {
        params ["_vehicle"];
        ["police", getPosATL _vehicle] call FUNC(request);
    }] call CBA_fnc_addEventHandler;
    [QEVENT(heatLevelChanged), {
        params ["", "_old", "_new", "_pos"];
        if (_new == 1 && {_old == 0} && {([_pos] call EFUNC(common,urbanLevel)) > 0}) then {
            ["police", _pos] call FUNC(request);
        };
    }] call CBA_fnc_addEventHandler;
    [QEVENT(protestStarted), {
        params ["", "_pos"];
        ["police", _pos getPos [30, random 360]] call FUNC(request);
    }] call CBA_fnc_addEventHandler;
    ["ace_unconscious", {
        params ["_unit", "_state"];
        if (_state && {IS_MANAGED(_unit)}) then { ["ems", getPosATL _unit] call FUNC(request) };
    }] call CBA_fnc_addEventHandler;

    [FUNC(pass), 10] call CBA_fnc_addPerFrameHandler;
}] call CBA_fnc_addEventHandler;
