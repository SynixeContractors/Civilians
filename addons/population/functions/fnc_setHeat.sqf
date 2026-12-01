#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Sets the heat around a position. Can be called anywhere.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Heat <NUMBER>
 * 2: Radius in metres (default: 0, just the cell) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getMarkerPos "town", 0, 500] call synixe_civs_population_fnc_setHeat
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_heat", 0, [0]], ["_radius", 0, [0]]];

if (!isServer) exitWith {
    [QGVAR(setHeat), _this] call CBA_fnc_serverEvent;
};

private _min = CELL_KEY(_pos vectorDiff [ARR_3(_radius,_radius,0)]);
private _max = CELL_KEY(_pos vectorAdd [ARR_3(_radius,_radius,0)]);
for "_x" from (_min select 0) to (_max select 0) do {
    for "_y" from (_min select 1) to (_max select 1) do {
        private _cell = GVAR(cells) getOrDefault [[_x, _y], [0, 0, 0, 0], true];
        _cell set [0, _heat max 0];
        _cell set [1, CBA_missionTime];
    };
};

private _key = CELL_KEY(_pos);
[_key, ceil (_radius / GRID_SIZE)] call FUNC(update);
