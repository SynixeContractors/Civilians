#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether emergency services stay away from a position
 * (danger zone, exclusion zone, or too much heat).
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Blocked <BOOL>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

(([_pos] call EFUNC(areas,getAt)) findIf { (_x select 1) in ["danger", "exclusion"] }) != -1
|| {([_pos] call EFUNC(population,getLevel)) >= GVAR(maxLevel)}
