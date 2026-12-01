#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Updates the public status of a civilian (synixe_civs_status), only broadcasting changes.
 *
 * Arguments:
 * 0: State <HASHMAP>
 * 1: Status <STRING>
 *
 * Return Value:
 * None
 *
 * Public: No
 */

params ["_state", "_status"];

if ((_state get "status") == _status) exitWith {};
_state set ["status", _status];
private _unit = _state get "unit";
if (!isNull _unit) then { _unit setVariable [VAR_STATUS, _status, true] };
