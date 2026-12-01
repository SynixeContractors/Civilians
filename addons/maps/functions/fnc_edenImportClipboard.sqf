#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: replaces the map points with the export currently on the clipboard,
 * so an export can be edited and loaded back in. Undoable with Ctrl+Z.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _records = [copyFromClipboard] call FUNC(edenParse);
if (_records isEqualTo []) exitWith {
    ["No civilian map points found on the clipboard. Copy an export first.", 1] call BIS_fnc_3DENNotification;
};

private _created = [_records] call FUNC(edenCreate);
[format ["Loaded %1 map points from the clipboard. Undo with Ctrl+Z.", _created], 0] call BIS_fnc_3DENNotification;
