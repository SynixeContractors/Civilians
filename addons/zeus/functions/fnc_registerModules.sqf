#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Registers the ZEN modules that let Zeus shape the civilian population.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _category = "Synixe Civilians";
private _icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa";

// Module callbacks run later, outside this scope, so the lists they need are kept globally
GVAR(moduleRoles) = ("getNumber (_x >> 'scope') >= 1" configClasses (configFile >> "CfgCivRoles")) apply { configName _x };
GVAR(moduleTypes) = ("configName _x != 'Base'" configClasses (configFile >> "CfgCivPointTypes")) apply { configName _x };
GVAR(moduleTypeNames) = GVAR(moduleTypes) apply { getText (configFile >> "CfgCivPointTypes" >> _x >> "displayName") };

[_category, "Civilian Area", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Civilian Area", [
        ["SLIDER:RADIUS", "Radius", [10, 1000, 75, 0, _pos, [0.2, 0.8, 0.2, 0.7]]],
        ["EDIT", ["Roles", "e.g. Construction:3, Vendor"], "Construction"],
        ["SLIDER", "Role civilians", [0, 50, 6, 0]],
        ["SLIDER", ["Normal population", "Multiplier on the normal population inside"], [0, 2, 1, 2]],
        ["SLIDER", ["Informant chance", "-1 uses the mission setting"], [-1, 1, -1, 2]],
        ["SLIDER", ["Insurgent chance", "-1 uses the mission setting"], [-1, 1, -1, 2]]
    ], {
        params ["_values", "_pos"];
        _values params ["_radius", "_roles", "_count", "_density", "_informant", "_insurgent"];
        [[_pos, _radius], _roles, round _count, _density, [_informant, _insurgent]] call EFUNC(areas,add);
    }, {}, _pos] call zen_dialog_fnc_create;
}, _icon] call zen_custom_modules_fnc_register;

[_category, "Exclusion / Danger Zone", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Zone", [
        ["SLIDER:RADIUS", "Radius", [10, 3000, 200, 0, _pos, [1, 0, 0, 0.7]]],
        ["COMBO", "Type", [["exclusion", "danger"], ["No civilians", "Danger (no emergency services or traffic)"], 0]]
    ], {
        params ["_values", "_pos"];
        _values params ["_radius", "_type"];
        [[_pos, _radius], "", _type] call EFUNC(areas,addExclusion);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Remove Nearest Area", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    private _areas = EGVAR(areas,list) apply { [((_x select 2) select 0) distance2D _pos, _x select 0] };
    _areas sort true;
    if (_areas isEqualTo [] || {((_areas select 0) select 0) > 1000}) exitWith { ["No civilian area nearby"] call zen_common_fnc_showMessage };
    [(_areas select 0) select 1] call EFUNC(areas,remove);
    ["Civilian area removed"] call zen_common_fnc_showMessage;
}, _icon] call zen_custom_modules_fnc_register;

[_category, "Spawn Civilians", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Spawn Civilians", [
        ["COMBO", "Role", [GVAR(moduleRoles), GVAR(moduleRoles), (GVAR(moduleRoles) find "Pedestrian") max 0]],
        ["SLIDER", "Count", [1, 30, 4, 0]],
        ["SLIDER:RADIUS", "Spread", [1, 200, 15, 0, _pos, [0.2, 0.6, 1, 0.7]]]
    ], {
        params ["_values", "_pos"];
        _values params ["_role", "_count", "_radius"];
        [_pos, _role, round _count, _radius] call EFUNC(spawner,spawn);
    }, {}, _pos] call zen_dialog_fnc_create;
}, _icon] call zen_custom_modules_fnc_register;

