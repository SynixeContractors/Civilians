private _category = [SETTINGS_CATEGORY, "10. Emergency Services"];

[QGVAR(ems), "CHECKBOX", ["EMS", "Ambulances respond to injured and killed civilians."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(fire), "CHECKBOX", ["Fire", "Fire trucks respond to destroyed vehicles and buildings."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(police), "CHECKBOX", ["Police", "Police respond to theft, unrest in towns and protests."], _category, true, true] call CBA_fnc_addSetting;
[QGVAR(policeSide), "LIST", ["Police side", ""], _category, [["CIV", "INDEP", "BLUFOR", "OPFOR"], ["Civilian", "Independent", "BLUFOR", "OPFOR"], 0], true] call CBA_fnc_addSetting;
[QGVAR(maxResponses), "SLIDER", ["Max responses per service", "How many vehicles of one service can be out at once."], _category, [0, 10, 2, 0], true] call CBA_fnc_addSetting;
[QGVAR(delay), "SLIDER", ["Response delay (s)", "Average time from the incident to dispatch."], _category, [0, 900, 90, 0], true] call CBA_fnc_addSetting;
[QGVAR(maxLevel), "LIST", ["Stay out above heat", "Services will not drive into areas at or above this heat level."], _category, [[1, 2, 3, 99], ["Tense", "Dangerous", "Warzone", "Never stay out"], 2], true] call CBA_fnc_addSetting;
[QGVAR(stationRange), "SLIDER", ["Station range", "Responders come from the nearest station within this range, otherwise from a road out of sight."], _category, [500, 20000, 6000, 0], true] call CBA_fnc_addSetting;
[QGVAR(cooldown), "SLIDER", ["Area cooldown (s)", "A service does not respond to the same area again within this time."], _category, [0, 3600, 600, 0], true] call CBA_fnc_addSetting;
