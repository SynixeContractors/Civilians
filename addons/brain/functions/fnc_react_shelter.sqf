#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Shelter: go indoors (home if near) and stay while the area is dangerous.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Mode <STRING>
 * 2: Arguments [ordered (stay at least a few minutes)] <ARRAY>
 *
 * Return Value:
 * Delay <NUMBER>
 *
 * Public: No
 */

params ["_state", "_mode", "_args"];

private _unit = _state get "unit";
private _data = _state get "reactData";

switch (_mode) do {
    case "start": {
        if (!isNull objectParent _unit) exitWith { -1 };
        private _ordered = _args param [0, false];
        _data set ["until", CBA_missionTime + ([60, 180 + random 300] select _ordered)];

        private _building = _state get "home";
        if (isNull _building || {(_building distance2D _unit) > 300} || {!alive _building}) then {
            _building = objNull;
            {
                if (count (_x buildingPos -1) >= 2 && {alive _x}) exitWith { _building = _x };
            } forEach (nearestObjects [_unit, ["House"], 150]);
        };
        if (isNull _building) exitWith {
            _data set ["phase", "inside"];
            _unit setUnitPos "MIDDLE";
            2
        };
        [_state, selectRandom (_building buildingPos -1), "run"] call FUNC(move);
        _data set ["phase", "go"];
        1
    };
    case "update": {};
    case "tick": {
        if ((_data get "phase") == "go") exitWith {
            if ([_state, 2.5, 120] call FUNC(arrived)) then {
                doStop _unit;
                _unit forceSpeed -1;
                _data set ["phase", "inside"];
                [_unit, selectRandom ["Stand", "SitGround", "HandsBack"]] call EFUNC(common,playAnim);
            };
            1
        };
        if (CBA_missionTime > (_data get "until") && {([getPosATL _unit] call EFUNC(population,getLevel)) < GVAR(shelterLevel)}) exitWith { -1 };
        10
    };
    case "end": {
        _unit setUnitPos "AUTO";
    };
};
