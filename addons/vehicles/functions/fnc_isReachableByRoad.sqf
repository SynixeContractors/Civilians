#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a vehicle at one position can drive to another, along roads.
 * Different islands, or a road network cut off by water, are not reachable.
 *
 * Arguments:
 * 0: From position or object <ARRAY, OBJECT>
 * 1: To position or object <ARRAY, OBJECT>
 *
 * Return Value:
 * Reachable <BOOL>
 *
 * Public: Yes
 */

params [["_from", [0, 0, 0], [[], objNull]], ["_to", [0, 0, 0], [[], objNull]]];
if (_from isEqualType objNull) then { _from = getPosATL _from };
if (_to isEqualType objNull) then { _to = getPosATL _to };

private _start = [_from, 60] call FUNC(nearestRoad);
private _end = [_to, 80] call FUNC(nearestRoad);
if (isNull _start || {isNull _end}) exitWith { false };

_end in ([_start] call FUNC(reachableRoads))
