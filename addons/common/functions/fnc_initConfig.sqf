#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Caches static configuration (animation sets). Roles are resolved lazily as
 * they depend on the nation setting.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Public: No
 */

GVAR(anims) = createHashMap;
GVAR(roleCache) = createHashMap;

private _moves = configFile >> "CfgMovesMaleSdr" >> "States";
{
    private _set = configName _x;
    private _anims = getArray (_x >> "anims") select {
        if (isClass (_moves >> _x)) then {
            true
        } else {
            WARNING_2("Animation %1 in set %2 does not exist, skipping",_x,_set);
            false
        };
    };
    GVAR(anims) set [toLower _set, [_anims, getNumber (_x >> "loop") > 0, getNumber (_x >> "blend") > 0]];
} forEach ("true" configClasses (configFile >> "CfgCivAnims"));
