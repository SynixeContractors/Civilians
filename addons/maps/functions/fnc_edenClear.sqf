#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: deletes map point modules. Undoable with Ctrl+Z.
 *
 * Arguments:
 * 0: Only auto-generated points (default: true) <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_autoOnly", true, [true]]];

private _auto = [false] call FUNC(edenAutoLayer);
private _inAuto = if (_auto == -1) then { [] } else { get3DENLayerEntities _auto };
private _modules = (all3DENEntities select 3) select {
    _x isKindOf QGVAR(pointBase)
    && {!_autoOnly || {_x in _inAuto}}
};

collect3DENHistory {
    delete3DENEntities _modules;
};
[format ["Deleted %1 civilian map points (Ctrl+Z to undo)", count _modules], 0] call BIS_fnc_3DENNotification;
