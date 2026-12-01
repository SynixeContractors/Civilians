#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Server: decides whether a new civilian is an informant or a hidden insurgent.
 *
 * Arguments:
 * 0: Slot <HASHMAP>
 *
 * Return Value:
 * Flags [[key, value]] <ARRAY>
 *
 * Public: No
 */

params ["_slot"];

if ((_slot get "role") in ["Driver", "Protester"]) exitWith { [] };

(_slot getOrDefault ["hostile", [-1, -1]]) params [["_informant", -1], ["_insurgent", -1]];
if (_informant < 0) then { _informant = GVAR(informantChance) };
if (_insurgent < 0) then { _insurgent = GVAR(insurgentChance) };

private _boost = 1 + GVAR(heatBoost) * ([_slot get "pos"] call EFUNC(population,getLevel));
private _flags = [];
if (random 1 < _insurgent * _boost) exitWith { [["insurgent", true]] };
if (random 1 < _informant * _boost) then { _flags pushBack ["informant", true] };
_flags
