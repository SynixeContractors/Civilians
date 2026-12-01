#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Removes every civilian area and exclusion zone.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

if (!isServer) exitWith {
    [QGVAR(clear), []] call CBA_fnc_serverEvent;
};

GVAR(list) = [];
publicVariable QGVAR(list);
INFO("Cleared all civilian areas");
