#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Recomputes heat levels and broadcasts the ones that changed. Server only.
 * Without arguments every tracked cell is updated (decay), and calm cells are pruned.
 *
 * Arguments:
 * 0: Center cell key, or anything else for all cells (default: nil) <ARRAY>
 * 1: Radius in cells (default: 1) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_center", nil, [[]]], ["_spread", 1, [0]]];

private _keys = [];
if (isNil "_center" || {count _center != 2}) then {
    _keys = keys GVAR(cells);
} else {
    for "_dx" from -_spread to _spread do {
        for "_dy" from -_spread to _spread do {
            _keys pushBack [(_center select 0) + _dx, (_center select 1) + _dy];
        };
    };
};

{
    private _key = _x;
    private _heat = [_key] call FUNC(cellHeat);
    private _level = 0;
    if (_heat >= GVAR(levelTense)) then { _level = 1 };
    if (_heat >= GVAR(levelDangerous)) then { _level = 2 };
    if (_heat >= GVAR(levelWarzone)) then { _level = 3 };

    private _old = GVAR(levels) getOrDefault [_key, 0];
    if (_level != _old) then {
        [QGVAR(levels), [_key, _level]] call CBA_fnc_globalEvent;
        [QEVENT(heatLevelChanged), [_key, _old, _level, CELL_CENTER(_key)]] call CBA_fnc_globalEvent;
    };

    if (_heat < 0.5 && {([CELL_CENTER(_key)] call FUNC(getCasualties)) <= 0}) then {
        GVAR(cells) deleteAt _key;
    };
} forEach _keys;
