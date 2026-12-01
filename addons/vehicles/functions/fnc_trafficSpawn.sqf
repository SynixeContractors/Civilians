#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: creates a traffic vehicle with its driver and passengers.
 *
 * Arguments:
 * 0: Class <STRING>
 * 1: Position ATL <ARRAY>
 * 2: Direction <NUMBER>
 * 3: Destination <ARRAY>
 * 4: Mode "through" or "park" <STRING>
 * 5: Parking spot id <STRING>
 * 6: Passengers <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_class", "_pos", "_dir", "_destination", "_mode", "_spot", "_passengers"];

private _vehicle = createVehicle [_class, _pos, [], 0, "CAN_COLLIDE"];
if (isNull _vehicle) exitWith {};
_vehicle setDir _dir;
_vehicle setPosATL _pos;
clearItemCargoGlobal _vehicle;
clearWeaponCargoGlobal _vehicle;
clearMagazineCargoGlobal _vehicle;
clearBackpackCargoGlobal _vehicle;
_vehicle setFuel random [0.3, 0.6, 1];
_vehicle setVariable [QPVAR(civVehicle), true, true];
_vehicle forceFollowRoad true;
_vehicle enableDynamicSimulation false;

private _driver = ["Driver", _pos getPos [5, _dir + 90], _dir] call EFUNC(spawner,createCiv);
if (isNull _driver) exitWith { deleteVehicle _vehicle };
_driver moveInDriver _vehicle;

private _state = [_driver, "Driver", ["pos", _destination]] call EFUNC(brain,adopt);
_state set ["driveDest", _destination];
_state set ["driveMode", _mode];
_state set ["driveSpot", _spot];
_state set ["forcedActivity", "drive"];

private _units = [_driver];
for "_i" from 1 to (_passengers min (_vehicle emptyPositions "Cargo")) do {
    private _passenger = ["Pedestrian", _pos getPos [5, _dir - 90], _dir] call EFUNC(spawner,createCiv);
    if (!isNull _passenger) then {
        _passenger moveInCargo _vehicle;
        private _pstate = [_passenger, "Pedestrian", ["pos", _destination]] call EFUNC(brain,adopt);
        _pstate set ["companion", _driver];
        _pstate set ["forcedActivity", "ride"];
        _units pushBack _passenger;
    };
};

[QGVAR(trafficSpawned), [_vehicle]] call CBA_fnc_serverEvent;
[QEGVAR(spawner,spawned), [_units, -1, "Driver", ["pos", _destination], objNull, "", []]] call CBA_fnc_serverEvent;
