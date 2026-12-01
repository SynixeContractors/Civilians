#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns cached information about a point type.
 *
 * Arguments:
 * 0: Type <STRING>
 *
 * Return Value:
 * [isArea, capacity, areaPerCiv, ambient, color, icon, displayName], [] if unknown <ARRAY>
 *
 * Public: No
 */

params [["_type", "", [""]]];

if (isNil QGVAR(typeCache)) then { GVAR(typeCache) = createHashMap };
GVAR(typeCache) getOrDefaultCall [toLower _type, {
    private _cfg = configFile >> "CfgCivPointTypes" >> _type;
    if (!isClass _cfg || {configName _cfg == "Base"}) exitWith { [] };
    [
        getNumber (_cfg >> "area") > 0,
        getNumber (_cfg >> "capacity"),
        getNumber (_cfg >> "areaPerCiv"),
        getNumber (_cfg >> "ambient") > 0,
        getArray (_cfg >> "color"),
        getText (_cfg >> "icon"),
        getText (_cfg >> "displayName")
    ]
}, true]
