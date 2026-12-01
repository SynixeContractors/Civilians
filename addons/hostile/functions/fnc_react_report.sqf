#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Informant: walk off out of the target's sight, make a call, report the players.
 * Interrupted (surrender, panic, captive, killed) before the end, nothing is reported.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [target player] <ARRAY>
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
        if (!isNull objectParent _unit) exitWith { -1 };
        private _target = _args param [0, objNull];
        if (isNull _target) exitWith { -1 };
        _data set ["target", _target];
        // Casually put some distance and cover between them
        private _pos = (getPosATL _unit) getPos [15 + random 25, (_target getDir _unit) + random [-70, 0, 70]];
        [_state, _pos, "walk"] call EFUNC(brain,move);
        _data set ["phase", "away"];
        2
    };
    case "update": {};
    case "tick": {
        private _target = _data get "target";
        if (isNull _target || {!alive _target}) exitWith { -1 };
        switch (_data get "phase") do {
            case "away": {
                if ([_state, 3, 45] call EFUNC(brain,arrived)) then {
                    doStop _unit;
                    _unit forceWalk false;
                    _unit setDir (_target getDir _unit);
                    if (isClass (configFile >> "CfgVehicles" >> "Land_MobilePhone_smart_F")) then {
                        private _phone = "Land_MobilePhone_smart_F" createVehicle [0, 0, 0];
                        _phone attachTo [_unit, [0, 0, 0], "righthand", true];
                        _data set ["phone", _phone];
                    };
                    [_unit, "Talk"] call EFUNC(common,playAnim);
                    _unit setRandomLip true;
                    _data set ["phase", "call"];
                    _data set ["until", CBA_missionTime + GVAR(informantDelay) * random [0.6, 1, 1.5]];
                };
                2
            };
            case "call": {
                if (CBA_missionTime < (_data get "until")) exitWith { 2 };
                [QGVAR(reveal), [_target, getPosATL _target, GVAR(informantSide)]] call CBA_fnc_globalEvent;
                [QEVENT(informantReported), [_unit, _target, getPosATL _target]] call CBA_fnc_globalEvent;
                _state set ["reportCooldown", CBA_missionTime + 240 + random 240];
                -1
            };
            default { -1 };
        };
    };
    case "end": {
        _unit setRandomLip false;
        _unit forceWalk false;
        deleteVehicle (_data getOrDefault ["phone", objNull]);
        _state set ["reportCooldown", (_state getOrDefault ["reportCooldown", 0]) max (CBA_missionTime + 60)];
    };
};
