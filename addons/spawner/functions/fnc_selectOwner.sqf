#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Picks the machine a new civilian should live on: the least busy healthy
 * headless client, otherwise the server.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Owner id, -1 if no machine can take more <NUMBER>
 *
 * Public: No
 */

private _best = -1;
private _bestCount = 1e10;
{
    _y params ["_fps", "_count", "_time"];
    if (_x != 2 && {GVAR(useHeadless)} && {CBA_missionTime - _time < 30} && {_fps >= GVAR(minFps)} && {_count < _bestCount}) then {
        _best = _x;
        _bestCount = _count;
    };
} forEach GVAR(owners);

if (_best != -1) exitWith {
    // Count the request right away so bursts spread over HCs
    private _stats = GVAR(owners) get _best;
    _stats set [1, (_stats select 1) + 1];
    _best
};
if (diag_fps >= GVAR(minFps)) exitWith { 2 };
-1
