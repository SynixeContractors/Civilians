#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns cached data for a grid cell, building it (and running automatic
 * detection) the first time a cell is used.
 *
 * Arguments:
 * 0: Cell key <ARRAY>
 *
 * Return Value:
 * Cell <HASHMAP> keys: homes (buildings), urban (0-2), key
 *
 * Public: No
 */

params [["_key", [0, 0], [[]]]];

private _cell = GVAR(cells) get _key;
if (!isNil "_cell") exitWith { _cell };

private _center = CELL_CENTER(_key);
private _cellArea = CELL_AREA(_key);

// Automatic points for the types the map data does not cover
if (GVAR(autoDetect) > 0) then {
    if (isNil QGVAR(autoTypes)) then {
        GVAR(autoTypes) = (getArray (configFile >> "CfgCivBuildings" >> "detect") apply { _x select 0 }) + ["beach"];
    };
    private _types = +GVAR(autoTypes);
    if (GVAR(autoDetect) == 1) then { _types = _types select { !(_x in GVAR(curatedTypes)) } };
    if (_types isNotEqualTo []) then {
        {
            _x params ["_type", "_pos", "_dir", "_area", "_capacity"];
            [_type, _pos, _dir, _area, _capacity, "auto"] call FUNC(addPoint);
        } forEach ([_key, _types] call FUNC(detectCell));
    };
};

// Homes: marked buildings if the map has any, otherwise every suitable building
private _homes = [];
if ("home" in GVAR(curatedTypes)) then {
    {
        private _point = GVAR(points) get _x;
        if ((_point select POINT_TYPE) == "home") then {
            private _house = nearestBuilding (_point select POINT_POS);
            if (!isNull _house) then { _homes pushBackUnique _house };
        };
    } forEach (GVAR(byCell) getOrDefault [_key, []]);
} else {
    private _classes = getArray (configFile >> "CfgCivBuildings" >> "excludedClasses");
    private _models = getArray (configFile >> "CfgCivBuildings" >> "excludedModels");
    _homes = ((_center nearObjects ["House", GRID_SIZE * 0.71]) inAreaArray _cellArea) select {
        private _house = _x;
        private _model = toLower ((getModelInfo _house) select 0);
        !isObjectHidden _house
        && {count (_house buildingPos -1) >= 2}
        && {(_classes findIf { _house isKindOf _x }) == -1}
        && {(_models findIf { _x in _model }) == -1}
    };
};

_cell = createHashMapFromArray [
    ["key", _key],
    ["homes", _homes],
    ["urban", [_center] call EFUNC(common,urbanLevel)]
];
GVAR(cells) set [_key, _cell];
_cell
