#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes a civilian area or exclusion zone.
 *
 * Arguments:
 * 0: Area id <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["area_0"] call synixe_civs_areas_fnc_remove
 *
 * Public: Yes
 */

params [["_id", "", [""]]];

if (!isServer) exitWith {
    [QGVAR(remove), [_id]] call CBA_fnc_serverEvent;
};

private _count = count GVAR(list);
GVAR(list) = GVAR(list) select { (_x select AREA_ID) != _id };
if (count GVAR(list) == _count) exitWith {};

publicVariable QGVAR(list);
INFO_1("Removed civilian area %1",_id);
[QEVENT(areaRemoved), [_id]] call CBA_fnc_globalEvent;
