/*
 * Nations map onto Synixe Factions civilian identities.
 * class Roles can override any CfgCivRoles entry for that nation.
 */
class CfgCivNations {
    class Base {
        displayName = "";
        class Roles {};
    };

    class Altian: Base { displayName = "Altian"; };
    class Asarta: Base { displayName = "Asarta"; };
    class Brienne: Base { displayName = "Brienne"; };
    class Calvane: Base { displayName = "Calvane"; };
    class Chernarus: Base { displayName = "Chernarus"; };
    class DalRiada: Base { displayName = "Dal Riada"; };
    class Drovak: Base { displayName = "Drovak"; };
    class Illanz: Base { displayName = "Illanz"; };
    class Joson: Base { displayName = "Joson"; };
    class Krasnovia: Base { displayName = "Krasnovia"; };
    class Livonia: Base { displayName = "Livonia"; };
    class Ngabiri: Base { displayName = "Ngabiri"; };
    class Sahrani: Base { displayName = "Sahrani"; };
    class Tanoan: Base { displayName = "Tanoan"; };
    class Tiyen: Base { displayName = "Tiyen"; };
    class Tura: Base { displayName = "Tura"; };
    class Virelia: Base { displayName = "Virelia"; };

    class Takistan: Base {
        displayName = "Takistan";
        class Roles {
            class Resident {
                units[] = {"Citizen_Djellaba", 6, "Citizen_Polo_Pants", 2, "Citizen_Sport", 1};
                unitsSummer[] = {"Citizen_Djellaba", 6, "Citizen_Polo_Pants", 2, "Citizen_Polo_Shorts", 1};
            };
            class Pedestrian: Resident {};
            class Worshipper: Resident {};
            class Vendor {
                units[] = {"Citizen_Djellaba", 3, "Citizen_Polo_Pants", 1};
            };
            class Beachgoer {
                units[] = {"Citizen_Djellaba", 1, "Citizen_Polo_Shorts", 1, "Citizen_Sport", 1};
            };
            class Driver {
                units[] = {"Citizen_Djellaba", 4, "Citizen_Polo_Pants", 2};
            };
            class Protester {
                units[] = {"Citizen_Djellaba", 4, "Citizen_Polo_Pants", 2};
            };
        };
    };
    class Luban: Takistan { displayName = "Luban"; };
    class Marar: Takistan { displayName = "Marar"; };
};
