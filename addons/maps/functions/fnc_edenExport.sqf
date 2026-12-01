#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: exports every point module as CfgCivMaps data to the clipboard.
 * The text is a complete file for addons/maps/data/<World>.hpp. Save it there
 * (or run tools/embed_map_data.py on it) to embed it in the mod. Import from
 * clipboard reads the same format back in to make updates.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _modules = (all3DENEntities select 3) select { _x isKindOf QGVAR(pointBase) };
if (_modules isEqualTo []) exitWith {
    ["No civilian map points to export", 1] call BIS_fnc_3DENNotification;
};

private _num = { str (round (_this * 100) / 100) };

private _lines = _modules apply {
    private _type = getText (configOf _x >> QGVAR(type));
    private _pos = getPosATL _x;
    private _dir = round (getDir _x);
    private _a = 0;
    private _b = 0;
    private _rect = 0;
    if (getNumber (configOf _x >> "canSetArea") > 0) then {
        private _size = (_x get3DENAttribute "size3") select 0;
        _a = _size select 0;
        _b = _size select 1;
        if ((_x get3DENAttribute "isRectangle") select 0) then { _rect = 1 };
    };
    // Types without the attribute (homes, stations, zones) export -1, the type's default
    private _capacity = round ((_x get3DENAttribute QGVAR(point_capacity)) param [0, -1]);
    format ['        {"%1", %2, %3, %4, %5, %6, %7, %8, %9, %10}',
        _type,
        (_pos select 0) call _num,
        (_pos select 1) call _num,
        (_pos select 2) call _num,
        _dir,
        _a call _num,
        _b call _num,
        _dir,
        _rect,
        _capacity
    ]
};
_lines sort true;

private _nation = getText (configFile >> "CfgCivMaps" >> worldName >> "nation");
if (_nation == "") then { _nation = "Altian" };
private _climate = getText (configFile >> "CfgCivMaps" >> worldName >> "climate");
if (_climate == "") then { _climate = "Temperate" };

private _nl = toString [10];
private _text = format ["// Synixe Civilians map data for %1: %2 points", worldName, count _lines] + _nl;
_text = _text + format ["class %1: Default {", worldName] + _nl;
_text = _text + format ["    nation = ""%1"";", _nation] + _nl;
_text = _text + format ["    climate = ""%1"";", _climate] + _nl;
_text = _text + "    points[] = {" + _nl;
_text = _text + (_lines joinString ("," + _nl)) + _nl;
_text = _text + "    };" + _nl + "};" + _nl;

copyToClipboard _text;
[format ["Exported %1 map points for %2 to the clipboard. Run tools/embed_map_data.py on a saved copy to embed it in the mod.", count _lines, worldName], 0, 10] call BIS_fnc_3DENNotification;
