/*
 * Emergency services.
 * units[] / vehicles[]: Synixe Factions civilian types (resolved for the nation),
 *   "police:<type>" for Synixe Factions police (resolved for nation and police side),
 *   or full class names.
 * Missions can override a service with their own class CfgCivServices in description.ext.
 */
class CfgCivServices {
    class ems {
        displayName = "EMS";
        units[] = {"Citizen_Paramedic"};
        vehicles[] = {"Van_Ambulance"};
        crew[] = {2, 2, 3};
        workTime[] = {60, 120, 240};
        workRadius = 2;
        anims[] = {"RepairKneel", "Kneel", "Stand"};
    };
    class fire {
        displayName = "Fire";
        units[] = {"Citizen_Firefighter_SCBA", "Citizen_Firefighter"};
        vehicles[] = {"HEMTT_FireTruck", "Ram_Fire"};
        crew[] = {2, 3, 4};
        workTime[] = {120, 300, 600};
        workRadius = 12;
        anims[] = {"RepairStand", "Stand", "Kneel"};
    };
    class police {
        displayName = "Police";
        units[] = {"police:Policeman", "police:PolicemanPistol"};
        vehicles[] = {"police:Offroad_Police", "police:Van_Transport_Police", "police:Offroad_Covered_Police"};
        crew[] = {2, 2, 3};
        workTime[] = {180, 420, 900};
        workRadius = 15;
        anims[] = {"HandsBack", "Stand", "Briefing"};
    };
};
