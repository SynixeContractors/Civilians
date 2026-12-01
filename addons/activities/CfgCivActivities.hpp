/*
 * Activities civilians do between reactions. Roles pick from these by weight.
 * function is called with [state, mode], see synixe_civs_brain_fnc_registerActivity.
 * Animation sets per activity can be changed here without touching code.
 */
class CfgCivActivities {
    class home { function = QFUNC(home); anims[] = {"Stand", "SitGround", "HandsBack", "Lean"}; animsNight[] = {"Lie", "SitGround"}; };
    class wander { function = QFUNC(wander); anims[] = {"Stand", "HandsBack"}; };
    class visit {
        function = QFUNC(visit);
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
    class chat { function = QFUNC(chat); };
    class sit { function = QFUNC(sit); anims[] = {"SitGround"}; };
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
    class beach { function = QFUNC(beach); anims[] = {"Lie", "Lie", "SitGround", "Exercise", "Stand"}; };
    class fish { function = QFUNC(fish); anims[] = {"Stand", "SitGround", "HandsBack"}; };
    class leave { function = QFUNC(leave); status = "leaving"; };
    class accompany { function = QFUNC(accompany); };
    class curious { function = QFUNC(curious); status = "curious"; anims[] = {"Stand", "HandsBack", "Talk", "Listen"}; };
};
