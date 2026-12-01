#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: spend time at home, indoors. Long stays at night.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 *
 * Return Value:
 * Delay / can <NUMBER|BOOL>
 *
 * Public: No
 */

params ["_state", "_mode"];

private _unit = _state get "unit";
private _data = _state get "actData";
private _home = _state get "home";

switch (_mode) do {
    case "can": { !isNull _home && {alive _home} && {isNull objectParent _unit} };
    case "start": {
        private _positions = _home buildingPos -1;
        if (_positions isEqualTo []) exitWith { -1 };
        private _pos = selectRandom _positions;
        if ((_unit distance _pos) < 2) then {
            _data set ["phase", "stay"];
            _data set ["arrived", true];
        } else {
            [_state, _pos, "walk"] call EFUNC(brain,move);
            _data set ["phase", "go"];
        };
        1
    };
    case "tick": {
        if ((_data get "phase") == "go") exitWith {
            if ([_state, 1.5, 150] call EFUNC(brain,arrived)) then { _data set ["phase", "stay"] };
            2
        };
        if !(_data getOrDefault ["settled", false]) exitWith {
            _data set ["settled", true];
            doStop _unit;
            _unit forceWalk false;
            private _night = sunOrMoon < 0.5 || {!([(_state get "role") get "hours", dayTime, _state get "hourOffset"] call EFUNC(common,inHours))};
            private _sets = ["home", ["", "animsNight"] select _night] call FUNC(animsFor);
            [_unit, selectRandom _sets] call EFUNC(common,playAnim);
            _data set ["until", CBA_missionTime + ([random [60, 180, 600], random [900, 1800, 3600]] select _night)];
            10
        };
        if (CBA_missionTime > (_data get "until")) exitWith { -1 };
        15
    };
    case "end": {};
};
