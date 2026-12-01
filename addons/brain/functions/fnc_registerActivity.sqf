#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Registers (or replaces) an activity. Call on every machine that may own civilians.
 * The function is called with [state, mode] where mode is:
 *   "can"   - return true if the civilian can do it now
 *   "start" - begin, return delay to the first tick (-1 to fail)
 *   "tick"  - continue, return delay to the next tick, -1 when finished
 *   "end"   - clean up (always called, also when interrupted)
 * Per-activity data lives in (state get "actData").
 * Add the activity name to a role's activities[] (or a mission role) to use it.
 *
 * Arguments:
 * 0: Name <STRING>
 * 1: Function <CODE>
 * 2: Options (default: empty) <HASHMAP>
 *    "status"      - public status while active
 *    "weightRain"  - multiplier on the activity's weight in full rain (default: 1)
 *    "weightNight" - multiplier on the activity's weight at night (default: 1)
 *
 * Return Value:
 * None
 *
 * Example:
 * ["dance", { params ["_state", "_mode"]; ... }] call synixe_civs_brain_fnc_registerActivity
 *
 * Public: Yes
 */

params [["_name", "", [""]], ["_fnc", {}, [{}]], ["_options", createHashMap, [createHashMap]]];

GVAR(activities) set [toLower _name, [_fnc, _options]];
