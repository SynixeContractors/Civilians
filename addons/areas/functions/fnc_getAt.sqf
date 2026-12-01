#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the areas covering a position.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Type, "population", "exclusion" or "" for both (default: "") <STRING>
 *
 * Return Value:
 * Area records <ARRAY>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_type", "", [""]]];

GVAR(list) select {
    (_type == "" || {(_x select AREA_TYPE) == _type})
    && {_pos inArea (_x select AREA_AREA)}
}
