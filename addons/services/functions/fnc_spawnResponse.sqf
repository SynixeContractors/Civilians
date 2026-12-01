#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: creates a responding vehicle and crew.
 *
 * Arguments:
 * Dispatch data, see synixe_civs_services_fnc_dispatch <ARRAY>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_id", "_service", "_class", "_pos", "_dir", "_crew", "_target", "_workTime", "_workRadius", "_anims"];

private _vehicle = createVehicle [_class, _pos, [], 0, "CAN_COLLIDE"];
if (isNull _vehicle) exitWith {};
_vehicle setDir _dir;
_vehicle setPosATL _pos;
_vehicle setVariable [QGVAR(service), _service, true];
_vehicle setVariable [QPVAR(civVehicle), true, true];
_vehicle animateSource ["Beacons", 1, true];
_vehicle enableDynamicSimulation false;
_vehicle forceFollowRoad true;

private _side = [civilian, west, east, independent] select (["CIV", "BLUFOR", "OPFOR", "INDEP"] find GVAR(policeSide));
if (_service != "police") then { _side = civilian };

private _incident = createHashMapFromArray [
    ["id", _id], ["service", _service], ["pos", _target], ["vehicle", _vehicle],
    ["workTime", _workTime], ["workRadius", _workRadius], ["anims", _anims]
];

private _units = [];
{
    private _group = createGroup [_side, true];
    private _unit = _group createUnit [_x, _pos getPos [6, _dir + 90], [], 0, "CAN_COLLIDE"];
    if (_forEachIndex == 0) then { _unit moveInDriver _vehicle } else { _unit moveInAny _vehicle };
    private _state = [_unit, "Responder", ["pos", _target]] call EFUNC(brain,adopt);
    _state set ["incident", _incident];
    _state set ["forcedActivity", "respond"];
    // adopt turns dynamic simulation on, responders must keep moving far from players
    _group enableDynamicSimulation false;
    _units pushBack _unit;
} forEach _crew;

[QEGVAR(vehicles,trafficSpawned), [_vehicle]] call CBA_fnc_serverEvent;
[QEGVAR(spawner,spawned), [_units, -1, "Responder", ["pos", _target], objNull, "", []]] call CBA_fnc_serverEvent;
