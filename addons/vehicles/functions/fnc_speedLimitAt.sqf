#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the civilian speed limit at a position: speed zones first, then towns, then the global limit.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Speed limit in km/h <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

private _limit = -1;
{
    private _point = [_x] call EFUNC(maps,getPoint);
    _point params ["", "_ppos", "", "_area", "_capacity"];
    _area params [["_a", 0], ["_b", 0], ["_angle", 0], ["_rect", false]];
    if (_pos inArea [_ppos, _a, _b, _angle, _rect]) then {
        _limit = [_capacity, _limit min _capacity] select (_limit >= 0);
    };
} forEach ([_pos, 0, ["speed"]] call EFUNC(maps,pointsNear));
if (_limit >= 0) exitWith { _limit };

[GVAR(globalSpeedLimit), GVAR(townSpeedLimit)] select (([_pos] call EFUNC(common,urbanLevel)) > 0)
