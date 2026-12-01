#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: sends a response to an incident, from the nearest station or a road out of sight.
 *
 * Arguments:
 * 0: Incident <ARRAY>
 * 1: Players <ARRAY>
 *
 * Return Value:
 * Dispatched <BOOL>
 *
 * Public: No
 */

params ["_incident", "_players"];
_incident params ["_id", "_service", "_pos"];

private _cfg = missionConfigFile >> "CfgCivServices" >> _service;
if (!isClass _cfg) then { _cfg = configFile >> "CfgCivServices" >> _service };

private _vehicles = (getArray (_cfg >> "vehicles")) apply { [_x] call FUNC(resolveClass) } select { _x != "" };
private _units = (getArray (_cfg >> "units")) apply { [_x] call FUNC(resolveClass) } select { _x != "" };
if (_vehicles isEqualTo [] || {_units isEqualTo []}) exitWith { false };

// Nearest station in range that nobody is watching, otherwise a road out of sight
private _start = [];
private _stations = ([format ["station_%1", _service]] call EFUNC(maps,pointsOfType)) apply { [_x] call EFUNC(maps,getPoint) };
_stations = _stations select { ((_x select 1) distance2D _pos) < GVAR(stationRange) };
_stations = _stations apply { [(_x select 1) distance2D _pos, _x] };
_stations sort true;
{
    private _station = _x select 1;
    private _spawn = _station select 1;
    if ((_spawn nearEntities [["Car", "Tank"], 6]) isEqualTo [] && {!([AGLToASL _spawn, _players, 1500] call EFUNC(common,isVisible))}) exitWith {
        _start = [_spawn, _station select 2];
    };
} forEach _stations;
if (_start isEqualTo []) then { _start = [_pos, 1300, _players] call EFUNC(vehicles,findRoadSpawn) };
if (_start isEqualTo []) exitWith { false };

// The responder must be able to drive to the incident
if !([_start select 0, _pos] call EFUNC(vehicles,isReachableByRoad)) exitWith { false };

private _owner = call EFUNC(spawner,selectOwner);
if (_owner == -1) exitWith { false };

(getArray (_cfg >> "crew")) params [["_min", 2], ["_mid", 2], ["_max", 3]];
private _crew = [];
for "_i" from 1 to round random [_min, _mid, _max] do { _crew pushBack selectRandom _units };

[QEGVAR(spawner,spawn), ["service", [
    _id, _service, selectRandom _vehicles, _start select 0, _start select 1, _crew, _pos,
    getArray (_cfg >> "workTime"), getNumber (_cfg >> "workRadius"), getArray (_cfg >> "anims")
]], _owner] call CBA_fnc_ownerEvent;
[QEVENT(responseDispatched), [_service, _start select 0, _pos, _id]] call CBA_fnc_globalEvent;
true
