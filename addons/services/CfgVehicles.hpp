class CfgVehicles {
    class Logic;
    class Module_F: Logic {
        class AttributesBase {
            class Combo;
            class ModuleDescription;
        };
        class ModuleDescription;
    };

    class GVAR(moduleIncident): Module_F {
        scope = 2;
        displayName = "Emergency Call";
        icon = "\a3\ui_f\data\igui\cfg\simpletasks\types\heal_ca.paa";
        category = QEGVAR(main,modules);
        function = QFUNC(moduleIncident);
        functionPriority = 5;
        isGlobal = 0;
        isTriggerActivated = 1;
        isDisposable = 1;
        is3DEN = 0;

        class Attributes: AttributesBase {
            class Service: Combo {
                property = QGVAR(moduleIncident_service);
                displayName = "Service";
                typeName = "STRING";
                defaultValue = "'police'";
                class Values {
                    class police { name = "Police"; value = "police"; };
                    class ems { name = "EMS"; value = "ems"; };
                    class fire { name = "Fire"; value = "fire"; };
                };
            };
            class ModuleDescription: ModuleDescription {};
        };

        class ModuleDescription: ModuleDescription {
            description = "Calls an emergency service to the module's position when activated (sync a trigger, or at mission start). Stations are placed with the Station map points (Synixe Civilians - Map Data).";
        };
    };
};
