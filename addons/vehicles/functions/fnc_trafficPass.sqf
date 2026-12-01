#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: spawns traffic towards players and removes vehicles nobody can see.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _players = call EFUNC(spawner,spawnPlayers);
private _allPlayers = call EFUNC(common,players);

// Cleanup: far, unseen and nobody aboard
GVAR(trafficList) = GVAR(trafficList) select {
    _x params ["_vehicle", "_time"];
    if (isNull _vehicle) then { false } else {
        private _keep = true;
        private _crew = crew _vehicle;
        if (
            CBA_missionTime - _time > 20
            && {(_crew findIf { isPlayer _x }) == -1}
            && {!(_vehicle getVariable [QGVAR(touched), false])}
            && {([_vehicle, _allPlayers] call EFUNC(common,distanceToPlayers)) > (GVAR(trafficDistance) * 1.6)}
            && {!([getPosASL _vehicle, _allPlayers, 3000, _vehicle] call EFUNC(common,isVisible))}
        ) then {
            { if (IS_MANAGED(_x)) then { deleteVehicle _x } } forEach _crew;
            deleteVehicle _vehicle;
            _keep = false;
        };
        _keep
    };
};

if (!EGVAR(spawner,active) || {_players isEqualTo []}) exitWith {};
if (count GVAR(trafficList) >= GVAR(maxTraffic)) exitWith {};

private _player = selectRandom _players;
private _origin = getPosATL _player;
private _near = { ((_x select 0) distance2D _origin) < GVAR(trafficDistance) * 1.4 } count GVAR(trafficList);
if (_near >= GVAR(maxTrafficPerPlayer)) exitWith {};
// Rural roads are quiet
if (([_origin] call EFUNC(common,urbanLevel)) == 0 && {random 1 < 0.5}) exitWith {};
if (sunOrMoon < 0.5 && {random 1 > EGVAR(common,nightFactor) * 2}) exitWith {};

private _spawn = [_origin, GVAR(trafficDistance), _players] call FUNC(findRoadSpawn);
if (_spawn isEqualTo []) exitWith {};
_spawn params ["_pos", "_dir"];

// Destinations are only roads the spawn road can reach, so nothing drives onto another island
private _startRoad = [_pos, 20] call FUNC(nearestRoad);
if (isNull _startRoad) exitWith {};
private _reach = [_startRoad] call FUNC(reachableRoads);

// Through traffic: drive on to a reachable road on the far side of the player. Sometimes park nearby.
private _through = _reach select {
    private _d = (getPos _x) distance2D _origin;
    _d > 300 && {_d < GVAR(trafficDistance) * 1.5}
};
if (_through isEqualTo []) exitWith {};
private _mode = "through";
private _destination = getPosATL (selectRandom _through);
private _spot = "";
if (random 1 < 0.35) then {
    private _free = ([_origin, 500, ["park"]] call EFUNC(maps,pointsNear)) select {
        private _spotPos = ([_x] call EFUNC(maps,getPoint)) select 1;
        ((GVAR(spots) getOrDefault [_x, ["unrolled"]]) select 0) in ["unrolled", "empty", "away"]
        && {(([_spotPos, 40] call FUNC(nearestRoad)) in _reach)}
    };
    if (_free isNotEqualTo []) then {
        _spot = selectRandom _free;
        _mode = "park";
        _destination = ([_spot] call EFUNC(maps,getPoint)) select 1;
        GVAR(spots) set [_spot, ["reserved", "", objNull, CBA_missionTime + 600]];
    };
};

private _owner = call EFUNC(spawner,selectOwner);
if (_owner == -1) exitWith {};

private _class = (call FUNC(getVehicleClasses)) call EFUNC(common,selectWeighted);
private _passengers = selectRandomWeighted [0, 6, 1, 3, 2, 1];
[QEGVAR(spawner,spawn), ["traffic", [_class, _pos, _dir, _destination, _mode, _spot, _passengers]], _owner] call CBA_fnc_ownerEvent;
