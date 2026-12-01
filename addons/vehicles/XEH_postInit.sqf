#include "script_component.hpp"

["traffic", FUNC(trafficSpawn)] call EFUNC(spawner,registerKind);

[QGVAR(backUp), { _this call FUNC(backUp) }] call CBA_fnc_addEventHandler;
[QGVAR(getOut), { _this call FUNC(getOut) }] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    if (IS_CIV_HOST) then {
        [FUNC(speedLimits), 2] call CBA_fnc_addPerFrameHandler;
    };

    if (isServer) then {
        [QGVAR(touched), {
            params ["_vehicle"];
            private _spot = _vehicle getVariable [QPVAR(spot), ""];
            if (_spot != "") then {
                private _entry = GVAR(spots) get _spot;
                if (!isNil "_entry") then { _entry set [0, "touched"] };
            };
            _vehicle setVariable [QGVAR(touched), true];
        }] call CBA_fnc_addEventHandler;
        [QGVAR(trafficSpawned), {
            params ["_vehicle"];
            GVAR(trafficList) pushBack [_vehicle, CBA_missionTime];
            [QEVENT(trafficSpawned), [_vehicle, driver _vehicle]] call CBA_fnc_globalEvent;
        }] call CBA_fnc_addEventHandler;
        [QGVAR(spotState), {
            params ["_spot", "_state", ["_vehicle", objNull], ["_until", 0]];
            private _entry = GVAR(spots) getOrDefault [_spot, ["empty", "", objNull, 0], true];
            _entry set [0, _state];
            _entry set [2, _vehicle];
            _entry set [3, _until];
        }] call CBA_fnc_addEventHandler;
        if (GVAR(parked)) then { [FUNC(parkedPass), 4] call CBA_fnc_addPerFrameHandler };
        if (GVAR(traffic)) then { [FUNC(trafficPass), 4] call CBA_fnc_addPerFrameHandler };
    };

    if (hasInterface && {GVAR(theft)}) then {
        ["unit", {
            params ["_new", "_old"];
            if (!isNull _old) then { _old removeEventHandler ["GetInMan", _old getVariable [QGVAR(getInEH), -1]] };
            _new setVariable [QGVAR(getInEH), _new addEventHandler ["GetInMan", { _this call FUNC(onGetInMan) }]];
        }, true] call CBA_fnc_addPlayerEventHandler;
    };
}] call CBA_fnc_addEventHandler;
