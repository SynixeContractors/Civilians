#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Finds a road segment to spawn a vehicle on: out of sight, not excluded, nothing parked on it.
 *
 * Arguments:
 * 0: Center <ARRAY>
 * 1: Distance <NUMBER>
 * 2: Players <ARRAY>
 *
 * Return Value:
 * [posATL, dir] or [] <ARRAY>
 *
 * Public: No
 */

params ["_center", "_distance", "_players"];

private _types = ["ROAD", "MAIN ROAD"];
if (GVAR(trafficTracks)) then { _types pushBack "TRACK" };

private _result = [];
for "_i" from 1 to 4 do {
    private _search = _center getPos [_distance * random [0.7, 1, 1.3], random 360];
    private _roads = (_search nearRoads 150) select {
        (getRoadInfo _x) params ["_mapType", "", "_pedestrian", "", "", "", "", "", "_bridge"];
        _mapType in _types && {!_pedestrian} && {!_bridge}
    };
    if (_roads isNotEqualTo []) then {
        private _road = selectRandom _roads;
        private _pos = getPosATL _road;
        if (
            !([_pos] call EFUNC(areas,isExcluded))
            && {(EGVAR(areas,list) findIf { (_x select 1) == "danger" && {_pos inArea (_x select 2)} }) == -1}
            && {(_pos nearEntities [["Car", "Tank", "Man"], 40]) isEqualTo []}
            && {([_pos, _players] call EFUNC(common,distanceToPlayers)) > 400}
            && {!([AGLToASL _pos, _players, 2500] call EFUNC(common,isVisible))}
        ) exitWith {
            (getRoadInfo _road) params ["", "", "", "", "", "", "_beg", "_end"];
            private _dir = _beg getDir _end;
            // Drive towards the player
            if (abs ((((_pos getDir _center) - _dir) + 540) % 360 - 180) > 90) then { _dir = _dir + 180 };
            _result = [_pos, _dir];
        };
    };
};
_result
