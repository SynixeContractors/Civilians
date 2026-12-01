#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the 2D distance from a position to the nearest player.
 *
 * Arguments:
 * 0: Position or object <ARRAY|OBJECT>
 * 1: Players (default: all players) <ARRAY>
 *
 * Return Value:
 * Distance, 1e10 if there are no players <NUMBER>
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[], objNull]], ["_players", nil, [[]]]];

if (isNil "_players") then { _players = call FUNC(players) };
if (_players isEqualTo []) exitWith { 1e10 };
selectMin (_players apply { _x distance2D _pos })
