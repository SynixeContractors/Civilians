#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Loads activities (CfgCivActivities) and reactions (CfgCivReactions) from config.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if (!isNil QGVAR(registryLoaded)) exitWith {};
GVAR(registryLoaded) = true;

{
    private _fnc = missionNamespace getVariable [getText (_x >> "function"), {}];
    GVAR(reactions) set [toLower configName _x, [_fnc, getNumber (_x >> "priority"), getText (_x >> "status")]];
} forEach ("true" configClasses (configFile >> "CfgCivReactions"));

{
    private _name = toLower configName _x;
    if !(_name in GVAR(activities)) then {
        private _fnc = missionNamespace getVariable [getText (_x >> "function"), {}];
        [_name, _fnc, createHashMapFromArray [
            ["status", getText (_x >> "status")],
            ["indoor", getNumber (_x >> "indoor") > 0],
            ["weightRain", [1, getNumber (_x >> "weightRain")] select isNumber (_x >> "weightRain")],
            ["weightNight", [1, getNumber (_x >> "weightNight")] select isNumber (_x >> "weightNight")]
        ]] call FUNC(registerActivity);
    };
} forEach ("true" configClasses (configFile >> "CfgCivActivities"));
