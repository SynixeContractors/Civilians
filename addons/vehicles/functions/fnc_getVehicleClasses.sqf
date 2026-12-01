#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the civilian vehicle classes for the current nation.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * [classes, weights] <ARRAY>
 *
 * Public: Yes
 */

if (!isNil QGVAR(classes)) exitWith { GVAR(classes) };

private _nation = call EFUNC(common,getNation);
private _classes = [];
private _weights = [];
{
    private _class = if (isClass (configFile >> "CfgVehicles" >> _x)) then { _x } else { format ["synixe_factions_civilians_%1_%2", _x, _nation] };
    private _cfg = configFile >> "CfgVehicles" >> _class;
    if (isClass _cfg) then {
        _classes pushBack configName _cfg;
        _weights pushBack _y;
    } else {
        WARNING_2("Civilian vehicle type %1 does not exist for %2",_x,_nation);
    };
} forEach ([GVAR(types)] call EFUNC(common,parseWeights));

if (_classes isEqualTo []) then {
    WARNING("No civilian vehicle types available, using vanilla vehicles");
    _classes = ["C_Hatchback_01_F", "C_Offroad_01_F", "C_SUV_01_F", "C_Van_01_transport_F"];
    _weights = [3, 3, 2, 1];
};

GVAR(classes) = [_classes, _weights];
GVAR(classes)
