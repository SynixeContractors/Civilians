#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns ids of points near a position.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Radius <NUMBER>
 * 2: Types, [] for any (default: []) <ARRAY>
 * 3: Only points with free capacity on this machine (default: false) <BOOL>
 *
 * Return Value:
 * Point ids, nearest first <ARRAY>
 *
 * Example:
 * [getPos player, 300, ["eat", "shop"]] call synixe_civs_maps_fnc_pointsNear
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_radius", 100, [0]], ["_types", [], [[]]], ["_free", false, [false]]];

private _min = CELL_KEY(_pos vectorDiff [ARR_3(_radius,_radius,0)]);
private _max = CELL_KEY(_pos vectorAdd [ARR_3(_radius,_radius,0)]);
private _ids = [];
for "_x" from (_min select 0) to (_max select 0) do {
    for "_y" from (_min select 1) to (_max select 1) do {
        [[_x, _y]] call FUNC(getCell);
        { _ids pushBackUnique _x } forEach (GVAR(byCell) getOrDefault [[_x, _y], []]);
    };
};

private _result = [];
{
    private _point = GVAR(points) get _x;
    if (!isNil "_point") then {
        _point params ["_type", "_ppos", "", "_area", "_capacity"];
        private _reach = if (_area isEqualTo []) then { 0 } else { (_area select 0) max (_area select 1) };
        private _dist = (_ppos distance2D _pos) - _reach;
        if (
            _dist <= _radius
            && {_types isEqualTo [] || {_type in _types}}
            && {!_free || {(GVAR(claims) getOrDefault [_x, 0]) < _capacity}}
        ) then {
            _result pushBack [_dist, _x];
        };
    };
} forEach _ids;

_result sort true;
_result apply { _x select 1 }
