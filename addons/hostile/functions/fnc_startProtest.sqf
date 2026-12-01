#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Starts a protest. Civilians gather in the area facing the direction, nearby
 * residents may join. Can be called anywhere.
 *
 * Arguments:
 * 0: Position, or a protest point id <ARRAY|STRING>
 * 1: Radius (default: 25) <NUMBER>
 * 2: Protesters (default: 15) <NUMBER>
 * 3: Intensity 1 peaceful, 2 angry, 3 violent (default: 1) <NUMBER>
 * 4: Duration in seconds, 0 until dispersed (default: 1800) <NUMBER>
 * 5: Direction they face (default: 0) <NUMBER>
 *
 * Return Value:
 * Protest id, "" on clients <STRING>
 *
 * Example:
 * [getMarkerPos "embassy", 30, 25, 2] call synixe_civs_hostile_fnc_startProtest
 *
 * Public: Yes
 */

params [["_pos", [0, 0, 0], [[], ""]], ["_radius", 25, [0]], ["_size", 15, [0]], ["_intensity", 1, [0]], ["_duration", 1800, [0]], ["_dir", 0, [0]]];

if (!isServer) exitWith {
    [QGVAR(startProtest), _this] call CBA_fnc_serverEvent;
    ""
};

if (_pos isEqualType "") then {
    private _point = [_pos] call EFUNC(maps,getPoint);
    if (_point isEqualTo []) exitWith { _pos = [] };
    _dir = _point select 2;
    if ((_point select 3) isNotEqualTo []) then { _radius = ((_point select 3) select 0) max 10 };
    _pos = _point select 1;
};
if (_pos isEqualTo []) exitWith { ERROR("Invalid protest position"); "" };

private _id = format ["protest_%1", GVAR(nextProtest)];
GVAR(nextProtest) = GVAR(nextProtest) + 1;
private _end = [1e10, CBA_missionTime + _duration] select (_duration > 0);
GVAR(protests) pushBack [_id, _pos, _radius, _size, _intensity max 1 min 3, _end, _dir, "active"];
publicVariable QGVAR(protests);

// Onlookers come to watch
private _interest = ["interest", _pos, 0, [_radius + 15, _radius + 15, 0, false], 10, "protest"] call EFUNC(maps,addPointGlobal);
missionNamespace setVariable [format [QGVAR(interest_%1), _id], _interest];

[QEVENT(protestStarted), [_id, _pos, _intensity]] call CBA_fnc_globalEvent;
INFO_3("Protest %1 started at %2 (intensity %3)",_id,_pos,_intensity);
_id
