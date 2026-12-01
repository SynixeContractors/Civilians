#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activates hidden insurgents in an area, or a share of all civilians there.
 * Can be called anywhere.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Radius <NUMBER>
 * 2: Share of ordinary civilians that also take up arms (default: 0) <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getMarkerPos "ambush", 200, 0.2] call synixe_civs_hostile_fnc_activateInsurgents
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[]]], ["_radius", 100, [0]], ["_share", 0, [0]]];

if (!isServer) exitWith {
    [QGVAR(activateArea), _this] call CBA_fnc_serverEvent;
};

{
    private _unit = _x;
    private _idx = EGVAR(spawner,registry) findIf { (_x select 0) == _unit };
    private _flags = createHashMapFromArray ([[], (EGVAR(spawner,registry) select _idx) select 5] select (_idx != -1));
    if ((_flags getOrDefault ["insurgent", false]) || {random 1 < _share}) then {
        [_unit] call FUNC(activateInsurgent);
    };
} forEach (([] call EFUNC(spawner,getCivs)) select { (_x distance2D _pos) < _radius });
