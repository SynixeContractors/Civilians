class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Edit;
            class Checkbox;
            class ModuleDescription;
        };
        class ModuleDescription;
    };

    class GVAR(moduleArea): Module_F {
        scope = 2;
        displayName = "Civilian Area";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\meet_ca.paa";
        category = QEGVAR(main,modules);
        function = QFUNC(moduleArea);
        functionPriority = 1;
        isGlobal = 0;
        isTriggerActivated = 0;
        isDisposable = 1;
        is3DEN = 0;
        canSetArea = 1;
        canSetAreaShape = 1;
        canSetAreaHeight = 0;

        class AttributeValues {
            size3[] = {100, 100, -1};
            isRectangle = 0;
        };

        class Attributes: AttributesBase {
            class Roles: Edit {
                property = QGVAR(moduleArea_roles);
                displayName = "Roles";
                tooltip = "Roles that live or work here, with optional weights. Example: 'Construction:3, Vendor:1'. Roles: Resident, Pedestrian, Business, Construction, Farmer, Fisherman, Beachgoer, Vendor, Worshipper, Protester.";
                typeName = "STRING";
                defaultValue = "''";
            };
            class Count: Edit {
                property = QGVAR(moduleArea_count);
                displayName = "Role civilians";
                tooltip = "How many civilians of the listed roles are present when players are near.";
                typeName = "NUMBER";
                defaultValue = 6;
            };
            class Density: Edit {
                property = QGVAR(moduleArea_density);
                displayName = "Normal population";
                tooltip = "Multiplier on the normal population inside the area. 0 removes everyone except the listed roles, 1 leaves it unchanged.";
                typeName = "NUMBER";
                defaultValue = 1;
            };
            class Hostile: Checkbox {
                property = QGVAR(moduleArea_hostile);
                displayName = "Own hostile chances";
                tooltip = "Use the chances below for civilians spawned in this area instead of the mission settings.";
                typeName = "BOOL";
                defaultValue = "false";
            };
            class Informants: Edit {
                property = QGVAR(moduleArea_informants);
                displayName = "Informant chance";
                tooltip = "Chance a civilian spawned in this area is an informant. Needs 'Own hostile chances'.";
                control = "Slider";
                typeName = "NUMBER";
                defaultValue = 0.1;
            };
            class Insurgents: Edit {
                property = QGVAR(moduleArea_insurgents);
                displayName = "Insurgent chance";
                tooltip = "Chance a civilian spawned in this area is a hidden insurgent. Needs 'Own hostile chances'.";
                control = "Slider";
                typeName = "NUMBER";
                defaultValue = 0.05;
            };
            class ModuleDescription: ModuleDescription {};
        };

        class ModuleDescription: ModuleDescription {
            description = "Defines an area where specific kinds of civilians live or work, and/or changes the normal population density inside it. Use the module's own area, or sync it to triggers. Civilians placed in the editor and synced to the module become part of the ambient population.";
            sync[] = {"EmptyDetector", "AnyBrain"};
        };
    };

    class GVAR(moduleExclusion): Module_F {
        scope = 2;
        displayName = "Civilian Exclusion Zone";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\danger_ca.paa";
        category = QEGVAR(main,modules);
        function = QFUNC(moduleExclusion);
        functionPriority = 1;
        isGlobal = 0;
        isTriggerActivated = 0;
        isDisposable = 1;
        is3DEN = 0;
        canSetArea = 1;
        canSetAreaShape = 1;
        canSetAreaHeight = 0;

        class AttributeValues {
            size3[] = {200, 200, -1};
            isRectangle = 0;
        };

        class Attributes: AttributesBase {
            class ModuleDescription: ModuleDescription {};
        };

        class ModuleDescription: ModuleDescription {
            description = "Civilians will not spawn or walk inside this area. Use the module's own area, or sync it to triggers.";
            sync[] = {"EmptyDetector"};
        };
    };
};
