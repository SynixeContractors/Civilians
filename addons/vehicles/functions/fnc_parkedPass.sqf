#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: spawns parked cars at spots near players (out of sight) and removes
 * untouched ones far away. Every spot keeps its car for the whole mission.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _players = call EFUNC(common,players);
if (_players isEqualTo []) exitWith {};
private _distance = GVAR(parkedDistance);

// Make sure cells near players have their road side parking detected
private _detect = !("park" in EGVAR(maps,curatedTypes)) || {EGVAR(maps,autoDetect) == 2};
if (_detect && {EGVAR(maps,autoDetect) > 0}) then {
    {
        private _key = CELL_KEY(getPosATL _x);
        for "_dx" from -2 to 2 do {
            for "_dy" from -2 to 2 do {
                private _cell = [(_key select 0) + _dx, (_key select 1) + _dy];
                if !(_cell in GVAR(scanned)) then {
                    GVAR(scanned) set [_cell, true];
                    {
                        _x params ["_type", "_pos", "_dir", "_area", "_capacity"];
                        [_type, _pos, _dir, _area, _capacity, "auto"] call EFUNC(maps,addPoint);
                    } forEach ([_cell, ["park"]] call EFUNC(maps,detectCell));
                };
            };
        };
    } forEach _players;
};

private _count = { !isNull (_x select 2) && {(_x select 0) == "car"} } count values GVAR(spots);
private _candidates = [];
{ _candidates append ([getPosATL _x, _distance, ["park"]] call EFUNC(maps,pointsNear)) } forEach _players;
_candidates = _candidates arrayIntersect _candidates;

{
    private _id = _x;
    private _entry = GVAR(spots) get _id;
    if (isNil "_entry") then {
        // Roll once per spot per mission
        private _class = "";
        if (random 1 < GVAR(parkedChance)) then {
            // Only cars that fit the space, with some give for a sloppy park
            (call FUNC(getVehicleClasses)) params ["_classes", "_weights"];
            private _area = ([_id] call EFUNC(maps,getPoint)) param [3, []];
            if (_area isNotEqualTo []) then {
                _area params ["_a", "_b"];
                private _fit = [];
                private _fitWeights = [];
                {
                    ([_x] call FUNC(vehicleBox)) params ["_hw", "_hl"];
                    if (_hw <= _a + 0.4 && {_hl <= _b + 0.8}) then {
                        _fit pushBack _x;
                        _fitWeights pushBack (_weights select _forEachIndex);
                    };
                } forEach _classes;
                _classes = _fit;
                _weights = _fitWeights;
            };
            _class = [_classes, _weights] call EFUNC(common,selectWeighted);
            if (isNil "_class") then { _class = "" };
        };
        _entry = [["empty", "car"] select (_class != ""), _class, objNull, 0];
        GVAR(spots) set [_id, _entry];
    };
    _entry params ["_state", "_class", "_vehicle", "_until"];
    if (_state == "away" && {CBA_missionTime > _until}) then { _state = "car"; _entry set [0, "car"] };
    if (_state == "reserved" && {CBA_missionTime > _until}) then { _state = "empty"; _entry set [0, "empty"] };

    if (_state == "car" && {isNull _vehicle} && {_class != ""} && {_count < GVAR(maxParked)}) then {
        private _point = [_id] call EFUNC(maps,getPoint);
        private _pos = _point select 1;
        private _dir = _point select 2;
        // Capacity 2 means cars may face either way
        if ((_point select 4) == 2 && {random 1 < 0.5}) then { _dir = _dir + 180 };
        private _clear = [];
        if (
            !([AGLToASL _pos, _players, 2000] call EFUNC(common,isVisible))
            && {(_pos nearEntities [["Car", "Tank", "Man"], 6]) isEqualTo []}
        ) then {
            _clear = [_class, _pos, _dir] call FUNC(findClearPos);
            // No room for this car here: the spot stays empty for the mission
            if (_clear isEqualTo []) then {
                _entry set [0, "blocked"];
                TRACE_2("parking spot blocked",_id,_class);
            };
        };
        if (_clear isNotEqualTo []) then {
            _vehicle = createVehicle [_class, [0, 0, 500], [], 0, "CAN_COLLIDE"];
            _vehicle allowDamage false;
            _vehicle setDir _dir;
            _vehicle setPosATL _clear;
            _vehicle setVectorUp surfaceNormal _clear;
            // Let physics settle before it can take damage
            [{
                params ["_vehicle"];
                if (alive _vehicle) then { _vehicle allowDamage true };
            }, [_vehicle], 5] call CBA_fnc_waitAndExecute;
            _vehicle setFuel random [0.1, 0.5, 1];
            clearItemCargoGlobal _vehicle;
            clearWeaponCargoGlobal _vehicle;
            clearMagazineCargoGlobal _vehicle;
            clearBackpackCargoGlobal _vehicle;
            if (random 1 < GVAR(parkedLocked)) then { _vehicle lock 2 };
            _vehicle setVariable [QPVAR(parked), true, true];
            _vehicle setVariable [QPVAR(civVehicle), true, true];
            _vehicle setVariable [QPVAR(spot), _id, true];
            _vehicle addEventHandler ["Killed", {
                params ["_vehicle"];
                private _entry = GVAR(spots) get (_vehicle getVariable [QPVAR(spot), ""]);
                if (!isNil "_entry") then { _entry set [0, "gone"] };
            }];
            if (EGVAR(spawner,dynamicSimulation)) then { _vehicle enableDynamicSimulation true };
            _entry set [2, _vehicle];
            _count = _count + 1;
            [QEVENT(parkedCarSpawned), [_vehicle]] call CBA_fnc_globalEvent;
        };
    };
} forEach _candidates;

// Remove untouched parked cars far from everyone
{
    _y params ["_state", "", "_vehicle"];
    if (_state == "car" && {!isNull _vehicle} && {alive _vehicle} && {_vehicle getVariable [QPVAR(parked), false]}) then {
        if (
            (crew _vehicle) isEqualTo []
            && {!(_vehicle getVariable [QGVAR(touched), false])}
            && {([_vehicle, _players] call EFUNC(common,distanceToPlayers)) > _distance * 2}
            && {!([getPosASL _vehicle, _players, 2000, _vehicle] call EFUNC(common,isVisible))}
        ) then {
            deleteVehicle _vehicle;
            _y set [2, objNull];
        };
    };
} forEach GVAR(spots);
