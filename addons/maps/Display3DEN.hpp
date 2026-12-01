class ctrlMenuStrip;
class Display3DEN {
    class Controls {
        class MenuStrip: ctrlMenuStrip {
            class Items {
                class Tools {
                    items[] += {QGVAR(menu)};
                };
                class GVAR(menu) {
                    text = "Civilian Map Data";
                    items[] = {
                        QGVAR(menuExport), QGVAR(menuImport), QGVAR(menuImportClipboard), QGVAR(menuAutoNear), QGVAR(menuAutoAll),
                        QGVAR(menuValidate), QGVAR(menuStats), QGVAR(menuClearAuto), QGVAR(menuClear)
                    };
                };
                class GVAR(menuExport) {
                    text = "Export map data to clipboard (for embedding)";
                    action = QUOTE(call FUNC(edenExport));
                };
                class GVAR(menuImport) {
                    text = "Load embedded map data (replaces points)";
                    action = QUOTE(call FUNC(edenImport));
                };
                class GVAR(menuImportClipboard) {
                    text = "Load map data from clipboard (replaces points)";
                    action = QUOTE(call FUNC(edenImportClipboard));
                };
                class GVAR(menuAutoNear) {
                    text = "Auto-generate points around camera (1.5 km)";
                    action = QUOTE([ARR_2(getPosATL get3DENCamera,1500)] call FUNC(edenAutoGenerate));
                };
                class GVAR(menuAutoAll) {
                    text = "Auto-generate points for the whole terrain (slow)";
                    action = QUOTE([ARR_2([ARR_3(worldSize / 2,worldSize / 2,0)],worldSize)] call FUNC(edenAutoGenerate));
                };
                class GVAR(menuValidate) {
                    text = "Validate points";
                    action = QUOTE(call FUNC(edenValidate));
                };
                class GVAR(menuStats) {
                    text = "Show point counts";
                    action = QUOTE(call FUNC(edenStats));
                };
                class GVAR(menuClearAuto) {
                    text = "Delete auto-generated points";
                    action = QUOTE([true] call FUNC(edenClear));
                };
                class GVAR(menuClear) {
                    text = "Delete all map points";
                    action = QUOTE([false] call FUNC(edenClear));
                };
            };
        };
    };
};
