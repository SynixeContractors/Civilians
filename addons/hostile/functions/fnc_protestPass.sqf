#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: keeps protests filled with protesters, ends them on time, and
 * disperses them when enough protesters panic.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

{
    _x params ["_id", "_pos", "_radius", "_size", "_intensity", "_end"];
    if (CBA_missionTime > _end) then {
        [_id] call FUNC(stopProtest);
        continue;
    };

    private _protesters = (allUnits inAreaArray [_pos, _radius + 40, _radius + 40, 0, false]) select {
        IS_MANAGED(_x) && {alive _x} && {(_x getVariable [VAR_STATUS, ""]) in ["protesting", "panic"]}
    };
    private _panicked = { (_x getVariable [VAR_STATUS, ""]) == "panic" } count _protesters;
    private _dead = { !alive _x && {IS_MANAGED(_x)} } count (_pos nearObjects ["CAManBase", _radius + 20]);

    // Violent crowds take more to break up
    if (count _protesters >= 3 && {_panicked > (count _protesters) * (0.25 + 0.15 * _intensity)} || {_dead >= 4 - _intensity}) then {
        [_id, true] call FUNC(stopProtest);
        continue;
    };

    // Bring more people in while players are around
    private _players = call EFUNC(common,players);
    if ((count _protesters) < _size && {([_pos, _players] call EFUNC(common,distanceToPlayers)) < EGVAR(spawner,despawnDistance)}) then {
        private _from = _pos getPos [_radius + 120 + random 80, random 360];
        if (!surfaceIsWater _from && {!([AGLToASL _from, _players, 1500] call EFUNC(common,isVisible))}) then {
            [_from, "Protester", 1 + floor random 3, 20, "protest"] call EFUNC(spawner,spawn);
        };
    };
} forEach +GVAR(protests);
