#include "script_component.hpp"

// Owner side: a player keeps aiming at a civilian
[QGVAR(gunpoint), { _this call FUNC(gunpoint) }] call CBA_fnc_addEventHandler;
[QGVAR(question), { _this call FUNC(question) }] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled) || {!hasInterface}) exitWith {};

    call FUNC(addActions);

    ["unit", {
        params ["_new", "_old"];
        if (!isNull _old) then {
            _old removeEventHandler ["FiredMan", _old getVariable [QGVAR(firedEH), -1]];
            _old removeEventHandler ["GestureChanged", _old getVariable [QGVAR(gestureEH), -1]];
        };
        _new setVariable [QGVAR(firedEH), _new addEventHandler ["FiredMan", { _this call FUNC(onFiredMan) }]];
        _new setVariable [QGVAR(gestureEH), _new addEventHandler ["GestureChanged", { _this call FUNC(onGesture) }]];
    }, true] call CBA_fnc_addPlayerEventHandler;

    if (GVAR(gunpointEnabled)) then { [FUNC(gunpointCheck), 0.3] call CBA_fnc_addPerFrameHandler };
    if (GVAR(flyScareEnabled)) then { [FUNC(flyScare), 0.5] call CBA_fnc_addPerFrameHandler };
    if (GVAR(mimikry)) then { call FUNC(mimikry) };
}] call CBA_fnc_addEventHandler;
