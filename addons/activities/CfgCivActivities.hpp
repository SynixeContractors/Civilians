/*
 * Activities civilians do between reactions. Roles pick from these by weight.
 * function is called with [state, mode], see synixe_civs_brain_fnc_registerActivity.
 * Animation sets per activity can be changed here without touching code.
 * weightRain and weightNight multiply an activity's weight in full rain and at night
 * (default 1): rain and darkness send people home and empty the beach.
 */
class CfgCivActivities {
    class home { function = QFUNC(home); weightRain = 3; weightNight = 3; anims[] = {"Stand", "SitGround", "HandsBack", "Lean"}; animsNight[] = {"Lie", "SitGround"}; };
    class wander { function = QFUNC(wander); weightRain = 0.3; weightNight = 0.4; anims[] = {"Stand", "HandsBack"}; };
    class visit {
        function = QFUNC(visit);
        weightRain = 0.7;
        weightNight = 0.5;
        types[] = {"eat", "shop", "meet", "worship", "relax", "work"};
        class Anims {
            eat[] = {"Stand", "Lean", "SitGround"};
            shop[] = {"Stand", "HandsBack"};
            meet[] = {"Talk", "Listen", "Stand"};
            worship[] = {"Stand", "Kneel"};
            relax[] = {"SitGround", "Lean"};
            work[] = {"Stand", "Briefing", "HandsBack"};
        };
    };
    class chat { function = QFUNC(chat); weightRain = 0.4; weightNight = 0.6; };
    class sit { function = QFUNC(sit); weightRain = 0.2; weightNight = 0.5; anims[] = {"SitGround"}; };
    class work {
        function = QFUNC(work);
        class Anims {
            construction[] = {"RepairKneel", "RepairStand", "Kneel", "RepairProne", "Briefing"};
            farm[] = {"Kneel", "RepairKneel", "Stand"};
            fish[] = {"Stand", "SitGround"};
            shop[] = {"Stand", "HandsBack", "Lean", "Talk"};
            eat[] = {"Stand", "HandsBack", "Lean"};
            work[] = {"Stand", "Briefing", "HandsBack", "RepairStand"};
            default[] = {"Stand", "Kneel", "RepairStand"};
        };
    };
    class beach { function = QFUNC(beach); weightRain = 0; weightNight = 0.1; anims[] = {"Lie", "Lie", "SitGround", "Exercise", "Stand"}; };
    class fish { function = QFUNC(fish); weightRain = 0.4; weightNight = 0.5; anims[] = {"Stand", "SitGround", "HandsBack"}; };
    class leave { function = QFUNC(leave); status = "leaving"; };
    class accompany { function = QFUNC(accompany); };
    class curious { function = QFUNC(curious); status = "curious"; weightRain = 0.5; weightNight = 0.7; anims[] = {"Stand", "HandsBack", "Talk", "Listen"}; };
};
