#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Brain hook: informants watch for players, insurgents wait for their moment,
 * and civilians near a protest may join it.
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_state"];

private _now = CBA_missionTime;
if (_now < (_state getOrDefault ["hostileNext", 0])) exitWith {};
_state set ["hostileNext", _now + 3 + random 2];

private _unit = _state get "unit";
private _flags = _state get "flags";
private _reaction = _state get "reaction";
if (_reaction in ["captive", "surrender", "panic", "report"]) exitWith {};

// Hidden insurgents
if (_flags getOrDefault ["insurgent", false]) exitWith {
    if !(_state getOrDefault ["armed", false]) then {
        _state set ["armed", true];
        // Spare magazines hidden on them, found when searched
        private _pick = selectRandom ((GVAR(insurgentWeapons) splitString ", ") apply { _x splitString ":" });
        if (!isNil "_pick") then {
            _state set ["weapon", _pick];
            _unit addItemToUniform (_pick param [1, ""]);
        };
    };
    private _enemy = SIDE_OF(GVAR(insurgentSide));
    private _targets = (_unit nearEntities ["CAManBase", GVAR(insurgentRange)]) select {
        isPlayer _x && {alive _x} && {[side group _x, _enemy] call BIS_fnc_sideIsEnemy}
    };
    if (_targets isEqualTo []) exitWith {};
    private _chance = GVAR(insurgentAggression) * (1 + GVAR(heatBoost) * ([getPosATL _unit] call EFUNC(population,getLevel)));
    // More likely when nobody is watching them
    if ((_targets findIf { acos ((eyeDirection _x) vectorCos ((eyePos _unit) vectorDiff (eyePos _x))) < 30 }) == -1) then { _chance = _chance * 2 };
    if (random 1 < _chance) then { [_unit] call FUNC(activateInsurgent) };
};

// Informants
if (_flags getOrDefault ["informant", false]) exitWith {
    if (_reaction != "" || {_now < (_state getOrDefault ["reportCooldown", 0])}) exitWith {};
    private _side = SIDE_OF(GVAR(informantSide));
    private _eye = eyePos _unit;
    private _spotted = (_unit nearEntities ["CAManBase", GVAR(informantRange)]) select {
        isPlayer _x && {alive _x} && {[side group _x, _side] call BIS_fnc_sideIsEnemy}
        && {([_unit, "VIEW", vehicle _x] checkVisibility [_eye, eyePos _x]) > 0.4}
    };
    if (_spotted isNotEqualTo []) then {
        [_unit, "report", [selectRandom _spotted]] call EFUNC(brain,react);
    };
};

// Join a protest nearby
if (_reaction == "" && {GVAR(protests) isNotEqualTo []} && {!((_state get "activity") in ["protest", "leave", "drive"])}) then {
    private _pos = getPosATL _unit;
    private _idx = GVAR(protests) findIf { (_x select PROTEST_STATE) == "active" && {(_pos distance2D (_x select PROTEST_POS)) < 250} };
    if (_idx != -1 && {random 1 < 0.1 + 0.4 * (_state get "bravery")}) then {
        [_unit, "protest", [["protest", (GVAR(protests) select _idx) select PROTEST_ID]]] call EFUNC(brain,doActivity);
    };
};
