#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the climate of the current terrain: Temperate, Summer, Arid or Winter.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Climate <STRING>
 *
 * Public: Yes
 */

if (!isNil QGVAR(climate)) exitWith { GVAR(climate) };

private _climate = getText (missionConfigFile >> "CfgCivMaps" >> worldName >> "climate");
if (_climate == "") then {
    _climate = getText (configFile >> "CfgCivMaps" >> worldName >> "climate");
};
if (_climate == "") then { _climate = "Temperate" };

// Normalise capitalisation, it is used to build config entry names (unitsWinter)
_climate = (toUpper (_climate select [0, 1])) + (toLower (_climate select [1]));
GVAR(climate) = _climate;
_climate
