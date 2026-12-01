#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the nation civilians belong to.
 * Order: CBA setting, mission CfgCivMaps, mod CfgCivMaps, "Altian".
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Nation class name <STRING>
 *
 * Example:
 * call synixe_civs_common_fnc_getNation
 *
 * Public: Yes
 */

if (!isNil QGVAR(nation)) exitWith { GVAR(nation) };

private _candidates = [
    missionNamespace getVariable [QEGVAR(main,nation), ""],
    getText (missionConfigFile >> "CfgCivMaps" >> worldName >> "nation"),
    getText (configFile >> "CfgCivMaps" >> worldName >> "nation"),
    "Altian"
];

private _nation = "Altian";
{
    if (_x != "" && {isClass (configFile >> "CfgCivNations" >> _x)}) exitWith {
        _nation = configName (configFile >> "CfgCivNations" >> _x);
    };
    if (_x != "") then {
        WARNING_1("Unknown nation '%1'",_x);
    };
} forEach _candidates;

// Only cache once settings are known, an early call must not pin the default
if (!isNil QEGVAR(main,nation)) then { GVAR(nation) = _nation };
INFO_2("Civilian nation for %1: %2",worldName,_nation);
_nation
