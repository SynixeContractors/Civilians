#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: drive. Traffic drivers drive to their destination (through or to park).
 * Residents walk to a car parked near home and drive away.
 * State keys: driveDest, driveMode ("through", "park", "away"), driveSpot.
 *
 * A waypoint at or near the vehicle completes at once, which left traffic sitting
 * still. Waypoints are always placed well ahead, and a watchdog re-routes a driver
 * who has not moved for a while, then gives up.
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

private _fnc_parkedCar = {
    private _home = _state get "home";
    private _center = [getPosATL _unit, getPosATL _home] select !isNull _home;
    private _cars = (nearestObjects [_center, ["Car"], 60]) select {
        _x getVariable [QPVAR(parked), false]
        && {alive _x} && {canMove _x} && {crew _x isEqualTo []}
        && {locked _x < 2}
        && {!(_x getVariable [QGVAR(claimed), false])}
    };
    [objNull, _cars select 0] select (_cars isNotEqualTo [])
};

private _fnc_go = {
    private _vehicle = objectParent _unit;
    private _dest = _state get "driveDest";
    if ((_vehicle distance2D _dest) < 150 || {!([_vehicle, _dest] call FUNC(isReachableByRoad))}) then {
        // Only roads this vehicle can reach: never another island, never where it already is
        _dest = [_vehicle, 300, 1500] call FUNC(reachablePos);
    };
    if (_dest isEqualTo []) exitWith { _data set ["giveUp", true] };
    _state set ["driveDest", _dest];

    [_unit, _dest] call FUNC(driveTo);
    _vehicle setVariable [QPVAR(civVehicle), true, true];
    _data set ["phase", "drive"];
    _data set ["goTime", CBA_missionTime];
    _data set ["goPos", getPosATL _vehicle];
};

