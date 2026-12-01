#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: a civilian is being aimed at. Decides once per episode whether
 * they put their hands up or run. Drivers stop first.
 *
 * Arguments:
 * 0: Civilian <OBJECT>
 * 1: Player <OBJECT>
 * 2: Seconds aimed <NUMBER>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_civ", "_player", ["_duration", 0]];

if (!local _civ) exitWith {};
private _state = [_civ] call EFUNC(brain,getState);
if (_state isEqualTo createHashMap) exitWith {};

private _reaction = _state get "reaction";
if (_reaction == "surrender") exitWith { [_civ, "surrender", [_player]] call EFUNC(brain,react) };
if (_reaction == "captive") exitWith {};

private _vehicle = objectParent _civ;
if (!isNull _vehicle) exitWith {
    if (driver _vehicle == _civ && {_reaction != "stop"}) then { [_civ, "stop", [-1]] call EFUNC(brain,react) };
    // Held at gunpoint long enough: everyone out, hands up
    if (_duration > 4) then { [_civ, "surrender", [_player]] call EFUNC(brain,react) };
};

private _last = _state getOrDefault ["gunpointTime", -100];
_state set ["gunpointTime", CBA_missionTime];
if (CBA_missionTime - _last > 15) then {
    _state set ["gunpointRuns", random 1 < ((_state get "bravery") * 0.45)];
};

if (_state get "gunpointRuns") then {
    [_civ, 0.9, getPosATL _player, "other"] call EFUNC(brain,addFear);
} else {
    [_civ, "surrender", [_player]] call EFUNC(brain,react);
};
