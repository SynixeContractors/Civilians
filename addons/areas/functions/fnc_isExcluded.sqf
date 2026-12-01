#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a position is inside an exclusion zone.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Excluded <BOOL>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

(GVAR(list) findIf {
    (_x select AREA_TYPE) == "exclusion" && {_pos inArea (_x select AREA_AREA)}
}) != -1
