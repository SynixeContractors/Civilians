#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds heat around a position. Can be called anywhere.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Amount <NUMBER>
 * 2: Spread to neighbouring cells, in cells (default: 1) <NUMBER>
 * 3: Civilian casualties to record (default: 0) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPos _wreck, 20] call synixe_civs_population_fnc_addHeat
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_amount", 0, [0]], ["_spread", 1, [0]], ["_casualties", 0, [0]]];

if (!isServer) exitWith {
    [QGVAR(addHeat), _this] call CBA_fnc_serverEvent;
};

private _center = CELL_KEY(_pos);
for "_dx" from -_spread to _spread do {
    for "_dy" from -_spread to _spread do {
        private _key = [(_center select 0) + _dx, (_center select 1) + _dy];
        private _falloff = 1 / (1 + (abs _dx max abs _dy));
        private _heat = ([_key] call FUNC(cellHeat)) + _amount * _falloff;
        private _cell = GVAR(cells) getOrDefault [_key, [0, 0, 0, 0], true];
        _cell set [0, _heat];
        _cell set [1, CBA_missionTime];
        if (_dx == 0 && {_dy == 0} && {_casualties > 0}) then {
            _cell set [2, ([_pos] call FUNC(getCasualties)) + _casualties];
            _cell set [3, CBA_missionTime];
        };
    };
};

[_center, _spread] call FUNC(update);
