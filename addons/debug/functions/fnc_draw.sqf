#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Map Draw handler for the debug / Zeus overlay.
 *
 * Arguments:
 * 0: Map control <CONTROL>
 * 1: Is Zeus map <BOOL>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_map", "_zeus"];

if !([GVAR(map), GVAR(zeus)] select _zeus) exitWith {};

private _scale = ctrlMapScale _map;

// Heat
{
    private _color = [[0, 0, 0, 0], [1, 0.8, 0, 0.15], [1, 0.4, 0, 0.25], [1, 0, 0, 0.35]] select _y;
    _map drawRectangle [CELL_CENTER(_x), GRID_SIZE / 2, GRID_SIZE / 2, 0, _color, "#(rgb,8,8,3)color(1,1,1,1)"];
} forEach EGVAR(population,levels);

// Areas
{
    _x params ["_id", "_type", "_area", "_roles", "_count"];
    _area params ["_center", "_a", "_b", "_angle", "_rect"];
    private _color = switch (_type) do {
        case "exclusion": { [1, 0, 0, 1] };
        case "danger": { [0.8, 0, 0.5, 1] };
        default { [0.2, 0.8, 0.2, 1] };
    };
    if (_rect) then { _map drawRectangle [_center, _a, _b, _angle, _color, ""] } else { _map drawEllipse [_center, _a, _b, _angle, _color, ""] };
    private _label = if (_type == "population") then { format ["%1 %2x %3", _id, _count, (_roles apply { _x select 0 }) joinString ","] } else { format ["%1 (%2)", _id, _type] };
    _map drawIcon ["#(argb,8,8,3)color(0,0,0,0)", _color, _center, 0, 0, 0, _label, 1, 0.04, "RobotoCondensed", "center"];
} forEach EGVAR(areas,list);

// Protests
{
    _x params ["_id", "_pos", "_radius", "_size", "_intensity"];
    _map drawEllipse [_pos, _radius, _radius, 0, [1, 0.2, 0.2, 1], "\A3\ui_f\data\map\markerbrushes\bdiagonal_ca.paa"];
    _map drawIcon ["\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa", [1, 0.2, 0.2, 1], _pos, 24, 24, 0, format ["%1 (%2)", _id, _intensity], 1, 0.04, "RobotoCondensed", "right"];
} forEach EGVAR(hostile,protests);

// Points, only when zoomed in
if (GVAR(points) && {_scale < 0.15}) then {
    private _center = _map ctrlMapScreenToWorld [0.5, 0.5];
    private _radius = 2000 * _scale / 0.15;
    {
        private _point = [_x] call EFUNC(maps,getPoint);
        _point params ["_type", "_pos", "_dir", "_area", "_capacity", "_source"];
        private _info = [_type] call EFUNC(maps,typeConfig);
        private _color = +(_info select 4);
        if (_source == "auto") then { _color set [3, 0.5] };
        if (_area isNotEqualTo []) then {
            _area params ["_a", "_b", "_angle", "_rect"];
            if (_rect) then { _map drawRectangle [_pos, _a, _b, _angle, _color, ""] } else { _map drawEllipse [_pos, _a, _b, _angle, _color, ""] };
        };
        _map drawIcon [_info select 5, _color, _pos, 16, 16, _dir, "", 0];
    } forEach ([_center, _radius] call EFUNC(maps,pointsNear));
};

// Civilians
if (CBA_missionTime - (missionNamespace getVariable [QGVAR(civsTime), -10]) > 2) then {
    GVAR(civs) = allUnits select { IS_MANAGED(_x) };
    GVAR(civsTime) = CBA_missionTime;
};
{
    private _status = _x getVariable [VAR_STATUS, ""];
    private _color = switch (_status) do {
        case "panic": { [1, 0, 0, 1] };
        case "wary";
        case "shelter": { [1, 0.6, 0, 1] };
        case "surrendered";
        case "captive";
        case "stopped": { [0.2, 0.4, 1, 1] };
        case "protesting": { [1, 0.2, 0.6, 1] };
        case "responding": { [1, 1, 1, 1] };
        case "driving": { [0.6, 0.6, 0.6, 1] };
        default { [0.7, 0, 0.9, 1] };
    };
    private _text = if (_scale < 0.05) then { format ["%1 %2", _x getVariable [VAR_ROLE, ""], _status] } else { "" };
    _map drawIcon ["\a3\ui_f\data\map\vehicleicons\iconman_ca.paa", _color, getPosASLVisual _x, 16, 16, getDirVisual _x, _text, 1, 0.035, "RobotoCondensed", "right"];
} forEach GVAR(civs);

// Stats
if (!isNil QGVAR(stats)) then {
    GVAR(stats) params ["_count", "_pending", "_owners", "_traffic", "_parked", "_protests", "_incidents"];
    private _text = format ["Civilians %1 (+%2)  Traffic %3  Parked %4  Protests %5  Calls %6  Owners %7", _count, _pending, _traffic, _parked, _protests, _incidents, _owners];
    _map drawIcon ["#(argb,8,8,3)color(0,0,0,0)", [1, 1, 1, 1], _map ctrlMapScreenToWorld [safeZoneX + 0.02, safeZoneY + 0.08], 0, 0, 0, _text, 2, 0.045, "RobotoCondensed", "right"];
};
