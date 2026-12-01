#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the (recovering) number of civilian casualties in the cell at a position. Server only.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Casualties <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

private _cell = GVAR(cells) get CELL_KEY(_pos);
if (isNil "_cell") exitWith { 0 };
_cell params ["", "", "_casualties", "_casualtyTime"];
if (GVAR(casualtyRecovery) <= 0) exitWith { _casualties };
0 max (_casualties - (CBA_missionTime - _casualtyTime) / (GVAR(casualtyRecovery) * 60))
