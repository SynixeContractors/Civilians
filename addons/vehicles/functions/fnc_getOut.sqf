#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Orders the civilians in a vehicle to get out and wait. Can be called anywhere.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [["_vehicle", objNull, [objNull]]];

{
    if (IS_MANAGED(_x)) then {
        if (local _x) then {
            unassignVehicle _x;
            [_x] orderGetIn false;
            moveOut _x;
            [_x, "stop", [-1]] call EFUNC(brain,react);
        } else {
            [QGVAR(getOut), [_vehicle], _x] call CBA_fnc_targetEvent;
        };
    };
} forEach crew _vehicle;
