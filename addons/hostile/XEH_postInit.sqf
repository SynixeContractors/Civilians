#include "script_component.hpp"

[QGVAR(reveal), { _this call FUNC(reveal) }] call CBA_fnc_addEventHandler;
[QGVAR(activate), { _this call FUNC(activateInsurgent) }] call CBA_fnc_addEventHandler;

["CBA_settingsInitialized", {
    if (!EGVAR(main,enabled)) exitWith {};

    if (IS_CIV_HOST) then {
        [FUNC(hook)] call EFUNC(brain,addHook);
    };

    if (isServer) then {
        [FUNC(flagProvider)] call EFUNC(spawner,addFlagProvider);
        [QGVAR(startProtest), { _this call FUNC(startProtest) }] call CBA_fnc_addEventHandler;
        [QGVAR(stopProtest), { _this call FUNC(stopProtest) }] call CBA_fnc_addEventHandler;
        [QGVAR(activateArea), { _this call FUNC(activateInsurgents) }] call CBA_fnc_addEventHandler;
        [FUNC(protestPass), 5] call CBA_fnc_addPerFrameHandler;
    };
}] call CBA_fnc_addEventHandler;
