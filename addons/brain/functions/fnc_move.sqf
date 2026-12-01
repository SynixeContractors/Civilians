#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Moves a civilian, remembering the target for synixe_civs_brain_fnc_arrived.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Position ATL <ARRAY>
 * 2: Pace: "walk", "run" or "sprint" (default: "walk") <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_state", ["_pos", [0, 0, 0], [[]]], ["_pace", "walk", [""]]];

private _unit = _state get "unit";
// Never walk across water to another island: stay put, the arrival check then moves the activity on
if (!([getPosATL _unit, _pos] call EFUNC(common,isReachable))) then {
    LOG_1("%1 cannot walk to the target, staying put",_unit);
    _pos = getPosATL _unit;
};
[_unit] call EFUNC(common,stopAnim);
_unit enableAI "MOVE";
_unit enableAI "PATH";
_unit setUnitPos "UP";

switch (_pace) do {
    case "walk": {
        _unit forceWalk true;
        _unit forceSpeed -1;
        _unit setSpeedMode "LIMITED";
    };
    case "run": {
        _unit forceWalk false;
        _unit setSpeedMode "FULL";
        _unit forceSpeed ((_state get "runSpeed") * 0.75);
    };
    default {
        _unit forceWalk false;
        _unit setSpeedMode "FULL";
        _unit forceSpeed (_state get "runSpeed");
    };
};

_unit doMove _pos;
_state set ["moveTarget", _pos];
_state set ["moveStart", CBA_missionTime];
