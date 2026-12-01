#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Spawns civilians on demand, ignoring limits and visibility. Can be called anywhere.
 *
 * Arguments:
 * 0: Position ATL <ARRAY>
 * 1: Role (default: "Pedestrian") <STRING>
 * 2: Count (default: 1) <NUMBER>
 * 3: Radius to spread them in (default: 10) <NUMBER>
 * 4: Activity to start with, "" for normal behaviour (default: "") <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPosATL player, "Construction", 4, 20] call synixe_civs_spawner_fnc_spawn
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_role", "Pedestrian", [""]], ["_count", 1, [0]], ["_radius", 10, [0]], ["_activity", "", [""]]];

if (!isServer) exitWith {
    [QGVAR(spawnRequest), _this] call CBA_fnc_serverEvent;
};

private _area = [_pos, _radius max 5, _radius max 5, 0, false];
for "_i" from 1 to _count do {
    private _spot = [_area] call EFUNC(common,randomPosInArea);
    if (_spot isEqualTo []) then { _spot = _pos };
    [createHashMapFromArray [
        ["role", _role],
        ["pos", _spot],
        ["dir", random 360],
        ["anchor", ["area", _area, ""]],
        ["home", objNull],
        ["indoor", false],
        ["areaId", ""],
        ["activity", _activity]
    ]] call FUNC(request);
};
