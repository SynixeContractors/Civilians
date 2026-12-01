#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * ZEN context menu: shows an entry only if the command applies to a selected civilian.
 *
 * Arguments:
 * 0: ZEN context arguments <ARRAY>
 * 1: Command, see synixe_civs_brain_fnc_canCommand <STRING>
 *
 * Return Value:
 * Available <BOOL>
 *
 * Public: No
 */

params ["_context", "_command"];
private _civs = [_context] call FUNC(contextTargets);
(_civs findIf { [_x, _command] call EFUNC(brain,canCommand) }) != -1
