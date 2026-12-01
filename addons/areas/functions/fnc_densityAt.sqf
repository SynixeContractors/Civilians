#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the multiplier for the normal (non area role) population at a position.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Multiplier <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

private _covering = [_pos] call FUNC(getAt);
if (_covering findIf { (_x select AREA_TYPE) == "exclusion" } != -1) exitWith { 0 };
if (_covering isEqualTo []) exitWith { [1, 0] select GVAR(onlyInAreas) };
selectMin (_covering apply { _x select AREA_DENSITY })
