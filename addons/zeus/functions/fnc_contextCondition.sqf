#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * ZEN context menu: shown for ambient civilians.
 *
 * Arguments:
 * 0: Position <ARRAY>
 * 1: Selected objects <ARRAY>
 * 5: Hovered entity <OBJECT>
 *
 * Return Value:
 * Show <BOOL>
 *
 * Public: No
 */

params ["", ["_objects", []], "", "", "", ["_hovered", objNull]];

private _targets = _objects + [_hovered];
(_targets findIf { _x isEqualType objNull && {IS_MANAGED(_x) || {IS_MANAGED(driver _x)}} }) != -1
