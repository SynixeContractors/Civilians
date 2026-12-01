#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Prepares a local unit's AI to be driven by the civilian brain.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]]];

{ _unit disableAI _x } forEach ["FSM", "TARGET", "AUTOTARGET", "AUTOCOMBAT", "COVER", "SUPPRESSION", "RADIOPROTOCOL", "WEAPONAIM", "AIMINGERROR"];
private _group = group _unit;
_group setBehaviour "CARELESS";
_group setCombatMode "BLUE";
_group setSpeedMode "LIMITED";
_unit allowFleeing 0;
_unit disableConversation true;
_unit setVariable ["BIS_noCoreConversations", true];
_unit setVariable ["lambs_danger_disableAI", true, true];
_group setVariable ["lambs_danger_disableGroupAI", true, true];
_unit setVariable ["acex_headless_blacklist", true, true];
_unit setVariable ["ace_headless_blacklist", true, true];
_group setVariable ["acex_headless_blacklist", true, true];
_group setVariable ["ace_headless_blacklist", true, true];
_unit setVariable ["asr_ai_exclude", true, true];
_unit forceWalk false;
if (EGVAR(spawner,dynamicSimulation)) then { _group enableDynamicSimulation true };
