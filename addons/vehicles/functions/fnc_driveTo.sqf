#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Sends a local driver to a position. Switches on the AI parts driving needs
 * (setupUnit turns them off for civilians), keeps dynamic simulation off the
 * vehicle and everyone in it, and makes the new waypoint the current one: a
 * cleared group keeps waypoint 0 where it spawned, and would otherwise sit on it.
 *
 * Arguments:
 * 0: Driver <OBJECT>
 * 1: Destination <ARRAY>
 * 2: Speed mode (default: "NORMAL") <STRING>
 * 3: Completion radius (default: 30) <NUMBER>
 *
 * Return Value:
 * Waypoint <ARRAY>
 *
 * Example:
 * [driver _car, _pos, "FULL"] call synixe_civs_vehicles_fnc_driveTo
 *
 * Public: No
 */

params ["_unit", "_dest", ["_speed", "NORMAL"], ["_radius", 30]];

private _vehicle = objectParent _unit;
private _group = group _unit;

_unit enableAI "FSM";
_unit enableAI "MOVE";
_unit enableAI "PATH";

// Dynamic simulation freezes cars that spawn far from players
_vehicle enableDynamicSimulation false;
{ (group _x) enableDynamicSimulation false } forEach crew _vehicle;

[_group] call CBA_fnc_clearWaypoints;
private _wp = _group addWaypoint [_dest, 0];
_wp setWaypointType "MOVE";
_wp setWaypointSpeed _speed;
_wp setWaypointBehaviour "CARELESS";
_wp setWaypointCompletionRadius _radius;
_group setCurrentWaypoint _wp;
_group setBehaviour "CARELESS";
_group setSpeedMode _speed;

_vehicle forceFollowRoad true;
_unit doMove _dest;
_wp
