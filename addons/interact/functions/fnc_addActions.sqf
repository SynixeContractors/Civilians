#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Adds the ACE interactions for ambient civilians and their vehicles.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

private _fnc_add = {
    params ["_class", "_parent", "_name", "_text", "_icon", "_statement", "_condition"];
    private _action = [_name, _text, _icon, _statement, _condition] call ACEFUNC(interact_menu,createAction);
    [_class, 0, _parent, _action, true] call ACEFUNC(interact_menu,addActionToClass);
};

private _root = ["ACE_MainActions", QGVAR(civ)];
private _civ = [QGVAR(civ), "Civilian", "\a3\ui_f\data\igui\cfg\simpletasks\types\talk_ca.paa", {}, {
    IS_MANAGED(_target) && {alive _target} && {!(_target getVariable ["ace_captives_isHandcuffed", false])}
}] call ACEFUNC(interact_menu,createAction);
["CAManBase", 0, ["ACE_MainActions"], _civ, true] call ACEFUNC(interact_menu,addActionToClass);

["CAManBase", _root, QGVAR(stop), "Stop", "\a3\ui_f\data\igui\cfg\simpletasks\types\wait_ca.paa",
    { [_target, "stop", [-1]] call EFUNC(brain,command) },
    { [_target, "stop"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["CAManBase", _root, QGVAR(carryOn), "Carry on", "\a3\ui_f\data\igui\cfg\simpletasks\types\walk_ca.paa",
    { [_target, "carryOn"] call EFUNC(brain,command) },
    { [_target, "carryOn"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["CAManBase", _root, QGVAR(goHome), "Go home", QPATHTOEF(maps,ui\icon_home_ca.paa),
    { [_target, "goHome"] call EFUNC(brain,command) },
    { [_target, "goHome"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["CAManBase", _root, QGVAR(leave), "Leave the area", "\a3\ui_f\data\igui\cfg\simpletasks\types\run_ca.paa",
    { [_target, "leave"] call EFUNC(brain,command) },
    { [_target, "leave"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["CAManBase", _root, QGVAR(calm), "Calm down", "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa",
    { [_target, "calm"] call EFUNC(brain,command) },
    { [_target, "calm"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["CAManBase", _root, QGVAR(question), "Question", "\a3\ui_f\data\igui\cfg\simpletasks\types\talk_ca.paa",
    { [QGVAR(question), [_target, _player], _target] call CBA_fnc_targetEvent },
    { GVAR(questioning) && {(_target getVariable [VAR_STATUS, ""]) != "panic"} }
] call _fnc_add;

// Trading with vendors is left to an integration (such as Crate), which sets
// synixe_civs_vendorTradeEnabled and handles the local synixe_civs_vendorTrade event
["CAManBase", _root, QGVAR(trade), "Trade", "\a3\ui_f\data\igui\cfg\simpletasks\types\box_ca.paa",
    { [QPVAR(vendorTrade), [_target, _player]] call CBA_fnc_localEvent },
    {
        missionNamespace getVariable [QPVAR(vendorTradeEnabled), false]
        && {(_target getVariable [VAR_ROLE, ""]) == "Vendor"}
        && {!((_target getVariable [VAR_STATUS, ""]) in ["panic", "leaving"])}
    }
] call _fnc_add;

private _vehicleRoot = ["ACE_MainActions", QGVAR(vehicle)];
private _vehicle = [QGVAR(vehicle), "Civilian driver", "\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa", {}, {
    IS_MANAGED(driver _target) && {alive driver _target}
}] call ACEFUNC(interact_menu,createAction);
["Car", 0, ["ACE_MainActions"], _vehicle, true] call ACEFUNC(interact_menu,addActionToClass);

["Car", _vehicleRoot, QGVAR(vehicleStop), "Stop", "\a3\ui_f\data\igui\cfg\simpletasks\types\wait_ca.paa",
    { [driver _target, "stop", [-1]] call EFUNC(brain,command) },
    { [driver _target, "stop"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["Car", _vehicleRoot, QGVAR(vehicleCarryOn), "Carry on", "\a3\ui_f\data\igui\cfg\simpletasks\types\walk_ca.paa",
    { [driver _target, "carryOn"] call EFUNC(brain,command) },
    { [driver _target, "carryOn"] call EFUNC(brain,canCommand) }
] call _fnc_add;
["Car", _vehicleRoot, QGVAR(vehicleBackUp), "Back up", "\a3\ui_f\data\igui\cfg\simpletasks\types\backpack_ca.paa",
    { [_target] call EFUNC(vehicles,backUp) },
    { (speed _target) < 1 && {alive driver _target} && {IS_MANAGED(driver _target)} }
] call _fnc_add;
["Car", _vehicleRoot, QGVAR(vehicleGetOut), "Everyone out", "\a3\ui_f\data\igui\cfg\simpletasks\types\getout_ca.paa",
    { [_target] call EFUNC(vehicles,getOut) },
    { speed _target < 5 && {(crew _target select { IS_MANAGED(_x) }) isNotEqualTo []} }
] call _fnc_add;
