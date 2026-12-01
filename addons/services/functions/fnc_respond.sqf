#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: emergency response. Drive to the scene, work it, drive away.
 * Uses the state's "incident" HashMap (id, service, pos, vehicle, workTime, workRadius, anims).
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 *
 * Return Value:
 * Delay / can <NUMBER|BOOL>
 *
 * Public: No
 */

params ["_state", "_mode"];

private _unit = _state get "unit";
private _data = _state get "actData";
private _incident = _state getOrDefault ["incident", createHashMap];
private _vehicle = _incident getOrDefault ["vehicle", objNull];
private _target = _incident getOrDefault ["pos", getPosATL _unit];

private _fnc_crew = { (crew _vehicle) select { IS_MANAGED(_x) } };

switch (_mode) do {
    case "can": { _incident isNotEqualTo createHashMap };
    case "start": {
        private _phase = switch (true) do {
            case (_incident getOrDefault ["done", false]): { "return" };
            case (!isNull objectParent _unit): { "travel" };
            default { "work" };
        };
        _data set ["phase", _phase];
        if (_phase == "travel" && {driver _vehicle == _unit}) then {
            // Pull up on the road nearest the scene
            private _road = [_target, 150] call EFUNC(vehicles,nearestRoad);
            private _stop = if (isNull _road) then { _target } else { getPosATL _road };
            [_unit, _stop, "FULL", 25] call EFUNC(vehicles,driveTo);
            _data set ["travelPos", getPosATL _vehicle];
            _data set ["travelCheck", CBA_missionTime + 20];
        };
        1
    };
    case "tick": {
        switch (_data get "phase") do {
            case "travel": {
                if (isNull objectParent _unit) exitWith { _data set ["phase", "work"]; 1 };
                if (driver _vehicle != _unit) exitWith { 2 };
                // Not moving: send it again rather than sit at the station
                if (CBA_missionTime > (_data getOrDefault ["travelCheck", 1e9])) then {
                    if ((_vehicle distance2D (_data get "travelPos")) < 10) then {
                        private _road = [_target, 150] call EFUNC(vehicles,nearestRoad);
                        [_unit, [getPosATL _road, _target] select (isNull _road), "FULL", 25] call EFUNC(vehicles,driveTo);
                    };
                    _data set ["travelPos", getPosATL _vehicle];
                    _data set ["travelCheck", CBA_missionTime + 20];
                };
                if ((_vehicle distance2D _target) < 35 || {!canMove _vehicle} || {CBA_missionTime - (_state get "actStart") > 480}) then {
                    _vehicle limitSpeed 0;
                    {
                        unassignVehicle _x;
                        [_x] orderGetIn false;
                        _x action ["GetOut", _vehicle];
                    } forEach call _fnc_crew;
                    _vehicle limitSpeed -1;
                    [QEVENT(responseArrived), [_incident get "service", _vehicle, _target]] call CBA_fnc_globalEvent;
                };
                2
            };
            case "work": {
                if !(_data getOrDefault ["moving", false]) exitWith {
                    private _spot = _target getPos [random (_incident get "workRadius") max 1, random 360];
                    [_state, _spot, "run"] call EFUNC(brain,move);
                    _data set ["moving", true];
                    2
                };
                if !(_data getOrDefault ["working", false]) exitWith {
                    if ([_state, 2, 120] call EFUNC(brain,arrived)) then {
                        doStop _unit;
                        _unit forceSpeed -1;
                        _unit setDir (_unit getDir _target);
                        [_unit, selectRandom (_incident get "anims")] call EFUNC(common,playAnim);
                        _data set ["working", true];
                        _data set ["until", CBA_missionTime + random (_incident get "workTime")];
                    };
                    2
                };
                if (CBA_missionTime > (_data get "until")) then {
                    _incident set ["done", true];
                    _data set ["phase", "return"];
                };
                5
            };
            case "return": {
                if (isNull _vehicle || {!alive _vehicle} || {!canMove _vehicle}) exitWith {
                    _state set ["preferLeave", true];
                    _state set ["forcedActivity", "leave"];
                    -1
                };
                if (isNull objectParent _unit) then {
                    if ((_unit distance _vehicle) < 6) then {
                        if (isNull driver _vehicle && {_unit == (_incident getOrDefault ["driverUnit", _unit])}) then { _unit moveInDriver _vehicle } else { _unit moveInAny _vehicle };
                    } else {
                        if ([_state, 4, 90] call EFUNC(brain,arrived) || {(_data getOrDefault ["toVehicle", false]) isEqualTo false}) then {
                            [_state, getPosATL _vehicle, "walk"] call EFUNC(brain,move);
                            _data set ["toVehicle", true];
                        };
                    };
                    2
                } else {
                    if (driver _vehicle != _unit) exitWith { 3 };
                    // Wait for the crew, then leave the scene
                    private _waiting = (allUnits select { IS_MANAGED(_x) && {(([_x] call EFUNC(brain,getState)) getOrDefault ["incident", createHashMap]) isEqualTo _incident} && {isNull objectParent _x} && {alive _x} });
                    if (_waiting isEqualTo [] || {CBA_missionTime - (_data getOrDefault ["waitStart", CBA_missionTime]) > 90}) then {
                        _vehicle setVariable [QGVAR(done), true, true];
                        _vehicle animateSource ["Beacons", 0, true];
                        private _away = [_vehicle, 1500, 3000] call EFUNC(vehicles,reachablePos);
                        if (_away isNotEqualTo []) then { [_unit, _away] call EFUNC(vehicles,driveTo) };
                        _data set ["phase", "away"];
                        [QEVENT(responseEnded), [_incident get "service", _vehicle]] call CBA_fnc_globalEvent;
                    };
                    if (isNil {_data get "waitStart"}) then { _data set ["waitStart", CBA_missionTime] };
                    3
                };
            };
            default { 15 };
        };
    };
    case "end": {};
};
