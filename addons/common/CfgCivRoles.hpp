/*
 * Civilian roles. A role decides what a civilian looks like, when they are out,
 * where they spawn and which activities they pick from.
 *
 * units[] / activities[] are flat {name, weight, name, weight, ...} lists.
 * Unit names are Synixe Factions civilian types (Citizen_Polo_Pants) that are
 * resolved to synixe_factions_civilians_<type>_<nation>, or full class names.
 * units<Climate>[] (unitsWinter, unitsSummer, unitsArid) override units[] on that climate.
 * Nations can override any of these, see CfgCivNations.
 *
 * spawnAt:
 *   "home"  - inside a residential building (they live there)
 *   "point" - at a map point of one of pointTypes[] (or inside an area that lists the role)
 * urban: -1 anywhere, 0 rural only, 1 towns only, 2 cities only
 */
class CfgCivRoles {
    class Base {
        displayName = "";
        units[] = {"Citizen_Polo_Pants", 3, "Citizen_Polo_Shorts", 2};
        activities[] = {"wander", 1};
        hours[] = {0, 24};
        spawnAt = "home";
        pointTypes[] = {};
        urban = -1;
        density = 1;
        outdoor = 1;            // reduced at night and in rain
        maxRain = 1;            // will not be outdoors above this rain level
        bravery[] = {0.05, 0.35, 0.9};
        companionChance = 0;
        driveChance = 0;        // chance per activity choice to drive somewhere, if a car is parked nearby
        scope = 0;
    };

    class Resident: Base {
        scope = 2;
        displayName = "Resident";
        units[] = {"Citizen_Polo_Pants", 4, "Citizen_Polo_Shorts", 3, "Citizen_Sport", 1};
        unitsSummer[] = {"Citizen_Summer", 3, "Citizen_Polo_Shorts", 3, "Citizen_Polo_Pants", 1, "Citizen_Sport", 1};
        unitsWinter[] = {"Citizen_Winter", 1};
        activities[] = {"home", 5, "wander", 2, "visit", 3, "chat", 2, "sit", 1};
        density = 1;
        outdoor = 0;
        companionChance = 0.15;
        driveChance = 0.05;
    };

    class Pedestrian: Resident {
        displayName = "Pedestrian";
        activities[] = {"wander", 3, "visit", 4, "chat", 2, "sit", 1, "leave", 1};
        hours[] = {6.5, 22};
        outdoor = 1;
        maxRain = 0.6;
        density = 0.8;
        companionChance = 0.2;
    };

    class Business: Base {
        scope = 2;
        displayName = "Business";
        units[] = {"Citizen_Suit_Business", 3, "Citizen_Suit_Formal", 1};
        unitsWinter[] = {"Citizen_Suit_Business", 3, "Citizen_Winter", 1};
        activities[] = {"visit", 4, "wander", 1, "chat", 2, "leave", 1};
        hours[] = {7.5, 19};
        spawnAt = "point";
        pointTypes[] = {"work", "eat", "shop"};
        urban = 2;
        density = 0.4;
        maxRain = 0.8;
        bravery[] = {0, 0.25, 0.6};
    };

    class Construction: Base {
        scope = 2;
        displayName = "Construction Worker";
        units[] = {"Citizen_Construction", 1};
        activities[] = {"work", 8, "chat", 1, "sit", 1};
        hours[] = {6.5, 17.5};
        spawnAt = "point";
        pointTypes[] = {"construction"};
        maxRain = 0.7;
        density = 1;
        bravery[] = {0.2, 0.5, 0.9};
    };

    class Farmer: Base {
        scope = 2;
        displayName = "Farmer";
        units[] = {"Citizen_Farmer", 1};
        unitsWinter[] = {"Citizen_Winter", 1};
        activities[] = {"work", 8, "sit", 1};
        hours[] = {5.5, 19.5};
        spawnAt = "point";
        pointTypes[] = {"farm"};
        urban = 0;
        maxRain = 0.8;
        bravery[] = {0.2, 0.5, 0.9};
    };

    class Fisherman: Base {
        scope = 2;
        displayName = "Fisherman";
        units[] = {"Citizen_Fisherman", 1};
        activities[] = {"fish", 8, "chat", 1, "sit", 1};
        hours[] = {4.5, 20};
        spawnAt = "point";
        pointTypes[] = {"fish"};
        maxRain = 0.9;
        bravery[] = {0.2, 0.5, 0.9};
    };

    class Beachgoer: Base {
        scope = 2;
        displayName = "Beachgoer";
        units[] = {"Citizen_Summer", 4, "Citizen_Sport", 2, "Citizen_Polo_Shorts", 2};
        unitsWinter[] = {};
        activities[] = {"beach", 8, "chat", 1, "leave", 1};
        hours[] = {8.5, 19.5};
        spawnAt = "point";
        pointTypes[] = {"beach"};
        maxRain = 0.1;
        density = 1;
        companionChance = 0.35;
    };

    class Vendor: Base {
        scope = 2;
        displayName = "Vendor";
        units[] = {"Citizen_Polo_Pants", 2, "Citizen_Polo_Shorts", 1};
        activities[] = {"work", 6, "chat", 2, "sit", 1};
        maxPerPoint = 2;
        hours[] = {7, 20};
        spawnAt = "point";
        pointTypes[] = {"shop", "eat"};
        density = 0.5;
        maxRain = 0.8;
    };

    class Worshipper: Pedestrian {
        displayName = "Worshipper";
        activities[] = {"visit", 6, "chat", 2, "leave", 1};
        spawnAt = "point";
        pointTypes[] = {"worship"};
        density = 0.3;
    };

    class Driver: Base {
        scope = 1;
        displayName = "Driver";
        units[] = {"Citizen_Polo_Shorts", 3, "Citizen_Polo_Pants", 3, "Citizen_Suit_Business", 1};
        unitsWinter[] = {"Citizen_Winter", 1};
        activities[] = {"drive", 1};
        spawnAt = "road";
        outdoor = 0;
    };

    class Protester: Base {
        scope = 1;
        displayName = "Protester";
        units[] = {"Citizen_Polo_Pants", 3, "Citizen_Polo_Shorts", 2, "Citizen_Sport", 1};
        unitsWinter[] = {"Citizen_Winter", 1};
        activities[] = {"protest", 1};
        spawnAt = "point";
        pointTypes[] = {"protest"};
        outdoor = 0;
        bravery[] = {0.3, 0.6, 1};
    };

    // Emergency services crews, units come from CfgCivServices
    class Responder: Base {
        scope = 1;
        displayName = "Emergency Responder";
        units[] = {"Citizen_Paramedic", 1};
        activities[] = {"respond", 1};
        spawnAt = "road";
        outdoor = 0;
        bravery[] = {0.4, 0.7, 1};
    };
};
