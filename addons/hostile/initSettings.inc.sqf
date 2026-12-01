private _category = [SETTINGS_CATEGORY, "9. Hostile Civilians"];
private _sides = [[0, 1, 2], ["OPFOR", "BLUFOR", "Independent"], 0];

[QGVAR(informantChance), "SLIDER", ["Informant chance", "Chance a civilian secretly reports player positions. Areas can override this."], _category, [0, 1, 0, 2], true] call CBA_fnc_addSetting;
[QGVAR(informantSide), "LIST", ["Informants report to", ""], _category, _sides, true] call CBA_fnc_addSetting;
[QGVAR(informantRange), "SLIDER", ["Informant spotting range", ""], _category, [50, 1000, 300, 0], true] call CBA_fnc_addSetting;
[QGVAR(informantDelay), "SLIDER", ["Informant call duration (s)", "How long the call takes before the enemy knows. Stop them in time and nothing is reported."], _category, [3, 120, 25, 0], true] call CBA_fnc_addSetting;
[QGVAR(revealRadius), "SLIDER", ["Reveal radius", "Enemy groups within this distance of the reported players learn about them."], _category, [100, 5000, 1500, 0], true] call CBA_fnc_addSetting;
[QGVAR(insurgentChance), "SLIDER", ["Insurgent chance", "Chance a civilian is a hidden insurgent. Areas can override this."], _category, [0, 1, 0, 2], true] call CBA_fnc_addSetting;
[QGVAR(insurgentSide), "LIST", ["Insurgents fight for", ""], _category, _sides, true] call CBA_fnc_addSetting;
[QGVAR(insurgentRange), "SLIDER", ["Insurgent attack range", "Insurgents may attack players closer than this."], _category, [5, 300, 40, 0], true] call CBA_fnc_addSetting;
[QGVAR(insurgentAggression), "SLIDER", ["Insurgent aggression", "Chance per check (every few seconds) an insurgent near players attacks. Rises with heat."], _category, [0, 1, 0.08, 2], true] call CBA_fnc_addSetting;
[QGVAR(insurgentWeapons), "EDITBOX", ["Insurgent weapons", "weapon:magazine pairs, one is picked at random."], _category, "hgun_Rook40_F:16Rnd_9x21_Mag, hgun_Pistol_01_F:10Rnd_9x21_Mag, arifle_AKS_F:30Rnd_545x39_Mag_F, arifle_AKM_F:30Rnd_762x39_Mag_F, sgun_HunterShotgun_01_F:2Rnd_12Gauge_Pellets", true] call CBA_fnc_addSetting;
[QGVAR(heatBoost), "SLIDER", ["Hostility from heat", "How much informant and insurgent chances grow in tense areas (per heat level)."], _category, [0, 2, 0.5, 2], true] call CBA_fnc_addSetting;
[QGVAR(protestThrowing), "CHECKBOX", ["Protesters throw things", "At intensity 2 and 3."], _category, true, true] call CBA_fnc_addSetting;
