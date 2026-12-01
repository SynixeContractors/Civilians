#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Eden: finds the layer auto-generated point modules are put in, by name.
 * Keeping them in their own layer lets mapping missions hide, lock or delete
 * generated points separately from hand placed ones.
 *
 * Arguments:
 * 0: Create the layer if it does not exist (default: false) <BOOL>
 *
 * Return Value:
 * Layer id, -1 if there is none <NUMBER>
 *
 * Public: No
 */

params [["_create", false, [false]]];

#define AUTO_LAYER "Civilian points (auto-generated)"

private _layers = (all3DENEntities param [6, []]) select { ((_x get3DENAttribute "name") param [0, ""]) == AUTO_LAYER };
if (_layers isNotEqualTo []) exitWith { _layers select 0 };
if (!_create) exitWith { -1 };
-1 add3DENLayer AUTO_LAYER
