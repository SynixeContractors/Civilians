#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Surrender: hands up (ACE) while held at gunpoint.
 * The gunpoint logic in interact refreshes this with "update" while aimed at.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [pointing player] <ARRAY>
 *
 * Return Value:
 * Delay <NUMBER>
 *
 * Public: No
 */

params ["_state", "_mode", "_args"];

private _unit = _state get "unit";
private _data = _state get "reactData";

switch (_mode) do {
    case "start": {
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle) then {
            unassignVehicle _unit;
            [_unit] orderGetIn false;
            moveOut _unit;
        };
        private _pointer = _args param [0, objNull];
        doStop _unit;
        if (!isNull _pointer) then { _unit setDir (_unit getDir _pointer) };
        [_unit, true] call ACEFUNC(captives,setSurrendered);
        _data set ["lastPointed", CBA_missionTime];
        [QEVENT(civSurrendered), [_unit, _pointer]] call CBA_fnc_globalEvent;
        1
    };
    case "update": {
        _data set ["lastPointed", CBA_missionTime];
    };
    case "tick": {
        if (_unit getVariable ["ace_captives_isHandcuffed", false]) exitWith { -1 };
        // Released a while after nobody points at them any more
        if (CBA_missionTime - (_data get "lastPointed") > 8 + 20 * (1 - (_state get "bravery"))) exitWith { -1 };
        1
    };
    case "end": {
        if (_unit getVariable ["ace_captives_isSurrendering", false]) then {
            [_unit, false] call ACEFUNC(captives,setSurrendered);
        };
        _state set ["preferLeave", true];
        _state set ["fear", (_state get "fear") max (GVAR(panicThreshold) * 0.5)];
    };
};
