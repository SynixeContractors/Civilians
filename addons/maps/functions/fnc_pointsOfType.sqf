#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns ids of every known point of a type (does not trigger detection).
 *
 * Arguments:
 * 0: Type <STRING>
 *
 * Return Value:
 * Point ids <ARRAY>
 *
 * Public: Yes
 */

params [["_type", "", [""]]];
+(GVAR(byType) getOrDefault [toLower _type, []])
