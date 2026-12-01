#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * One decision step for a civilian.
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

private _unit = _state get "unit";
private _now = CBA_missionTime;

// Fear fades over time
private _fear = _state get "fear";
if (_fear > 0) then {
    _fear = _fear * 0.5 ^ ((_now - (_state get "fearTime")) / (GVAR(fearHalfLife) * (0.6 + (_state get "bravery"))));
    if (_fear < 0.01) then { _fear = 0 };
    _state set ["fear", _fear];
    _state set ["fearTime", _now];
};

// Captive or unconscious, nothing else matters
if (
    (_unit getVariable ["ace_captives_isHandcuffed", false])
    || {_unit getVariable ["ACE_isUnconscious", false]}
    || {lifeState _unit == "INCAPACITATED"}
) exitWith {
    if ((_state get "reaction") != "captive") then { [_unit, "captive"] call FUNC(react) };
    _state set ["next", _now + 3];
};

{ [_state] call _x } forEach GVAR(hooks);

// Hooks may have started a reaction or removed the civilian
if (isNil {GVAR(states) get (_state get "id")}) exitWith {};

// Sheltering from a hot area
if ((_state get "reaction") == "" && {isNull objectParent _unit}) then {
    if (([getPosATL _unit] call EFUNC(population,getLevel)) >= GVAR(shelterLevel)) then {
        [_unit, "shelter"] call FUNC(react);
    };
};

private _delay = 2;
private _reaction = _state get "reaction";
if (_reaction != "") then {
    private _fnc = (GVAR(reactions) get _reaction) select 0;
    _delay = [_state, "tick", []] call _fnc;
    if (_delay < 0) then {
        [_state] call FUNC(endReaction);
        _delay = 0.5;
    };
} else {
    private _activity = _state get "activity";
    if (_activity == "") then {
        _delay = [_state] call FUNC(nextActivity);
    } else {
        private _entry = GVAR(activities) get _activity;
        _delay = if (isNil "_entry") then { -1 } else { [_state, "tick"] call (_entry select 0) };
        if (_delay < 0) then {
            [_state] call FUNC(endActivity);
            _delay = [_state] call FUNC(nextActivity);
        };
    };
};

_state set ["next", _now + (_delay max 0.25)];

if (missionNamespace getVariable [QEGVAR(debug,text), false]) then {
    _unit setVariable [QEGVAR(debug,text), [_state] call FUNC(debugText), true];
};
