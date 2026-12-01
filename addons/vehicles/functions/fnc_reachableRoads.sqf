#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the roads a vehicle starting on a road can drive to: every road in the same
 * connected network, found by walking roadsConnectedTo. Bounded, so very large networks
 * return a partial (but always valid) list.
 *
 * Arguments:
 * 0: Starting road <OBJECT>
 * 1: Max roads to collect (default: 2500) <NUMBER>
 *
 * Return Value:
 * Roads <ARRAY>
 *
 * Public: No
 */

params [["_start", objNull, [objNull]], ["_maxRoads", 2500, [0]]];

if (isNull _start) exitWith { [] };

private _key = { format ["%1_%2", round ((getPos _this) select 0), round ((getPos _this) select 1)] };
private _seen = createHashMap;
private _queue = [_start];
private _result = [];
_seen set [_start call _key, true];

while {_queue isNotEqualTo [] && {count _result < _maxRoads}} do {
    private _road = _queue deleteAt 0;
    _result pushBack _road;
    {
        private _k = _x call _key;
        if !(_seen getOrDefault [_k, false]) then {
            _seen set [_k, true];
            _queue pushBack _x;
        };
    } forEach (roadsConnectedTo _road);
};

_result
