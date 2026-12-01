#include "script_component.hpp"

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    // Points of interest draw nearby civilians in
    [{
        params ["_state"];
        if (EGVAR(maps,byType) getOrDefault ["interest", []] isEqualTo []) exitWith {};
        if (CBA_missionTime < (_state getOrDefault ["nextCurious", 0])) exitWith {};
        _state set ["nextCurious", CBA_missionTime + 20 + random 20];
        if ((_state get "reaction") != "" || {(_state get "activity") in ["curious", "leave", "protest", "drive"]}) exitWith {};
        private _unit = _state get "unit";
        private _ids = [getPosATL _unit, 350, ["interest"], true] call EFUNC(maps,pointsNear);
        if (_ids isEqualTo []) exitWith {};
        // Braver civilians are more curious, scared ones stay away
        if (random 1 < (0.15 + 0.5 * (_state get "bravery")) && {(_state get "fear") < 0.15}) then {
            [_unit, "curious", [["point", _ids select 0]]] call EFUNC(brain,doActivity);
        };
    }] call EFUNC(brain,addHook);
}] call CBA_fnc_addEventHandler;
