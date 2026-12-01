#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns whether a player is within a radius. Used to make civilians busier when
 * people are around to see them.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Radius (default: 150) <NUMBER>
 *
 * Return Value:
 * Players near <BOOL>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_radius", 150, [0]]];

(call FUNC(players)) findIf { _x distance2D _pos < _radius } != -1
