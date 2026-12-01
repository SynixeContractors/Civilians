/*
 * Ambient animation sets. Animations are validated against CfgMovesMaleSdr on load,
 * any that do not exist are dropped with a warning.
 * loop = 1: keep cycling through anims[] until stopped
 * blend = 1: the anims connect to normal standing, so the unit plays its way in and
 *            out instead of snapping. Other sets still try to blend between their own
 *            anims, and snap only if the engine has no way between them.
 * Civilians carry no weapons, so every set uses unarmed animations.
 */
class CfgCivAnims {
    class Stand {
        anims[] = {
            "HubStandingUA_idle1", "HubStandingUA_idle2", "HubStandingUA_idle3", "HubStandingUA_move1", "HubStandingUA_move2",
            "HubStandingUB_idle1", "HubStandingUB_idle2", "HubStandingUB_idle3", "HubStandingUB_move1",
            "HubStandingUC_idle1", "HubStandingUC_idle2", "HubStandingUC_idle3", "HubStandingUC_move1", "HubStandingUC_move2"
        };
        loop = 1;
    };
    class HandsBack { anims[] = {"InBaseMoves_HandsBehindBack1", "InBaseMoves_HandsBehindBack2"}; loop = 1; };
    class Lean { anims[] = {"InBaseMoves_Lean1"}; loop = 1; };
    class Idle { anims[] = {"Acts_CivilIdle_1", "Acts_CivilIdle_2"}; loop = 1; };
    class Talk { anims[] = {"Acts_CivilTalking_1", "Acts_CivilTalking_2"}; loop = 1; };
    class Listen { anims[] = {"Acts_CivilListening_1", "Acts_CivilListening_2"}; loop = 1; };
    class SitGround { anims[] = {"AmovPsitMstpSnonWnonDnon_ground"}; loop = 1; blend = 1; };
    class Lie { anims[] = {"AinjPpneMstpSnonWnonDnon"}; loop = 1; };
    class Kneel { anims[] = {"AmovPknlMstpSnonWnonDnon"}; loop = 1; blend = 1; };
    class RepairKneel { anims[] = {"InBaseMoves_repairVehicleKnl"}; loop = 1; };
    class RepairStand { anims[] = {"InBaseMoves_assemblingVehicleErc"}; loop = 1; };
    class RepairProne { anims[] = {"InBaseMoves_repairVehiclePne"}; loop = 1; };
    class Briefing { anims[] = {"HubBriefing_loop", "HubBriefing_lookAround1", "HubBriefing_lookAround2", "HubBriefing_scratch", "HubBriefing_stretch", "HubBriefing_think"}; loop = 1; };
    class Exercise { anims[] = {"AmovPercMstpSnonWnonDnon_exercisekneeBendA", "AmovPercMstpSnonWnonDnon_exercisekneeBendB", "AmovPercMstpSnonWnonDnon_exercisePushup"}; loop = 1; blend = 1; };
    class Hide { anims[] = {"Acts_CivilHiding_1", "Acts_CivilHiding_2"}; loop = 1; };
    class Shocked { anims[] = {"Acts_CivilShocked_1", "Acts_CivilShocked_2"}; loop = 0; };
};