[_category, "Point of Interest", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Point of Interest", [
        ["SLIDER:RADIUS", "Radius", [5, 100, 15, 0, _pos, [0.6, 0.4, 1, 0.7]]],
        ["SLIDER", ["Onlookers", "Civilians who come and look"], [1, 40, 10, 0]],
        ["SLIDER", ["Duration (minutes)", "0 = until removed"], [0, 180, 20, 0]]
    ], {
        params ["_values", "_pos"];
        _values params ["_radius", "_count", "_duration"];
        private _id = ["interest", _pos, 0, [_radius, _radius, 0, false], round _count, "zeus"] call EFUNC(maps,addPointGlobal);
        if (_duration > 0) then { [QGVAR(removePointLater), [_id, _duration * 60]] call CBA_fnc_serverEvent };
        [QEVENT(interestAdded), [_id, _pos]] call CBA_fnc_globalEvent;
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\search_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Map Point", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Civilian Map Point", [
        ["COMBO", "Type", [GVAR(moduleTypes), GVAR(moduleTypeNames), 0]],
        ["SLIDER", "Direction", [0, 359, 0, 0]],
        ["SLIDER:RADIUS", ["Size", "Area types only"], [2, 500, 25, 0, _pos, [1, 1, 1, 0.5]]],
        ["SLIDER", ["Capacity", "-1 default. Speed zones: km/h"], [-1, 150, -1, 0]]
    ], {
        params ["_values", "_pos"];
        _values params ["_type", "_dir", "_size", "_capacity"];
        [_type, _pos, _dir, [_size, _size, _dir, false], round _capacity, "zeus"] call EFUNC(maps,addPointGlobal);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\map_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Start Protest", {
    params ["_pos", "_object"];
    _pos = ASLToATL _pos;
    ["Start Protest", [
        ["SLIDER:RADIUS", "Radius", [5, 100, 25, 0, _pos, [1, 0.2, 0.2, 0.7]]],
        ["SLIDER", "Protesters", [3, 60, 15, 0]],
        ["TOOLBOX", "Intensity", [0, 1, 3, ["Peaceful", "Angry", "Violent"]]],
        ["SLIDER", ["Duration (minutes)", "0 = until dispersed"], [0, 180, 30, 0]],
        ["SLIDER", "Facing", [0, 359, 0, 0]]
    ], {
        params ["_values", "_pos"];
        _values params ["_radius", "_size", "_intensity", "_duration", "_dir"];
        [_pos, _radius, round _size, _intensity + 1, _duration * 60, _dir] call EFUNC(hostile,startProtest);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Stop Nearest Protest", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    private _protests = EGVAR(hostile,protests) apply { [(_x select 1) distance2D _pos, _x select 0] };
    _protests sort true;
    if (_protests isEqualTo []) exitWith { ["No protest active"] call zen_common_fnc_showMessage };
    [(_protests select 0) select 1] call EFUNC(hostile,stopProtest);
}, _icon] call zen_custom_modules_fnc_register;

[_category, "Call Emergency Service", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Emergency Call", [
        ["COMBO", "Service", [["police", "ems", "fire"], ["Police", "EMS", "Fire"], 0]]
    ], {
        params ["_values", "_pos"];
        [_values select 0, _pos, true] call EFUNC(services,request);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Set Heat", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Set Heat", [
        ["SLIDER", ["Heat", "0 calm, 20 tense, 50 dangerous, 80+ warzone (defaults)"], [0, 150, 50, 0]],
        ["SLIDER:RADIUS", "Radius", [0, 2000, 300, 0, _pos, [1, 0.5, 0, 0.6]]]
    ], {
        params ["_values", "_pos"];
        _values params ["_heat", "_radius"];
        [_pos, _heat, _radius] call EFUNC(population,setHeat);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\destroy_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Panic Civilians", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Panic Civilians", [
        ["SLIDER:RADIUS", "Radius", [5, 500, 60, 0, _pos, [1, 0, 0, 0.6]]]
    ], {
        params ["_values", "_pos"];
        { if (IS_MANAGED(_x)) then { [_x, 1, _pos] call EFUNC(brain,addFear) } } forEach (_pos nearEntities ["CAManBase", _values select 0]);
    }, {}, _pos] call zen_dialog_fnc_create;
}, _icon] call zen_custom_modules_fnc_register;

[_category, "Activate Insurgents", {
    params ["_pos"];
    _pos = ASLToATL _pos;
    ["Activate Insurgents", [
        ["SLIDER:RADIUS", "Radius", [10, 1000, 150, 0, _pos, [1, 0, 0, 0.6]]],
        ["SLIDER", ["Ordinary civilians joining", "Share of ordinary civilians who also take up arms"], [0, 1, 0, 2]]
    ], {
        params ["_values", "_pos"];
        [_pos, _values select 0, _values select 1] call EFUNC(hostile,activateInsurgents);
    }, {}, _pos] call zen_dialog_fnc_create;
}, "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa"] call zen_custom_modules_fnc_register;

[_category, "Toggle Civilian Spawning", {
    ["Civilian Spawning", [
        ["CHECKBOX", "Spawn new civilians", EGVAR(spawner,active)]
    ], {
        params ["_values"];
        [_values select 0] call EFUNC(spawner,setEnabled);
    }] call zen_dialog_fnc_create;
}, _icon] call zen_custom_modules_fnc_register;
