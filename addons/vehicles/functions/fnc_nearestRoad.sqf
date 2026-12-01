#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the road nearest a position, objNull if there is none within the radius.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Radius (default: 40) <NUMBER>
 *
 * Return Value:
 * Road <OBJECT>
 *
 * Public: No
 */

params [["_pos", [0, 0, 0], [[]]], ["_radius", 40, [0]]];

private _best = objNull;
private _bestDist = _radius;
{
    private _d = _pos distance2D _x;
    if (_d < _bestDist) then {
        _best = _x;
        _bestDist = _d;
    };
} forEach (_pos nearRoads _radius);
_best
