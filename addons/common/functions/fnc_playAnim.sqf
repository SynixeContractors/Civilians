#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Plays an ambient animation set (CfgCivAnims) or a single animation on a local unit.
 * Looping sets keep cycling until synixe_civs_common_fnc_stopAnim is called.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Set or animation name <STRING>
 *
 * Return Value:
 * Started <BOOL>
 *
 * Example:
 * [_civ, "SitGround"] call synixe_civs_common_fnc_playAnim
 *
 * Public: Yes
 */

params [["_unit", objNull, [objNull]], ["_set", "", [""]]];

if (!local _unit || {!alive _unit}) exitWith { false };

private _entry = GVAR(anims) get toLower _set;
private _anims = [];
private _loop = false;
private _blend = false;
if (isNil "_entry") then {
    if (isClass (configFile >> "CfgMovesMaleSdr" >> "States" >> _set)) then { _anims = [_set]; _blend = true };
} else {
    _entry params ["_setAnims", "_setLoop", "_setBlend"];
    _anims = _setAnims;
    _loop = _setLoop;
    _blend = _setBlend;
};
if (_anims isEqualTo []) exitWith { false };

[_unit, false] call FUNC(stopAnim);

// Sets connected to standing play their way in, the rest have no path and snap
private _anim = selectRandom _anims;
[_unit, _anim, [0, 1.5] select _blend] call FUNC(transition);
_unit setVariable [QGVAR(anim), [_anims, CBA_missionTime, _blend, _anim]];

if (_loop) then {
    private _eh = _unit addEventHandler ["AnimDone", {
        params ["_unit"];
        private _data = _unit getVariable [QGVAR(anim), []];
        if (_data isEqualTo [] || {!alive _unit}) exitWith {
            _unit removeEventHandler [_thisEvent, _thisEventHandler];
        };
        _data params ["_anims", "_last", "", "_current"];
        // Looping states raise AnimDone every cycle, only change now and then
        if (CBA_missionTime - _last < 4) exitWith {};
        _data set [1, CBA_missionTime];
        private _next = _current;
        if (count _anims > 1 && {random 1 < 0.4}) then { _next = selectRandom (_anims - [_current]) };
        // A cycle ending in a different state means something else took over
        if (_next == _current && {(animationState _unit) == toLower _current}) exitWith {};
        _data set [3, _next];
        // Change at the end of a cycle, blending if the two connect
        [_unit, _next, 0.5] call FUNC(transition);
    }];
    _unit setVariable [QGVAR(animEH), _eh];
};

true
