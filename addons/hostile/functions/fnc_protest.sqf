#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: protest. Gather at the nearest active protest, face its target,
 * shout and gesture, and at higher intensity throw things at players.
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

private _fnc_protest = {
    private _id = _data getOrDefault ["protest", ""];
    private _idx = GVAR(protests) findIf { (_x select PROTEST_ID) == _id };
    if (_idx == -1) then {
        _idx = GVAR(protests) findIf { (_x select PROTEST_STATE) == "active" && {(_unit distance2D (_x select PROTEST_POS)) < 800} };
    };
    if (_idx == -1) then { [] } else { GVAR(protests) select _idx }
};

switch (_mode) do {
    case "can": { isNull objectParent _unit && {(call _fnc_protest) isNotEqualTo []} };
    case "start": {
        private _protest = call _fnc_protest;
        if (_protest isEqualTo []) exitWith { -1 };
        _protest params ["_id", "_pos", "_radius"];
        _data set ["protest", _id];
        private _spot = [[_pos, _radius, _radius, 0, false]] call EFUNC(common,randomPosInArea);
        if (_spot isEqualTo []) then { _spot = _pos };
        [_state, _spot, ["walk", "run"] select (random 1 < 0.3)] call EFUNC(brain,move);
        _data set ["phase", "go"];
        // Protesters stay for the protest, then go home
        _state set ["preferLeave", true];
        2
    };
    case "tick": {
        private _protest = call _fnc_protest;
        if (_protest isEqualTo []) exitWith { -1 };
        _protest params ["", "_pos", "", "", "_intensity", "", "_dir"];

        if ((_data get "phase") == "go") exitWith {
            if ([_state, 3, 240] call EFUNC(brain,arrived)) then {
                doStop _unit;
                _unit forceWalk false;
                _data set ["phase", "protest"];
            };
            2
        };

        _unit setDir (_dir + random [-25, 0, 25]);
        private _cfg = configFile >> "CfgCivActivities" >> "protest";

        // Throw something at a player in reach
        if (GVAR(protestThrowing) && {_intensity >= 2} && {random 1 < 0.12 * _intensity}) then {
            private _targets = (_unit nearEntities ["CAManBase", 35]) select { isPlayer _x && {alive _x} };
            if (_targets isNotEqualTo []) exitWith { [_unit, selectRandom _targets, selectRandom getArray (_cfg >> "throwables")] call FUNC(throw) };
        };

        if (random 1 < 0.6) then {
            _unit playActionNow selectRandom getArray (_cfg >> "gestures");
            _unit setRandomLip true;
        } else {
            [_unit, selectRandom ["Talk", "Stand"]] call EFUNC(common,playAnim);
            _unit setRandomLip false;
        };
        random [3, 6, 10] / _intensity
    };
    case "end": {
        _unit setRandomLip false;
        _unit forceWalk false;
    };
};
