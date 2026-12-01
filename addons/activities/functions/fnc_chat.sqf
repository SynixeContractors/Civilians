#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Activity: walk up to a nearby civilian and have a conversation.
 * The partner is given the same activity with "partner" and "follower" set.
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

switch (_mode) do {
    case "can": { isNull objectParent _unit };
    case "start": {
        private _partner = _data getOrDefault ["partner", objNull];
        if (_data getOrDefault ["follower", false]) exitWith {
            if (isNull _partner) exitWith { -1 };
            doStop _unit;
            _unit doWatch _partner;
            _data set ["phase", "talk"];
            1
        };
        // Find someone idle nearby on this machine
        {
            _x params ["_other", "_id"];
            if (_other != _unit && {alive _other} && {(_other distance2D _unit) < 30} && {isNull objectParent _other}) then {
                private _otherState = EGVAR(brain,states) getOrDefault [_id, createHashMap];
                if (
                    (_otherState getOrDefault ["reaction", "x"]) == ""
                    && {(_otherState getOrDefault ["activity", "x"]) in ["", "wander", "sit", "visit"]}
                ) exitWith { _partner = _other };
            };
        } forEach EGVAR(brain,civs);
        if (isNull _partner) exitWith { -1 };

        [_partner, "chat", [["partner", _unit], ["follower", true]]] call EFUNC(brain,doActivity);
        [_state, (getPosATL _partner) getPos [1.4, _partner getDir _unit], "walk"] call EFUNC(brain,move);
        _data set ["partner", _partner];
        _data set ["phase", "approach"];
        _data set ["until", CBA_missionTime + random [30, 75, 180]];
        1
    };
    case "tick": {
        private _partner = _data getOrDefault ["partner", objNull];
        if (isNull _partner || {!alive _partner}) exitWith { -1 };
        private _partnerState = [_partner] call EFUNC(brain,getState);
        // The conversation ends when the other side walks off
        if ((_partnerState getOrDefault ["activity", ""]) != "chat" && {CBA_missionTime - (_state get "actStart") > 6}) exitWith { -1 };

        if ((_data get "phase") == "approach") exitWith {
            if ((_unit distance2D _partner) < 2 || {[_state, 2, 40] call EFUNC(brain,arrived)}) then {
                doStop _unit;
                _unit forceWalk false;
                _unit doWatch _partner;
                _data set ["phase", "talk"];
            };
            1
        };
        if (!(_data getOrDefault ["follower", false]) && {CBA_missionTime > (_data get "until")}) exitWith { -1 };
        // Take turns talking and listening
        _unit setDir (_unit getDir _partner);
        private _talking = !(_data getOrDefault ["talking", random 1 < 0.5]);
        _data set ["talking", _talking];
        [_unit, ["Listen", "Talk"] select _talking] call EFUNC(common,playAnim);
        _unit setRandomLip _talking;
        random [6, 10, 18]
    };
    case "end": {
        _unit setRandomLip false;
        _unit doWatch objNull;
        _unit forceWalk false;
    };
};
