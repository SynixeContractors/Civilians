#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns a road position a vehicle at a position can drive to, at a distance in a range.
 * Only chooses roads the vehicle can actually reach, so never another island.
 *
 * Arguments:
 * 0: From position or object <ARRAY, OBJECT>
 * 1: Min distance (default: 300) <NUMBER>
 * 2: Max distance (default: 1200) <NUMBER>
 *
 * Return Value:
 * Position ATL, [] if no reachable road in range <ARRAY>
 *
 * Public: Yes
 */

params [["_from", [0, 0, 0], [[], objNull]], ["_minDist", 300, [0]], ["_maxDist", 1200, [0]]];
if (_from isEqualType objNull) then { _from = getPosATL _from };

private _start = [_from, 60] call FUNC(nearestRoad);
if (isNull _start) exitWith { [] };

private _candidates = ([_start] call FUNC(reachableRoads)) select {
    private _d = (getPos _x) distance2D _from;
    _d >= _minDist && {_d <= _maxDist}
};
if (_candidates isEqualTo []) exitWith { [] };

getPosATL (selectRandom _candidates)
