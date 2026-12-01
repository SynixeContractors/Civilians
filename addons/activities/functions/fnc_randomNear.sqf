#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns a walkable position near a center: on land, not excluded, inside an optional area.
 *
 * Arguments:
 * 0: Center <ARRAY>
 * 1: Min distance <NUMBER>
 * 2: Max distance <NUMBER>
 * 3: Area to stay in, [] for none (default: []) <ARRAY>
 * 4: Prefer roads (default: false) <BOOL>
 *
 * Return Value:
 * Position ATL, [] if none found <ARRAY>
 *
 * Public: No
 */

params ["_center", "_min", "_max", ["_area", []], ["_roads", false]];

if (_area isNotEqualTo []) exitWith {
    private _pos = [_area] call EFUNC(common,randomPosInArea);
    if (_pos isEqualTo [] || {[_pos] call EFUNC(areas,isExcluded)}) then { [] } else { _pos }
};

private _result = [];
for "_i" from 1 to 8 do {
    private _pos = _center getPos [_min + random (_max - _min), random 360];
    if (_roads) then {
        private _road = roadAt _pos;
        if (isNull _road) then {
            private _near = _pos nearRoads 40;
            if (_near isNotEqualTo []) then { _road = selectRandom _near };
        };
        if (!isNull _road) then {
            // Walk beside the road rather than in the middle of it
            (getRoadInfo _road) params ["", "_width", "", "", "", "", "_beg", "_end"];
            _pos = (getPosATL _road) getPos [(_width / 2) + 1, (_beg getDir _end) + selectRandom [90, -90]];
        };
    };
    _pos set [2, 0];
    if (!surfaceIsWater _pos && {!([_pos] call EFUNC(areas,isExcluded))} && {[_center, _pos] call EFUNC(common,isReachable)}) exitWith { _result = _pos };
};
_result
