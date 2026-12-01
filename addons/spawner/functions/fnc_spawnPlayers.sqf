#include "..\script_component.hpp"
/*
 * Author: Synixe Contractors
 * Returns the players civilians spawn around (not flying high or fast).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Players <ARRAY>
 *
 * Public: No
 */

(call EFUNC(common,players)) select {
    private _vehicle = vehicle _x;
    _vehicle == _x
    || {((getPosATL _vehicle) select 2) < GVAR(heightLimit) && {speed _vehicle < GVAR(speedLimit)}}
}
