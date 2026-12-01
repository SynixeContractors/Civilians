#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Picks and starts the next activity for a civilian.
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * Delay to the next think <NUMBER>
 *
 * Public: No
 */

params ["_state"];

private _role = _state get "role";
private _forced = _state getOrDefault ["forcedActivity", ""];
if (_forced != "") exitWith {
    _state deleteAt "forcedActivity";
    private _delay = [_state, _forced] call FUNC(startActivity);
    if (_delay < 0) then { [_state, "idle"] call FUNC(startActivity) } else { _delay };
};

// Outside working hours: residents go home, everyone else leaves
if !([_role get "hours", dayTime, _state get "hourOffset"] call EFUNC(common,inHours)) exitWith {
    private _fallback = ["leave", "home"] select ((_role get "spawnAt") == "home");
    private _delay = [_state, _fallback] call FUNC(startActivity);
    if (_delay < 0) then { [_state, "idle"] call FUNC(startActivity) } else { _delay };
};

private _names = +(_role get "activities");
private _weights = +(_role get "activityWeights");

// Scared civilians prefer to be at home or out of the area
if ((_state get "fear") > 0.1 || {_state getOrDefault ["preferLeave", false]}) then {
    {
        if (_x in ["home", "leave"]) then { _weights set [_forEachIndex, (_weights select _forEachIndex) * 4] };
    } forEach _names;
};

// Weather and time of day: see weightRain and weightNight in CfgCivActivities
private _rain = (rain * EGVAR(common,rainFactor)) min 1;
private _night = sunOrMoon < 0.5;
{
    private _options = (GVAR(activities) getOrDefault [toLower _x, [{}, createHashMap]]) select 1;
    private _factor = linearConversion [0, 1, _rain, 1, _options getOrDefault ["weightRain", 1], true];
    if (_night) then { _factor = _factor * (_options getOrDefault ["weightNight", 1]) };
    _weights set [_forEachIndex, (_weights select _forEachIndex) * _factor];
} forEach _names;

// Variety: discourage repeating the last activity
private _last = _names find (_state get "lastActivity");
if (_last != -1) then { _weights set [_last, (_weights select _last) * 0.35] };

// Some residents take the car
if (random 1 < (_role get "driveChance") && {"drive" in GVAR(activities)}) then {
    _names pushBack "drive";
    _weights pushBack 1e6;
};

for "_i" from 1 to 4 do {
    private _choice = [_names, _weights] call EFUNC(common,selectWeighted);
    if (isNil "_choice") exitWith {};
    private _delay = [_state, _choice] call FUNC(startActivity);
    if (_delay >= 0) exitWith { _state set ["_chosenDelay", _delay] };
    // Could not do it, do not try again this round
    private _idx = _names find _choice;
    _weights set [_idx, 0];
};

private _delay = _state getOrDefault ["_chosenDelay", -1];
_state deleteAt "_chosenDelay";
if (_delay < 0) then { _delay = [_state, "idle"] call FUNC(startActivity) };
_delay
