#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds a filter that can veto ambient civilian spawns. Server only.
 * The code receives [slot] (HashMap: role, pos, dir, anchor, home, indoor, areaId)
 * and returns false to block the spawn.
 *
 * Arguments:
 * 0: Code <CODE>
 *
 * Return Value:
 * None
 *
 * Example:
 * [{ params ["_slot"]; !((_slot get "pos") inArea "no_civs_marker") }] call synixe_civs_spawner_fnc_addSpawnFilter
 *
 * Public: Yes
 */

params [["_code", {}, [{}]]];
GVAR(filters) pushBack _code;
