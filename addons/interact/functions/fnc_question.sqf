#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Owner side: a player questions a civilian. The answer is shown to the player.
 * Informants and insurgents are often nervous, ordinary people sometimes are too.
 *
 * Arguments:
 * 0: Civilian <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_civ", "_player"];

if (!local _civ) exitWith {};
private _state = [_civ] call EFUNC(brain,getState);
if (_state isEqualTo createHashMap) exitWith {};

private _flags = _state get "flags";
private _level = [getPosATL _civ] call EFUNC(population,getLevel);
private _lines = [];

private _nervous = 0.12 + (_state get "fear") * 0.3;
if (_flags getOrDefault ["informant", false]) then { _nervous = _nervous + 0.5 };
if (_flags getOrDefault ["insurgent", false]) then { _nervous = _nervous + 0.6 };

if (random 1 < _nervous) then {
    _lines pushBack selectRandom [
        "They avoid eye contact and keep glancing over your shoulder.",
        "Their answers are short. They seem nervous.",
        "They keep their hands in their pockets and want to leave."
    ];
} else {
    _lines pushBack selectRandom [
        "They answer your questions, a little wary of the weapons.",
        "They seem relaxed and talk about the weather.",
        "They say they are just going about their day."
    ];
};
_lines pushBack (["It has been quiet around here.", "People are on edge around here.", "They tell you to be careful, there has been fighting.", "They beg you to let them go, it is too dangerous here."] select _level);

[QEVENT(civQuestioned), [_civ, _player, _flags]] call CBA_fnc_globalEvent;
[[_lines joinString "<br/>", 1.5], ACEFUNC(common,displayTextStructured), _player] call CBA_fnc_targetEvent;
