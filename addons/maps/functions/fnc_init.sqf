#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Loads the terrain's map data.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if (GVAR(initialized)) exitWith {};
GVAR(initialized) = true;

private _data = call FUNC(getMapData);
{
    _x params [["_type", ""], ["_px", 0], ["_py", 0], ["_pz", 0], ["_dir", 0], ["_a", 0], ["_b", 0], ["_angle", 0], ["_rect", 0], ["_capacity", -1]];
    private _area = [[], [_a, _b, _angle, _rect > 0]] select (_a > 0);
    if ([_type, [_px, _py, _pz], _dir, _area, _capacity, "map"] call FUNC(addPoint) != "") then {
        GVAR(curatedTypes) set [toLower _type, true];
    };
} forEach _data;

// Modules placed in the mission count as curated too
{
    if ((_y select POINT_SOURCE) == "module") then { GVAR(curatedTypes) set [_y select POINT_TYPE, true] };
} forEach GVAR(points);

INFO_3("Loaded %1 map points for %2 (curated types: %3)",count _data,worldName,keys GVAR(curatedTypes));
