#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the heat level at a position. Works on every machine.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * 0 calm, 1 tense, 2 dangerous, 3 warzone <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];
GVAR(levels) getOrDefault [CELL_KEY(_pos), 0]
