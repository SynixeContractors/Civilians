#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Normalises anything area-like to [center, a, b, angle, isRectangle].
 * Accepts triggers, markers, locations, modules with an area, [center, radius]
 * and full area arrays.
 *
 * Arguments:
 * 0: Area <OBJECT|STRING|LOCATION|ARRAY>
 *
 * Return Value:
 * Area, [] if invalid <ARRAY>
 *
 * Example:
 * [thisTrigger] call synixe_civs_areas_fnc_toArea
 *
 * Public: Yes
 */

params [["_input", [], [objNull, "", locationNull, []]]];

switch (true) do {
    case (_input isEqualType objNull): {
        if (isNull _input) exitWith { [] };
        if (_input isKindOf "EmptyDetector") exitWith {
            (triggerArea _input) params ["_a", "_b", "_angle", "_rect"];
            [getPosATL _input, _a, _b, _angle, _rect]
        };
        private _objectArea = _input getVariable ["objectArea", []];
        if (_objectArea isNotEqualTo []) exitWith {
            _objectArea params ["_a", "_b", "_angle", "_rect"];
            [getPosATL _input, _a, _b, _angle, _rect]
        };
        [getPosATL _input, 50, 50, 0, false]
    };
    case (_input isEqualType ""): {
        if (markerShape _input == "") exitWith { [] };
        (markerSize _input) params ["_a", "_b"];
        [markerPos _input, _a, _b, markerDir _input, markerShape _input == "RECTANGLE"]
    };
    case (_input isEqualType locationNull): {
        if (isNull _input) exitWith { [] };
        (size _input) params ["_a", "_b"];
        [locationPosition _input, _a, _b, direction _input, rectangular _input]
    };
    default {
        _input params [["_center", [], [[], objNull]], ["_a", 0, [0]], ["_b", -1, [0]], ["_angle", 0, [0]], ["_rect", false, [false]]];
        if (_center isEqualType objNull) then { _center = getPosATL _center };
        if (count _center < 2 || {_a <= 0}) exitWith { [] };
        if (_b < 0) then { _b = _a };
        [_center, _a, _b, _angle, _rect]
    };
}
