#include "..\script_component.hpp"

["inHours: daytime window", {
    [[[8, 17], 12] call FUNC(inHours), "noon"] call hemtt_fnc_assert;
    [[[8, 17], 8] call FUNC(inHours), "start is inclusive"] call hemtt_fnc_assert;
    [!([[8, 17], 17] call FUNC(inHours)), "end is exclusive"] call hemtt_fnc_assert;
    [!([[8, 17], 3] call FUNC(inHours)), "night"] call hemtt_fnc_assert;
}] call hemtt_fnc_test;

["inHours: overnight window", {
    [[[22, 6], 23] call FUNC(inHours), "before midnight"] call hemtt_fnc_assert;
    [[[22, 6], 2] call FUNC(inHours), "after midnight"] call hemtt_fnc_assert;
    [!([[22, 6], 12] call FUNC(inHours)), "noon"] call hemtt_fnc_assert;
    [[[20, 30], 4] call FUNC(inHours), "end past 24"] call hemtt_fnc_assert;
}] call hemtt_fnc_test;

["inHours: all day and offsets", {
    [[[0, 24], 13.5] call FUNC(inHours), "all day"] call hemtt_fnc_assert;
    [[[], 3] call FUNC(inHours), "defaults to all day"] call hemtt_fnc_assert;
    [[[8, 17], 18, 2] call FUNC(inHours), "offset moves the window later"] call hemtt_fnc_assert;
    [!([[8, 17], 8.5, 2] call FUNC(inHours)), "offset moves the start"] call hemtt_fnc_assert;
    [[[20, 23], 0.5, 2] call FUNC(inHours), "offset wraps past midnight"] call hemtt_fnc_assert;
}] call hemtt_fnc_test;

["parseWeights: string", {
    private _weights = ["Farmer: 2, Fisher:0.5; worker"] call FUNC(parseWeights);
    [_weights getOrDefault ["farmer", -1], 2] call hemtt_fnc_assertEq;
    [_weights getOrDefault ["fisher", -1], 0.5] call hemtt_fnc_assertEq;
    [_weights getOrDefault ["worker", -1], 1, "no weight defaults to 1"] call hemtt_fnc_assertEq;
    [count _weights, 3] call hemtt_fnc_assertEq;
    [count ([""] call FUNC(parseWeights)), 0] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["parseWeights: array", {
    private _weights = [["Farmer", ["Fisher", 3], ["", 4]]] call FUNC(parseWeights);
    [_weights getOrDefault ["farmer", -1], 1] call hemtt_fnc_assertEq;
    [_weights getOrDefault ["fisher", -1], 3] call hemtt_fnc_assertEq;
    [count _weights, 2, "empty names are skipped"] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["selectWeighted", {
    [isNil { [[], []] call FUNC(selectWeighted) }, "no items"] call hemtt_fnc_assert;
    [isNil { [["a", "b"], [0, 0]] call FUNC(selectWeighted) }, "no weight"] call hemtt_fnc_assert;
    for "_i" from 1 to 20 do {
        [[["a", "b"], [0, 1]] call FUNC(selectWeighted), "b"] call hemtt_fnc_assertEq;
    };
}] call hemtt_fnc_test;

["randomPosInArea: stays inside", {
    {
        private _area = _x;
        _area params ["_center", "_a", "_b", "_angle", "_rect"];
        for "_i" from 1 to 50 do {
            private _pos = [_area, false] call FUNC(randomPosInArea);
            [_pos inArea [_center, _a + 0.01, _b + 0.01, _angle, _rect], format ["%1 outside %2", _pos, _area]] call hemtt_fnc_assert;
        };
    } forEach [
        [[1000, 1000, 0], 100, 20, 0, false],
        [[1000, 1000, 0], 100, 20, 30, false],
        [[1000, 1000, 0], 100, 20, 30, true],
        [[1000, 1000, 0], 50, 200, 135, true]
    ];
}] call hemtt_fnc_test;
