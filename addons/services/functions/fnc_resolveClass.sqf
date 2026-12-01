#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Resolves a service unit/vehicle type to a class for the current nation.
 *
 * Arguments:
 * 0: Type ("Citizen_Paramedic", "police:Policeman" or a class name) <STRING>
 *
 * Return Value:
 * Class, "" if it does not exist <STRING>
 *
 * Public: No
 */

params ["_type"];

if (isClass (configFile >> "CfgVehicles" >> _type)) exitWith { _type };
private _nation = call EFUNC(common,getNation);
private _class = if ((_type select [0, 7]) == "police:") then {
    format ["synixe_factions_police_%1_%2_%3", _nation, GVAR(policeSide), _type select [7]]
} else {
    format ["synixe_factions_civilians_%1_%2", _type, _nation]
};
if (isClass (configFile >> "CfgVehicles" >> _class)) exitWith { _class };
WARNING_2("Service type %1 does not exist for %2",_type,_nation);
""
