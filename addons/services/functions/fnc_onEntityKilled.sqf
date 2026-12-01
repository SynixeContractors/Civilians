#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: deaths and destroyed vehicles call emergency services.
 *
 * Arguments:
 * 0: Killed <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_killed"];

private _pos = getPosATL _killed;
if (_killed isKindOf "CAManBase") exitWith {
    if (IS_MANAGED(_killed) || {side group _killed == civilian}) then {
        ["ems", _pos] call FUNC(request);
        if (([_pos] call EFUNC(common,urbanLevel)) > 0) then { ["police", _pos] call FUNC(request) };
    };
};
if (_killed isKindOf "LandVehicle" || {_killed isKindOf "Air"}) then {
    ["fire", _pos] call FUNC(request);
};
