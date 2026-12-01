#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: dispatches pending incidents when their delay is up and the area is safe.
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

// Responses still out, per service
private _out = createHashMap;
{
    if (alive _x && {!(_x getVariable [QGVAR(done), false])}) then {
        private _service = _x getVariable [QGVAR(service), ""];
        _out set [_service, (_out getOrDefault [_service, 0]) + 1];
    };
} forEach (vehicles select { !isNil {_x getVariable QGVAR(service)} });

GVAR(incidents) = GVAR(incidents) select {
    _x params ["_id", "_service", "_pos", "_time", "_state", "_created"];
    private _keep = true;
    if (_state == "pending") then {
        switch (true) do {
            // Nobody around to see it, or waited too long
            case (CBA_missionTime - _created > 1800);
            case (([_pos, _players] call EFUNC(common,distanceToPlayers)) > 3000): { _keep = false };
            case (CBA_missionTime < _time);
            case ((_out getOrDefault [_service, 0]) >= GVAR(maxResponses));
            case ([_pos] call FUNC(isBlocked)): {};
            default {
                if ([_x, _players] call FUNC(dispatch)) then {
                    _out set [_service, (_out getOrDefault [_service, 0]) + 1];
                    _keep = false;
                };
            };
        };
    };
    _keep
};
