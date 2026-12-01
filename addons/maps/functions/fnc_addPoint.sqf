#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds a map point on this machine. Call it on every machine (or use the point
 * modules, which do) so all civilian owners know about it.
 *
 * Arguments:
 * 0: Type (see CfgCivPointTypes) <STRING>
 * 1: Position ATL <ARRAY>
 * 2: Direction (default: 0) <NUMBER>
 * 3: Area [a, b, angle, isRectangle], [] for spot points or the type's default (default: []) <ARRAY>
 * 4: Capacity, -1 for the type's default (default: -1) <NUMBER>
 * 5: Source (default: "script") <STRING>
 *
 * Return Value:
 * Point id, "" if rejected <STRING>
 *
 * Example:
 * ["construction", getPosATL player, 0, [30, 20, 0, true]] call synixe_civs_maps_fnc_addPoint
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

_type = toLower _type;
private _info = [_type] call FUNC(typeConfig);
if (_info isEqualTo []) exitWith {
    WARNING_1("Unknown map point type '%1'",_type);
    ""
};
if (_type in ((missionNamespace getVariable [QGVAR(disabledTypes), ""]) splitString ", ")) exitWith { "" };

_info params ["_isArea", "_defaultCapacity", "_areaPerCiv"];
if (count _pos == 2) then { _pos pushBack 0 };

if (_isArea) then {
    if (_area isEqualTo [] || {(_area select 0) <= 0}) then {
        private _cfg = configFile >> "CfgCivPointTypes" >> _type;
        private _size = getArray (_cfg >> "size");
        _area = [_size select 0, _size select 1, _dir, getNumber (_cfg >> "rectangle") > 0];
    };
} else {
    _area = [];
};

if (_capacity < 0) then {
    _capacity = if (_isArea && {_areaPerCiv > 0}) then {
        _area params ["_a", "_b", "", "_rect"];
        private _size = [pi * _a * _b, 4 * _a * _b] select _rect;
        1 max floor (_size / _areaPerCiv)
    } else {
        _defaultCapacity
    };
};

private _id = format ["%1:%2:%3", _type, round (_pos select 0), round (_pos select 1)];
if (_id in GVAR(points)) exitWith { _id };

GVAR(points) set [_id, [_type, _pos, _dir, _area, _capacity, _source]];
(GVAR(byType) getOrDefault [_type, [], true]) pushBack _id;

// Index into every cell the point touches
private _reach = if (_isArea) then { (_area select 0) max (_area select 1) } else { 0 };
private _min = CELL_KEY(_pos vectorDiff [ARR_3(_reach,_reach,0)]);
private _max = CELL_KEY(_pos vectorAdd [ARR_3(_reach,_reach,0)]);
for "_x" from (_min select 0) to (_max select 0) do {
    for "_y" from (_min select 1) to (_max select 1) do {
        (GVAR(byCell) getOrDefault [[_x, _y], [], true]) pushBack _id;
    };
};

// Exclusion points become exclusion zones, danger points danger zones
if (isServer && {_type in ["exclude", "danger"]}) then {
    _area params ["_a", "_b", "_angle", "_rect"];
    [[_pos, _a, _b, _angle, _rect], "", _type] call EFUNC(areas,addExclusion);
};

[QEVENT(pointAdded), [_id, _type, _pos]] call CBA_fnc_localEvent;
_id
