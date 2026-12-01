#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Builds the one line description of a civilian shown to Zeus when debug text is on.
 *
 * Arguments:
 * 0: State <HASHMAP>
 *
 * Return Value:
 * Text <STRING>
 *
 * Public: No
 */

params [["_state", createHashMap, [createHashMap]]];

private _actData = _state get "actData";
private _flags = keys (_state get "flags");
private _heat = [getPosATL (_state get "unit")] call EFUNC(population,getLevel);
private _activity = _state get "activity";
if (_activity == "") then { _activity = "-" };
private _reaction = _state get "reaction";
if (_reaction == "") then { _reaction = "-" };

format [
    "%1 | %2 %3 | react %4 | status %5 | fear %6 | heat %7 | next %8s%9",
    _state get "roleName",
    _activity,
    _actData getOrDefault ["phase", ""],
    _reaction,
    _state get "status",
    round ((_state get "fear") * 100) / 100,
    _heat,
    round ((_state get "next") - CBA_missionTime) max 0,
    [" | " + (_flags joinString ","), ""] select (_flags isEqualTo [])
]
