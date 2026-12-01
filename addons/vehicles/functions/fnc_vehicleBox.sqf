#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: half width, half length and height of a vehicle class, measured once
 * with a local vehicle and cached.
 *
 * Arguments:
 * 0: Vehicle class <STRING>
 *
 * Return Value:
 * [half width, half length, height] <ARRAY>
 *
 * Example:
 * ["C_Offroad_01_F"] call synixe_civs_vehicles_fnc_vehicleBox
 *
 * Public: No
 */

params ["_class"];

if (isNil QGVAR(boxes)) then { GVAR(boxes) = createHashMap };
private _box = GVAR(boxes) get _class;
if (isNil "_box") then {
    private _probe = _class createVehicleLocal [0, 0, 1000];
    (0 boundingBoxReal _probe) params ["_min", "_max"];
    deleteVehicle _probe;
    _box = [
        ((_max select 0) - (_min select 0)) / 2,
        ((_max select 1) - (_min select 1)) / 2,
        ((_max select 2) - (_min select 2)) min 2.5
    ];
    GVAR(boxes) set [_class, _box];
};
_box
