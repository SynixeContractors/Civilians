#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: passenger. Sits in the vehicle, follows the driver out.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 *
 * Return Value:
 * Delay / can <NUMBER|BOOL>
 *
 * Public: No
 */

params ["_state", "_mode"];

private _unit = _state get "unit";

switch (_mode) do {
    case "can": { !isNull objectParent _unit };
    case "start": { 3 };
    case "tick": {
        private _vehicle = objectParent _unit;
        if (isNull _vehicle) exitWith { -1 };
        private _driver = driver _vehicle;
        if (isNull _driver || {!alive _driver}) exitWith {
            unassignVehicle _unit;
            [_unit] orderGetIn false;
            moveOut _unit;
            -1
        };
        3
    };
    case "end": {};
};
