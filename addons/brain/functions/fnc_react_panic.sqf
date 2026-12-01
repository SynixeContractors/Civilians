#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Panic: get away from the threat and hide until calm.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [threat position] <ARRAY>
 *
 * Return Value:
 * Delay <NUMBER>
 *
 * Public: No
 */

params ["_state", "_mode", "_args"];

private _unit = _state get "unit";
private _data = _state get "reactData";
private _threat = _args param [0, _state get "threatPos"];
if (_threat isEqualTo []) then { _threat = getPosATL _unit };

private _fnc_plan = {
    private _vehicle = objectParent _unit;
    if (!isNull _vehicle) exitWith {
        // Drivers who can get away keep driving, everyone else bails out
        if (driver _vehicle == _unit && {canMove _vehicle} && {speed _vehicle > 15} && {(_vehicle distance2D _threat) > 60}) then {
            _vehicle limitSpeed 200;
            _unit setSpeedMode "FULL";
            _vehicle setVariable [QGVAR(fleeing), CBA_missionTime + 30];
            _data set ["phase", "drive"];
            _data set ["until", CBA_missionTime + 30];
        } else {
            {
                if (IS_MANAGED(_x)) then {
                    unassignVehicle _x;
                    [_x] orderGetIn false;
                    moveOut _x;
                };
            } forEach crew _vehicle;
            _data set ["phase", "replan"];
        };
    };

    // Already indoors: stay put and hide
    if (!isNull ([_unit] call EFUNC(common,isInBuilding))) exitWith {
        _data set ["phase", "hidden"];
        _data set ["until", CBA_missionTime + 30 + random 60];
        doStop _unit;
        _unit setUnitPos "MIDDLE";
        [_unit, "Hide"] call EFUNC(common,playAnim);
    };

    private _threatDist = _unit distance2D _threat;
    // Too close to run, hit the ground
    if (_threatDist < 25 && {random 1 > (_state get "bravery")}) exitWith {
        doStop _unit;
        _unit setUnitPos "DOWN";
        _data set ["phase", "down"];
        _data set ["until", CBA_missionTime + 20 + random 40];
    };

    // A building away from the threat
    private _best = objNull;
    private _bestScore = 1e10;
    {
        private _positions = _x buildingPos -1;
        if (count _positions >= 1 && {!isObjectHidden _x} && {alive _x}) then {
            private _score = (_unit distance2D _x) - 0.6 * (_threat distance2D _x);
            if (_score < _bestScore && {(_threat distance2D _x) > (_threatDist * 0.7)}) then {
                _best = _x;
                _bestScore = _score;
            };
        };
    } forEach (nearestObjects [_unit, ["House"], 70]);

    if (!isNull _best) exitWith {
        private _positions = _best buildingPos -1;
        _positions = _positions apply { [_x distance2D _threat, _x] };
        _positions sort false;
        [_state, (_positions select 0) select 1, "sprint"] call FUNC(move);
        _data set ["phase", "run"];
        _data set ["indoor", true];
    };

    // Open ground: run away, then hide
    // Run away on land the civilian can walk to, never into water or across to another island
    private _away = (_threat getDir _unit) + random [-45, 0, 45];
    private _target = getPosATL _unit;
    for "_i" from 1 to 6 do {
        private _try = _unit getPos [100 + random 120 - (_i - 1) * 15, _away + (_i - 1) * 30 * ((_i mod 2) * 2 - 1)];
        if (!surfaceIsWater _try && {!([_try] call EFUNC(areas,isExcluded))} && {[getPosATL _unit, _try] call EFUNC(common,isReachable)}) exitWith {
            _target = _try;
        };
    };
    [_state, _target, "sprint"] call FUNC(move);
    _data set ["phase", "run"];
    _data set ["indoor", false];
};

switch (_mode) do {
    case "start": {
        [_unit] call EFUNC(common,stopAnim);
        _state set ["threatPos", _threat];
        call _fnc_plan;

        if (GVAR(contagion)) then {
            {
                _x params ["_other"];
                if (_other != _unit && {alive _other} && {(_other distance2D _unit) < 20}) then {
                    private _otherState = GVAR(states) getOrDefault [_x select 1, createHashMap];
                    if ((_otherState getOrDefault ["reaction", ""]) != "panic") then {
                        [_other, 0.3, _threat, "other"] call FUNC(addFear);
                    };
                };
            } forEach GVAR(civs);
        };
        [QEVENT(civPanicked), [_unit, _threat]] call CBA_fnc_globalEvent;
        0.5
    };
    case "update": {
        _state set ["threatPos", _threat];
        // A new threat close to a civilian hiding in the open: run again
        if ((_data getOrDefault ["phase", ""]) in ["hidden", "down"] && {!(_data getOrDefault ["indoor", false])} && {(_unit distance2D _threat) < 20}) then {
            [_unit] call EFUNC(common,stopAnim);
            _unit setUnitPos "UP";
            call _fnc_plan;
        };
        _data set ["until", (_data getOrDefault ["until", 0]) max (CBA_missionTime + 20)];
    };
    case "tick": {
        switch (_data getOrDefault ["phase", "replan"]) do {
            case "replan": {
                if (isNull objectParent _unit) then { call _fnc_plan };
                1
            };
            case "drive": {
                if (CBA_missionTime > (_data get "until") || {isNull objectParent _unit}) exitWith { -1 };
                2
            };
            case "run": {
                if ([_state, 2.5, 60] call FUNC(arrived)) then {
                    doStop _unit;
                    _unit forceSpeed -1;
                    _data set ["phase", "hidden"];
                    _data set ["until", CBA_missionTime + 30 + random 60];
                    _unit setUnitPos "MIDDLE";
                    [_unit, "Hide"] call EFUNC(common,playAnim);
                };
                1
            };
            default {
                // hidden or down: wait until calm
                if (CBA_missionTime > (_data get "until") && {(_state get "fear") < GVAR(panicThreshold) * 0.3}) exitWith { -1 };
                3
            };
        };
    };
    case "end": {
        _unit setUnitPos "AUTO";
        _unit forceSpeed -1;
        _unit forceWalk false;
        private _vehicle = objectParent _unit;
        if (!isNull _vehicle) then { _vehicle setVariable [QGVAR(fleeing), nil] };
        // Shaken civilians head home or away afterwards
        _state set ["preferLeave", true];
    };
};