switch (_mode) do {
    case "can": {
        private _vehicle = objectParent _unit;
        (!isNull _vehicle && {driver _vehicle == _unit}) || {isNull _vehicle && {!isNull (call _fnc_parkedCar)}}
    };
    case "start": {
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle) exitWith {
            if (isNil {_state get "driveDest"}) then {
                _state set ["driveDest", (getPosATL _vehicle) getPos [1500 + random 1500, random 360]];
                _state set ["driveMode", "away"];
            };
            call _fnc_go;
            2
        };
        private _car = call _fnc_parkedCar;
        if (isNull _car) exitWith { -1 };
        _car setVariable [QGVAR(claimed), true, true];
        _data set ["car", _car];
        [_state, getPosATL _car, "walk"] call EFUNC(brain,move);
        _data set ["phase", "toCar"];
        2
    };
    case "tick": {
        private _vehicle = objectParent _unit;
        switch (_data get "phase") do {
            case "toCar": {
                private _car = _data get "car";
                if (isNull _car || {!alive _car} || {crew _car isNotEqualTo []}) exitWith { -1 };
                if ((_unit distance _car) < 5) then {
                    _unit moveInDriver _car;
                    private _spot = _car getVariable [QPVAR(spot), ""];
                    [QGVAR(spotState), [_spot, "away", objNull, CBA_missionTime + 1200 + random 2400]] call CBA_fnc_serverEvent;
                    [QGVAR(trafficSpawned), [_car]] call CBA_fnc_serverEvent;
                    _car setVariable [QPVAR(parked), false, true];
                    _state set ["driveDest", (getPosATL _car) getPos [1500 + random 1500, random 360]];
                    _state set ["driveMode", "away"];
                    call _fnc_go;
                } else {
                    if ([_state, 3, 90] call EFUNC(brain,arrived)) then { _unit doMove getPosATL _car };
                };
                2
            };
            case "drive": {
                if (isNull _vehicle) exitWith { -1 };
                if (_data getOrDefault ["giveUp", false]) exitWith {
                    // Could not make progress after several re-routes: stop and walk off
                    doStop _unit;
                    _unit forceSpeed -1;
                    _state set ["preferLeave", true];
                    -1
                };
                if (!alive _vehicle || {!canMove _vehicle} || {fuel _vehicle <= 0}) exitWith {
                    // Broken down: get out and walk off
                    { if (IS_MANAGED(_x)) then { unassignVehicle _x; [_x] orderGetIn false; moveOut _x } } forEach crew _vehicle;
                    _state set ["preferLeave", true];
                    -1
                };

                // Low on fuel: stop at the nearest gas station, once per trip
                if (
                    GVAR(refuel)
                    && {fuel _vehicle < GVAR(refuelBelow)}
                    && {!(_data getOrDefault ["refuelled", false])}
                    && {CBA_missionTime >= (_vehicle getVariable [QEGVAR(brain,fleeing), 0])}
                ) exitWith {
                    private _station = [_vehicle] call FUNC(nearestFuelStation);
                    _data set ["refuelled", true];
                    if (_station isEqualTo []) exitWith { 3 };
                    _data set ["fuelDest", _station];
                    _data set ["resumeDest", _state get "driveDest"];
                    _data set ["phase", "toFuel"];
                    _data set ["fuelStart", CBA_missionTime];
                    [_unit, _station] call FUNC(driveTo);
                    3
                };
                // Watchdog: no progress for 30 seconds means re-route, three times in a row gives up
                if (CBA_missionTime - (_data getOrDefault ["goTime", 0]) > 30) then {
                    if ((getPosATL _vehicle) distance2D (_data getOrDefault ["goPos", [0, 0, 0]]) < 20) then {
                        _data set ["stuck", (_data getOrDefault ["stuck", 0]) + 1];
                        INFO_2("traffic driver %1 stuck, attempt %2",_unit,_data get "stuck");
                        if ((_data get "stuck") >= 3) then {
                            _data set ["giveUp", true];
                        } else {
                            _state set ["driveDest", (getPosATL _vehicle) getPos [700, random 360]];
                            _state set ["driveMode", "through"];
                            call _fnc_go;
                        };
                    } else {
                        _data set ["stuck", 0];
                    };
                    _data set ["goTime", CBA_missionTime];
                    _data set ["goPos", getPosATL _vehicle];
                };

                private _dest = _state get "driveDest";
                if ((_vehicle distance2D _dest) < 40) then {
                    if ((_state get "driveMode") == "park") then {
                        _data set ["phase", "park"];
                        _unit doMove _dest;
                        _vehicle limitSpeed 15;
                    } else {
                        // Keep going somewhere else until the server removes the car out of sight
                        _state set ["driveDest", (getPosATL _vehicle) getPos [1000 + random 1500, getDir _vehicle + random [-60, 0, 60]]];
                        call _fnc_go;
                    };
                };
                3
            };
            case "park": {
                if (isNull _vehicle) exitWith { -1 };
                private _spot = _state getOrDefault ["driveSpot", ""];
                private _point = [_spot] call EFUNC(maps,getPoint);
                private _dest = _state get "driveDest";
                if ((_vehicle distance2D _dest) < 8 && {speed _vehicle < 8} || {CBA_missionTime - (_state get "actStart") > 300}) exitWith {
                    // Settle into the space and get out
                    if (_point isNotEqualTo [] && {(_vehicle distance2D _dest) < 10}) then {
                        _vehicle setVelocity [0, 0, 0];
                        _vehicle setDir (_point select 2);
                        _vehicle setPosATL (_point select 1);
                    };
                    _vehicle setVariable [QPVAR(parked), true, true];
                    _vehicle setVariable [QPVAR(spot), _spot, true];
                    [QGVAR(spotState), [_spot, "car", _vehicle]] call CBA_fnc_serverEvent;
                    {
                        if (IS_MANAGED(_x)) then {
                            unassignVehicle _x;
                            [_x] orderGetIn false;
                            moveOut _x;
                            private _other = [_x] call EFUNC(brain,getState);
                            if (_other isNotEqualTo createHashMap) then {
                                _other set ["role", ["Pedestrian"] call EFUNC(common,getRole)];
                                _other set ["roleName", "Pedestrian"];
                            };
                        };
                    } forEach crew _vehicle;
                    -1
                };
                2
            };
            case "toFuel": {
                if (isNull _vehicle || {!alive _vehicle} || {!canMove _vehicle}) exitWith { -1 };
                private _station = _data get "fuelDest";
                // Blocked, or panicking: forget the gas station and carry on
                if (
                    CBA_missionTime - (_data get "fuelStart") > 180
                    || {CBA_missionTime < (_vehicle getVariable [QEGVAR(brain,fleeing), 0])}
                ) exitWith {
                    _state set ["driveDest", _data get "resumeDest"];
                    call _fnc_go;
                    3
                };
                if ((_vehicle distance2D _station) < 12 && {speed _vehicle < 5}) exitWith {
                    doStop _unit;
                    _vehicle engineOn false;
                    _data set ["phase", "fuelling"];
                    _data set ["fuelEnd", CBA_missionTime + 20 + random 20];
                    3
                };
                if ((_vehicle distance2D _station) < 60) then { _unit doMove _station };
                3
            };
            case "fuelling": {
                if (isNull _vehicle || {!alive _vehicle}) exitWith { -1 };
                if (CBA_missionTime < (_data get "fuelEnd")) exitWith { 3 };
                _vehicle setFuel (0.8 + random 0.2);
                _state set ["driveDest", _data get "resumeDest"];
                call _fnc_go;
                3
            };
            default { -1 };
        };
    };
    case "end": {
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle && {CBA_missionTime < (_vehicle getVariable [QEGVAR(brain,fleeing), 0])}) then {
            // Panicking: keep driving away from the threat
            private _threat = _state getOrDefault ["threatPos", []];
            if (_threat isNotEqualTo []) then { _unit doMove (_vehicle getPos [600, _threat getDir _vehicle]) };
        };
        private _car = _data getOrDefault ["car", objNull];
        if (!isNull _car && {isNull objectParent _unit}) then { _car setVariable [QGVAR(claimed), nil, true] };
    };
};
