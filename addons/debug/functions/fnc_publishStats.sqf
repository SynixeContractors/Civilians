#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: publishes statistics for the overlay and for missions.
 * synixe_civs_debug_stats: [civilians, pending, owners [[id, fps, count]], traffic, parked, protests, incidents]
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _owners = (keys EGVAR(spawner,owners)) apply { private _stats = EGVAR(spawner,owners) get _x; [_x, round (_stats select 0), _stats select 1] };
GVAR(stats) = [
    count EGVAR(spawner,registry),
    count EGVAR(spawner,pending),
    _owners,
    count EGVAR(vehicles,trafficList),
    { !isNull (_x select 2) } count values EGVAR(vehicles,spots),
    count EGVAR(hostile,protests),
    count EGVAR(services,incidents)
];
publicVariable QGVAR(stats);
