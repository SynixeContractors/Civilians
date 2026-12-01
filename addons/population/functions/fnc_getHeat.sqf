#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the current heat at a position. Exact on the server, estimated from
 * the heat level elsewhere.
 *
 * Arguments:
 * 0: Position <ARRAY>
 *
 * Return Value:
 * Heat (0 calm, 100+ warzone) <NUMBER>
 *
 * Example:
 * [getPos player] call synixe_civs_population_fnc_getHeat
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]]];

private _key = CELL_KEY(_pos);
if (!isServer) exitWith {
    [0, GVAR(levelTense), GVAR(levelDangerous), GVAR(levelWarzone)] select (GVAR(levels) getOrDefault [_key, 0])
};
[_key] call FUNC(cellHeat)
