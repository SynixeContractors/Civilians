#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the animation sets configured for an activity (optionally a sub entry of class Anims).
 *
 * Arguments:
 * 0: Activity <STRING>
 * 1: Entry, "" for anims[] (default: "") <STRING>
 *
 * Return Value:
 * Sets <ARRAY>
 *
 * Public: No
 */

params ["_activity", ["_entry", ""]];

if (isNil QGVAR(animCache)) then { GVAR(animCache) = createHashMap };
GVAR(animCache) getOrDefaultCall [_activity + "/" + _entry, {
    private _cfg = configFile >> "CfgCivActivities" >> _activity;
    private _sets = if (_entry == "") then {
        getArray (_cfg >> "anims")
    } else {
        private _list = getArray (_cfg >> "Anims" >> _entry);
        if (_list isEqualTo []) then { _list = getArray (_cfg >> "Anims" >> "default") };
        if (_list isEqualTo []) then { _list = getArray (_cfg >> _entry) };
        _list
    };
    if (_sets isEqualTo []) then { ["Stand"] } else { _sets }
}, true]
