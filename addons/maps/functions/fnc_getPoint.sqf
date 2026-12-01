#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns a point record [type, posATL, dir, area, capacity, source].
 *
 * Arguments:
 * 0: Point id <STRING>
 *
 * Return Value:
 * Point, [] if unknown <ARRAY>
 *
 * Public: Yes
 */

params [["_id", "", [""]]];
GVAR(points) getOrDefault [_id, []]
