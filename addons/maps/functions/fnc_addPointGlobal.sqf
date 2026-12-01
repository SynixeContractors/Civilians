#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds a map point on every machine, including ones that join later.
 * Same arguments as synixe_civs_maps_fnc_addPoint.
 *
 * Arguments:
 * 0: Type <STRING>
 * 1: Position ATL <ARRAY>
 * 2: Direction (default: 0) <NUMBER>
 * 3: Area [a, b, angle, isRectangle] (default: []) <ARRAY>
 * 4: Capacity (default: -1) <NUMBER>
 * 5: Source (default: "script") <STRING>
 *
 * Return Value:
 * Point id <STRING>
 *
 * Example:
 * ["interest", getPosATL _wreck, 0, [20, 20, 0, false]] call synixe_civs_maps_fnc_addPointGlobal
 *
 * Public: Yes
 */

params [
    ["_type", "", [""]],
    ["_pos", [0, 0, 0], [[]], [2, 3]],
    ["_dir", 0, [0]],
    ["_area", [], [[]]],
    ["_capacity", -1, [0]],
    ["_source", "script", [""]]
];

if (count _pos == 2) then { _pos = +_pos; _pos pushBack 0 };
private _id = format ["%1:%2:%3", toLower _type, round (_pos select 0), round (_pos select 1)];
[QGVAR(addPoint), [_type, _pos, _dir, _area, _capacity, _source], QGVAR(jip_) + _id] call CBA_fnc_globalEventJIP;
_id
