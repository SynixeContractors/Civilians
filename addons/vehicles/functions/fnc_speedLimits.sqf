#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: applies speed limits to local civilian drivers.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

{
    _x params ["_unit"];
    private _vehicle = objectParent _unit;
    if (!isNull _vehicle && {driver _vehicle == _unit}) then {
        private _state = EGVAR(brain,states) getOrDefault [_x select 1, createHashMap];
        private _reaction = _state getOrDefault ["reaction", ""];
        if (_reaction == "" && {CBA_missionTime > (_vehicle getVariable [QEGVAR(brain,fleeing), 0])}) then {
            _vehicle limitSpeed ([getPosATL _vehicle] call FUNC(speedLimitAt));
        };
    };
} forEach EGVAR(brain,civs);
