#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds an exclusion zone, civilians will not spawn or walk inside it.
 * Can be called anywhere, the zone is created on the server.
 *
 * Arguments:
 * 0: Area (trigger, marker, location, [center, radius] or area array) <ANY>
 * 1: Zone id to use, generated if empty (default: "") <STRING>
 * 2: Zone type: "exclusion" (no civilians) or "danger" (no emergency services or traffic) (default: "exclusion") <STRING>
 *
 * Return Value:
 * Zone id, "" when called on a client <STRING>
 *
 * Example:
 * ["base_marker"] call synixe_civs_areas_fnc_addExclusion
 *
 * Public: Yes
 */

params [["_input", [], [objNull, "", locationNull, []]], ["_id", "", [""]], ["_type", "exclusion", [""]]];
if !(_type in ["exclusion", "danger"]) exitWith {
    ERROR_1("Invalid zone type %1",_type);
    ""
};

private _area = [_input] call FUNC(toArea);
if (_area isEqualTo []) exitWith {
    ERROR_1("Invalid exclusion zone: %1",_input);
    ""
};

if (!isServer) exitWith {
    [QGVAR(addExclusion), [_area, _id, _type]] call CBA_fnc_serverEvent;
    ""
};

if (_id == "") then {
    _id = format ["%1_%2", _type, GVAR(nextId)];
    GVAR(nextId) = GVAR(nextId) + 1;
};

GVAR(list) = GVAR(list) select { (_x select AREA_ID) != _id };
GVAR(list) pushBack [_id, _type, _area, [], 0, 0, [0, 0]];
publicVariable QGVAR(list);

INFO_3("Added civilian %1 zone %2 at %3",_type,_id,_area select 0);
[QEVENT(areaAdded), [_id]] call CBA_fnc_globalEvent;
_id
