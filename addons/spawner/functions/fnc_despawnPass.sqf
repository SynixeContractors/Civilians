#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes dead/deleted civilians from the registry and despawns those far
 * from every player and out of sight. Server only.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _players = call EFUNC(common,players);

GVAR(registry) = GVAR(registry) select {
    _x params ["_unit", "_home", "_areaId"];
    private _keep = true;
    if (isNull _unit || {!alive _unit}) then {
        _keep = false;
    } else {
        private _vehicle = objectParent _unit;
        private _held = (_unit getVariable ["ace_captives_isHandcuffed", false])
            || {!isNull attachedTo _unit}
            || {_unit getVariable [QPVAR(persistent), false]}
            || {!isNull _vehicle && {(crew _vehicle) findIf { isPlayer _x } != -1}};
        if (!_held && {([_unit, _players] call EFUNC(common,distanceToPlayers)) > GVAR(despawnDistance)}) then {
            if !([getPosASL _unit, _players, 2500, _unit] call EFUNC(common,isVisible)) then {
                // Civilian vehicles are cleaned up by the vehicles component with their crew
                if (isNull _vehicle) then {
                    deleteVehicle _unit;
                    _keep = false;
                };
            };
        };
    };
    if (!_keep) then {
        if (!isNull _home) then { _home setVariable [QGVAR(residents), ((_home getVariable [QGVAR(residents), 1]) - 1) max 0] };
        [QEVENT(civDespawned), [_unit, _x select REC_ROLE]] call CBA_fnc_localEvent;
    };
    _keep
};
