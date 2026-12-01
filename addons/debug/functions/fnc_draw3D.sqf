#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Draw3D handler (Zeus only): writes the state of civilians near the Zeus camera
 * above their heads. Text comes from synixe_civs_debug_text, set by the brain.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if (!(missionNamespace getVariable [QGVAR(text), false]) || {isNull curatorCamera}) exitWith {};

private _camera = getPosATL curatorCamera;
{
    private _text = _x getVariable [QGVAR(text), ""];
    if (_text != "") then {
        private _status = _x getVariable [VAR_STATUS, ""];
        private _color = switch (_status) do {
            case "panic": { [1, 0.2, 0.2, 1] };
            case "wary";
            case "shelter";
            case "surrendered": { [1, 0.7, 0, 1] };
            case "stopped";
            case "down": { [0.4, 0.6, 1, 1] };
            default { [1, 1, 1, 1] };
        };
        drawIcon3D ["", _color, _x modelToWorldVisual [0, 0, 2.3], 0, 0, 0, _text, 0, 0.032, "RobotoCondensed", "center", false];
    };
} forEach ((_camera nearEntities ["CAManBase", GVAR(textRange)]) select { IS_MANAGED(_x) });
