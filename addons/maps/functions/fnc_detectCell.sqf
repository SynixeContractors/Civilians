#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Detects points in a grid cell from terrain objects and surfaces.
 * Used at runtime for terrains without map data and by the Eden map tool.
 *
 * Arguments:
 * 0: Cell key <ARRAY>
 * 1: Types to detect, [] for all (default: []) <ARRAY>
 *
 * Return Value:
 * [[type, posATL, dir, area, capacity], ...] <ARRAY>
 *
 * Public: No
 */

params [["_key", [0, 0], [[]]], ["_types", [], [[]]]];

private _center = CELL_CENTER(_key);
private _cellArea = CELL_AREA(_key);
private _wants = { _types isEqualTo [] || {_this in _types} };
private _found = [];

// Objects, classified by model name
private _rules = getArray (configFile >> "CfgCivBuildings" >> "detect");
private _buckets = createHashMap;
private _objects = (nearestTerrainObjects [_center, ["HOUSE", "BUILDING", "HIDE", "CHURCH", "CHAPEL", "FOUNTAIN", "QUAY", "FUELSTATION"], GRID_SIZE * 0.71, false, true]) inAreaArray _cellArea;
{
    private _model = toLower ((getModelInfo _x) select 0);
    if (_model != "") then {
        private _object = _x;
        {
            _x params ["_type"];
            private _keywords = _x select [1];
            if ((_keywords findIf { _x in _model }) != -1) exitWith {
                (_buckets getOrDefault [_type, [], true]) pushBack _object;
            };
        } forEach _rules;
    };
} forEach _objects;

{
    private _type = _x;
    private _objs = _y;
    if (_type call _wants) then {
        switch (_type) do {
            case "construction": {
                if (count _objs >= 2) then {
                    private _mean = [0, 0, 0];
                    { _mean = _mean vectorAdd (getPosATL _x) } forEach _objs;
                    _mean = _mean vectorMultiply (1 / count _objs);
                    _mean set [2, 0];
                    private _spread = 15 max (selectMax (_objs apply { _x distance2D _mean })) min 60;
                    _found pushBack ["construction", _mean, 0, [_spread, _spread, 0, false], -1];
                };
            };
            case "farm": {
                private _pos = getPosATL (_objs select 0);
                _pos set [2, 0];
                _found pushBack ["farm", _pos, getDir (_objs select 0), [50, 50, getDir (_objs select 0), false], -1];
            };
            default {
                {
                    private _pos = getPosATL _x;
                    // Stand at the door of buildings
                    private _exit = _x buildingExit 0;
                    if (_exit isNotEqualTo [0, 0, 0]) then { _pos = _exit };
                    _pos set [2, 0];
                    _found pushBack [_type, _pos, getDir _x, [], -1];
                } forEach (_objs select [0, 4]);
            };
        };
    };
} forEach _buckets;

// Beaches: sandy land next to water
if ("beach" call _wants) then {
    private _keywords = getArray (configFile >> "CfgCivBuildings" >> "beachSurfaces");
    private _origin = [(_key select 0) * GRID_SIZE, (_key select 1) * GRID_SIZE];
    private _samples = [];
    private _waterDir = [0, 0, 0];
    private _step = GRID_SIZE / 8;
    for "_i" from 0 to 7 do {
        for "_j" from 0 to 7 do {
            private _p = [(_origin select 0) + _step * (_i + 0.5), (_origin select 1) + _step * (_j + 0.5), 0];
            if (!surfaceIsWater _p && {getTerrainHeightASL _p < 4}) then {
                private _surface = toLower surfaceType _p;
                if ((_keywords findIf { _x in _surface }) != -1) then {
                    private _wet = [0, 45, 90, 135, 180, 225, 270, 315] select { surfaceIsWater (_p getPos [40, _x]) };
                    if (_wet isNotEqualTo []) then {
                        _samples pushBack _p;
                        { _waterDir = _waterDir vectorAdd [sin _x, cos _x, 0] } forEach _wet;
                    };
                };
            };
        };
    };
    if (count _samples >= 4) then {
        private _mean = [0, 0, 0];
        { _mean = _mean vectorAdd _x } forEach _samples;
        _mean = _mean vectorMultiply (1 / count _samples);
        private _dir = (_waterDir select 0) atan2 (_waterDir select 1);
        private _a = 20 max (selectMax (_samples apply { _x distance2D _mean })) min 80;
        // The long side runs along the shore
        _found pushBack ["beach", _mean, _dir, [_a, 15, _dir + 90, false], -1];
    };
};

// Parking alongside roads with houses next to them
if ("park" call _wants) then {
    private _roads = (_center nearRoads (GRID_SIZE * 0.71)) inAreaArray _cellArea;
    {
        if (_forEachIndex % 3 == 0) then {
            (getRoadInfo _x) params ["_mapType", "_width", "_pedestrian", "", "", "", "_beg", "_end"];
            if (!_pedestrian && {_mapType in ["ROAD", "MAIN ROAD", "TRACK"]} && {(nearestObjects [_x, ["House"], 30]) isNotEqualTo []}) then {
                private _dir = _beg getDir _end;
                private _pos = (getPosATL _x) getPos [(_width / 2) + 1.5, _dir + 90];
                _pos set [2, 0];
                if (!surfaceIsWater _pos && {!isOnRoad (_pos getPos [1, _dir + 90])}) then {
                    _found pushBack ["park", _pos, _dir, [], 1];
                };
            };
        };
    } forEach _roads;
};

_found
