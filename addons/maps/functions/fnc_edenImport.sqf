#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: replaces the map points with the terrain's embedded map data (CfgCivMaps).
 * Undoable with Ctrl+Z.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _records = call FUNC(getMapData);
if (_records isEqualTo []) exitWith {
    [format ["No embedded civilian map data for %1", worldName], 1] call BIS_fnc_3DENNotification;
};

private _created = [_records] call FUNC(edenCreate);
[format ["Loaded %1 map points for %2 from the embedded data. Undo with Ctrl+Z.", _created, worldName], 0] call BIS_fnc_3DENNotification;
