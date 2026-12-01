#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: finds a spot near a position where a vehicle of the given class fits
 * without clipping into buildings, walls, trees or other vehicles.
 *
 * Arguments:
 * 0: Vehicle class <STRING>
 * 1: Position ATL <ARRAY>
 * 2: Direction <NUMBER>
 *
 * Return Value:
 * Clear position ATL, or [] if there is no room <ARRAY>
 *
 * Example:
 * ["C_Offroad_01_F", _pos, 90] call synixe_civs_vehicles_fnc_findClearPos
 *
 * Public: No
 */

params ["_class", "_pos", "_dir"];

([_class] call FUNC(vehicleBox)) params ["_hw", "_hl", "_height"];
// A small margin around the body
_hw = _hw + 0.3;
_hl = _hl + 0.3;

private _fits = {
    params ["_center"];
    private _corners = [[-_hw, -_hl], [_hw, -_hl], [_hw, _hl], [-_hw, _hl]] apply {
        _x params ["_x0", "_y0"];
        _center vectorAdd [_x0 * cos _dir + _y0 * sin _dir, -_x0 * sin _dir + _y0 * cos _dir, 0]
    };
    // Sea, steep slopes and tall objects in the footprint all count as blocked
    if (_corners findIf { surfaceIsWater _x } != -1) exitWith { false };
    if (((surfaceNormal _center) select 2) < 0.9) exitWith { false };
    private _blocked = false;
    {
        private _h = _x;
        // Edges and both diagonals of the footprint
        {
            _x params ["_a", "_b"];
            private _from = AGLToASL (_a vectorAdd [0, 0, _h]);
            private _to = AGLToASL (_b vectorAdd [0, 0, _h]);
            // Ground hits have no object, only objects block
            private _hits = lineIntersectsSurfaces [_from, _to, objNull, objNull, true, 4, "GEOM", "NONE"];
            if (_hits findIf { !isNull (_x select 2) || {!isNull (_x select 3)} } != -1) exitWith { _blocked = true };
        } forEach [
            [_corners select 0, _corners select 1], [_corners select 1, _corners select 2],
            [_corners select 2, _corners select 3], [_corners select 3, _corners select 0],
            [_corners select 0, _corners select 2], [_corners select 1, _corners select 3]
        ];
        if (_blocked) exitWith {};
    } forEach [0.5, _height * 0.6 max 1];
    !_blocked
};

// Try the spot itself, then shuffle along and away from the kerb
private _result = [];
{
    _x params ["_side", "_along"];
    private _try = _pos vectorAdd [_side * cos _dir + _along * sin _dir, -_side * sin _dir + _along * cos _dir, 0];
    _try set [2, 0];
    if ([_try] call _fits) exitWith { _result = _try };
} forEach [[0, 0], [-0.75, 0], [0.75, 0], [0, 1.5], [0, -1.5], [-1.5, 0], [1.5, 0], [-0.75, 1.5], [0.75, -1.5]];
_result
