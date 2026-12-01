class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Edit;
            class Combo;
            class ModuleDescription;
        };
        class ModuleDescription;
    };

    class GVAR(moduleProtest): Module_F {
        scope = 2;
        displayName = "Civilian Protest";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\attack_ca.paa";
        category = QEGVAR(main,modules);
        function = QFUNC(moduleProtest);
        functionPriority = 5;
        isGlobal = 0;
        isTriggerActivated = 1;
        isDisposable = 1;
        is3DEN = 0;
        canSetArea = 1;
        canSetAreaShape = 0;
        canSetAreaHeight = 0;

        class AttributeValues {
            size3[] = {25, 25, -1};
            isRectangle = 0;
        };

        class Attributes: AttributesBase {
            class Size: Edit {
                property = QGVAR(moduleProtest_size);
                displayName = "Protesters";
                typeName = "NUMBER";
                defaultValue = 15;
            };
            class Intensity: Combo {
                property = QGVAR(moduleProtest_intensity);
                displayName = "Intensity";
                tooltip = "How the crowd behaves. Gunfire and casualties disperse any crowd, violent ones take more.";
                typeName = "NUMBER";
                defaultValue = 1;
                class Values {
                    class Peaceful { name = "Peaceful"; value = 1; };
                    class Angry { name = "Angry (throwing things)"; value = 2; };
                    class Violent { name = "Violent (hard to disperse)"; value = 3; };
                };
            };
            class Duration: Edit {
                property = QGVAR(moduleProtest_duration);
                displayName = "Duration (minutes)";
                tooltip = "0 lasts until dispersed or stopped by script";
                typeName = "NUMBER";
                defaultValue = 30;
            };
            class ModuleDescription: ModuleDescription {};
        };

        class ModuleDescription: ModuleDescription {
            description = "Starts a civilian protest in the area when activated (sync a trigger, or it starts at mission start). The module direction faces what they protest at. Gunfire and casualties disperse the crowd.";
        };
    };
};
