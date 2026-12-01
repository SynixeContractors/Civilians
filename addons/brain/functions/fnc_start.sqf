#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Starts the brain on this machine (first adopted civilian does this).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

if (GVAR(pfh) != -1) exitWith {};

call FUNC(initRegistry);
GVAR(pfh) = [FUNC(tick), 0] call CBA_fnc_addPerFrameHandler;
addMissionEventHandler ["EntityKilled", { _this call FUNC(onEntityKilled) }];
INFO("Civilian brain started");
