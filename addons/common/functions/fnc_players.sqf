#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the player units civilians care about (alive, not virtual, not hidden).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Players <ARRAY>
 *
 * Public: Yes
 */

(call CBA_fnc_players) select {
    alive _x
    && {!(_x isKindOf "VirtualMan_F")}
    && {!isObjectHidden _x}
}
