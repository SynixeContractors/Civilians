#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the decayed heat of a cell. Server only.
 *
 * Arguments:
 * 0: Cell key <ARRAY>
 *
 * Return Value:
 * Heat <NUMBER>
 *
 * Public: No
 */

params [["_key", [0, 0], [[]]]];

private _cell = GVAR(cells) get _key;
if (isNil "_cell") exitWith { 0 };
_cell params ["_heat", "_time"];
_heat * 0.5 ^ ((CBA_missionTime - _time) / (GVAR(halfLife) * 60))
