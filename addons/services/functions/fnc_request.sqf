#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Calls an emergency service to a position. Can be called anywhere.
 * Ignored if the service is disabled, already on its way nearby, or the area
 * was served recently. Dispatch waits while the area is blocked (danger zone, heat).
 *
 * Arguments:
 * 0: Service: "ems", "fire" or "police" <STRING>
 * 1: Position <ARRAY>
 * 2: Ignore cooldown and duplicates (default: false) <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["police", getPosATL _car] call synixe_civs_services_fnc_request
 *
 * Public: Yes
 */

params [["_service", "", [""]], ["_pos", [0, 0, 0], [[]]], ["_force", false, [false]]];

if (!isServer) exitWith {
    [QGVAR(request), _this] call CBA_fnc_serverEvent;
};

_service = toLower _service;
if !(_service in ["ems", "fire", "police"]) exitWith { WARNING_1("Unknown service %1",_service) };
if !(missionNamespace getVariable [format ["%1_%2", QUOTE(ADDON), _service], false]) exitWith {};

private _key = _service + str CELL_KEY(_pos);
private _skip = !_force && {
    CBA_missionTime - (GVAR(recent) getOrDefault [_key, -1e6]) < GVAR(cooldown)
    || {(GVAR(incidents) findIf { (_x select 1) == _service && {((_x select 2) distance2D _pos) < 200} }) != -1}
};
if (_skip) exitWith {};

private _id = GVAR(nextIncident);
GVAR(nextIncident) = _id + 1;
GVAR(recent) set [_key, CBA_missionTime];
GVAR(incidents) pushBack [_id, _service, _pos, CBA_missionTime + GVAR(delay) * random [0.4, 1, 1.6], "pending", CBA_missionTime];
[QEVENT(responseRequested), [_service, _pos, _id]] call CBA_fnc_globalEvent;
