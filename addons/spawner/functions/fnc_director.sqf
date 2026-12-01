#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server director: keeps the right number of civilians around players.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

// Drop requests that never came back
{
    if (CBA_missionTime - (_y select 0) > 30) then { GVAR(pending) deleteAt _x };
} forEach +GVAR(pending);

if (CBA_missionTime - GVAR(lastDespawn) > 5) then {
    GVAR(lastDespawn) = CBA_missionTime;
    call FUNC(despawnPass);
};

if (!GVAR(active)) exitWith {};

private _players = call FUNC(spawnPlayers);
if (_players isEqualTo []) exitWith {};
if ((count GVAR(registry) + count GVAR(pending)) >= GVAR(maxCivs)) exitWith {};

GVAR(roundRobin) = (GVAR(roundRobin) + 1) % count _players;
private _player = _players select GVAR(roundRobin);
private _origin = getPosATL _player;

private _units = GVAR(registry) apply { _x select REC_UNIT };
private _pendingPos = (values GVAR(pending)) apply { _x select 1 };
private _fnc_present = {
    params ["_area"];
    count (_units inAreaArray _area) + count (_pendingPos inAreaArray _area)
};

if (([[_origin, GVAR(spawnMax), GVAR(spawnMax), 0, false]] call _fnc_present) >= GVAR(maxPerPlayer)) exitWith {};

// Areas with their own roles keep their head count
private _done = false;
{
    _x params ["_id", "_type", "_area", "_roles", "_count"];
    if (_type == "population" && {_roles isNotEqualTo []} && {_count > 0}) then {
        _area params ["_center", "_a", "_b"];
        if ((_origin distance2D _center) < (GVAR(spawnMax) + (_a max _b))) then {
            private _present = ({ (_x select REC_AREA) == _id } count GVAR(registry)) + ({ (_x select 2) == _id } count values GVAR(pending));
            if (_present < _count * EGVAR(main,density)) then {
                private _slot = [_x] call FUNC(areaSlot);
                if (_slot isNotEqualTo createHashMap && {[_slot, _players] call FUNC(validate)}) then {
                    _done = [_slot] call FUNC(request);
                };
            };
        };
    };
    if (_done) exitWith {};
} forEach EGVAR(areas,list);
if (_done) exitWith {};

// Ambient population in random cells around the player
for "_i" from 1 to 3 do {
    private _pos = _origin getPos [GVAR(spawnMin) + random (GVAR(spawnMax) - GVAR(spawnMin)), random 360];
    private _key = CELL_KEY(_pos);
    private _capacity = [_key] call FUNC(capacity);
    if (_capacity > 0) then {
        private _present = [CELL_AREA(_key)] call _fnc_present;
        // Fractional capacity: spawn with the remaining probability
        if (_present < floor _capacity || {_present < _capacity && {random 1 < (_capacity % 1)}}) then {
            private _slot = [_key] call FUNC(cellSlot);
            if (_slot isNotEqualTo createHashMap && {[_slot, _players] call FUNC(validate)}) then {
                _done = [_slot] call FUNC(request);
            };
        };
    };
    if (_done) exitWith {};
};
