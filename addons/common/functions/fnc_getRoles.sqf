#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns all spawnable (scope 2) roles, resolved.
 *
 * Arguments:
 * 0: Only roles with this spawnAt value, "" for any (default: "") <STRING>
 *
 * Return Value:
 * Roles <ARRAY of HASHMAP>
 *
 * Public: Yes
 */

params [["_spawnAt", "", [""]]];

if (isNil QGVAR(allRoles)) then {
    GVAR(allRoles) = ("getNumber (_x >> 'scope') == 2" configClasses (configFile >> "CfgCivRoles")) apply {
        [configName _x] call FUNC(getRole)
    } select { _x getOrDefault ["valid", false] };
};

if (_spawnAt == "") exitWith { GVAR(allRoles) };
GVAR(allRoles) select { (_x get "spawnAt") == _spawnAt }
