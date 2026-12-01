#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns a random position (ATL, z = 0) inside an area.
 *
 * Arguments:
 * 0: Area [center, a, b, angle, isRectangle] <ARRAY>
 * 1: Require land (default: true) <BOOL>
 * 2: Attempts (default: 15) <NUMBER>
 *
 * Return Value:
 * Position, or [] if none was found <ARRAY>
 *
 * Public: Yes
 */

params [["_area", [], [[]]], ["_land", true, [true]], ["_attempts", 15, [0]]];
_area params [["_center", [0, 0, 0]], ["_a", 0], ["_b", 0], ["_angle", 0], ["_rect", false]];

private _result = [];
for "_i" from 1 to _attempts do {
    private _local = if (_rect) then {
        [_a * (random 2 - 1), _b * (random 2 - 1)]
    } else {
        private _r = sqrt random 1;
        private _t = random 360;
        [_a * _r * sin _t, _b * _r * cos _t]
    };
    _local params ["_lx", "_ly"];
    private _pos = [
        (_center select 0) + _lx * cos _angle + _ly * sin _angle,
        (_center select 1) - _lx * sin _angle + _ly * cos _angle,
        0
    ];
    if (!_land || {!surfaceIsWater _pos}) exitWith { _result = _pos };
};

_result
