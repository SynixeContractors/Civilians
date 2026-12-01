#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns how available a role is right now (0..1), from its hours, light and weather.
 *
 * Arguments:
 * 0: Role <HASHMAP>
 *
 * Return Value:
 * Availability <NUMBER>
 *
 * Public: No
 */

params [["_role", createHashMap, [createHashMap]]];

if !(_role getOrDefault ["valid", false]) exitWith { 0 };
if !([_role get "hours"] call FUNC(inHours)) exitWith { 0 };
if !(_role get "outdoor") exitWith { 1 };

private _rain = rain * GVAR(rainFactor);
if (_rain > (_role get "maxRain")) exitWith { 0 };

private _factor = 1 - _rain * 0.5;
if (sunOrMoon < 0.5) then {
    _factor = _factor * GVAR(nightFactor);
};
_factor
