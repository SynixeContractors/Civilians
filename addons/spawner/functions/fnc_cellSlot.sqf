#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Picks something to spawn in a cell: a resident in a free home, or a worker /
 * visitor at one of the cell's points. Server only.
 *
 * Arguments:
 * 0: Cell key <ARRAY>
 *
 * Return Value:
 * Slot, empty if nothing fits <HASHMAP>
 *
 * Public: No
 */

params ["_key"];

private _cell = [_key] call EFUNC(maps,getCell);
private _urban = _cell get "urban";
private _fnc_roleOk = {
    private _u = _this get "urban";
    _u < 0 || {(_u == 0 && {_urban == 0}) || {_u > 0 && {_urban >= _u}}}
};

private _options = [];
private _weights = [];

// Home roles
private _homes = (_cell get "homes") select { alive _x };
if (_homes isNotEqualTo []) then {
    {
        private _weight = ([_x] call EFUNC(common,roleAvailability)) * (_x get "density");
        // Residents are still home at night, just inside
        if ((_x get "name") == "Resident") then { _weight = _weight max 0.5 };
        if (_weight > 0) then {
            _options pushBack ["home", _x, ""];
            _weights pushBack (_weight * count _homes * GVAR(perHome));
        };
    } forEach ((["home"] call EFUNC(common,getRoles)) select { _x call _fnc_roleOk });
};

// Point roles
private _pointRoles = (["point"] call EFUNC(common,getRoles)) select { _x call _fnc_roleOk };
{
    private _id = _x;
    private _point = [_id] call EFUNC(maps,getPoint);
    if (_point isNotEqualTo [] && {CELL_KEY(_point select 1) isEqualTo _key}) then {
        private _present = { (_x select REC_ANCHOR) isEqualTo ["point", _id] } count GVAR(registry);
        private _free = (_point select 4) - _present;
        if (_free > 0) then {
            {
                private _roleName = _x get "name";
                private _roleHere = { (_x select REC_ANCHOR) isEqualTo ["point", _id] && {(_x select REC_ROLE) == _roleName} } count GVAR(registry);
                if ((_point select 0) in (_x get "pointTypes") && {_roleHere < (_x get "maxPerPoint")}) then {
                    private _weight = ([_x] call EFUNC(common,roleAvailability)) * (_x get "density");
                    if (_weight > 0) then {
                        _options pushBack ["point", _x, _id];
                        _weights pushBack (_weight * _free);
                    };
                };
            } forEach _pointRoles;
        };
    };
} forEach (EGVAR(maps,byCell) getOrDefault [_key, []]);

private _choice = [_options, _weights] call EFUNC(common,selectWeighted);
if (isNil "_choice") exitWith { createHashMap };
_choice params ["_kind", "_role", "_id"];

if (_kind == "home") exitWith {
    [selectRandom _homes, _role] call FUNC(homeSlot)
};

private _point = [_id] call EFUNC(maps,getPoint);
_point params ["", "_pos", "_dir", "_area"];
private _spawnPos = if (_area isEqualTo []) then {
    _pos getPos [2 + random 6, random 360]
} else {
    _area params ["_a", "_b", "_angle", "_rect"];
    [[_pos, _a, _b, _angle, _rect]] call EFUNC(common,randomPosInArea)
};
if (_spawnPos isEqualTo []) exitWith { createHashMap };

createHashMapFromArray [
    ["role", _role get "name"],
    ["pos", _spawnPos],
    ["dir", random 360],
    ["anchor", ["point", _id]],
    ["home", objNull],
    ["indoor", false],
    ["areaId", ""]
]
