#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Picks a civilian of one of an area's roles to spawn in it. Server only.
 * Uses the role's point types inside the area if there are any, otherwise a
 * building (home roles) or a random spot in the area.
 *
 * Arguments:
 * 0: Area record <ARRAY>
 *
 * Return Value:
 * Slot, empty if nothing fits <HASHMAP>
 *
 * Public: No
 */

params ["_record"];
_record params ["_areaId", "", "_area", "_roles"];

private _names = [];
private _weights = [];
{
    _x params ["_name", "_weight"];
    private _role = [_name] call EFUNC(common,getRole);
    private _available = [_role] call EFUNC(common,roleAvailability);
    // Area roles keep working through the night if they are always active
    if (_available > 0) then {
        _names pushBack _role;
        _weights pushBack (_weight * _available);
    };
} forEach _roles;

private _role = [_names, _weights] call EFUNC(common,selectWeighted);
if (isNil "_role") exitWith { createHashMap };

private _slot = createHashMap;
_area params ["_center", "_a", "_b"];
private _reach = _a max _b;

if ((_role get "spawnAt") == "home") then {
    private _homes = ((_center nearObjects ["House", _reach]) inAreaArray _area) select {
        alive _x && {count (_x buildingPos -1) >= 2}
    };
    if (_homes isNotEqualTo []) then { _slot = [selectRandom _homes, _role] call FUNC(homeSlot) };
};

if (_slot isEqualTo createHashMap) then {
    private _points = ([_center, _reach, _role get "pointTypes"] call EFUNC(maps,pointsNear)) select {
        ((([_x] call EFUNC(maps,getPoint)) select 1) inArea _area)
    };
    private _anchor = ["area", _area, _areaId];
    private _pos = [];
    if (_points isNotEqualTo []) then {
        private _id = selectRandom _points;
        private _point = [_id] call EFUNC(maps,getPoint);
        _anchor = ["point", _id];
        _pos = (_point select 1) getPos [random 5, random 360];
    } else {
        _pos = [_area] call EFUNC(common,randomPosInArea);
    };
    if (_pos isNotEqualTo []) then {
        _slot = createHashMapFromArray [
            ["role", _role get "name"],
            ["pos", _pos],
            ["dir", random 360],
            ["anchor", _anchor],
            ["home", objNull],
            ["indoor", false]
        ];
    };
};

if (_slot isNotEqualTo createHashMap) then {
    _slot set ["areaId", _areaId];
    _slot set ["hostile", _record select 6];
};
_slot
