/*
 * Reactions interrupt activities. The highest priority reaction wins.
 * function is called with [state, mode, args], mode is "start", "update", "tick" or "end".
 * start/tick return the delay until the next tick, -1 to end the reaction.
 */
class CfgCivReactions {
    class captive { function = QFUNC(react_captive); priority = PRIO_CAPTIVE; status = "captive"; };
    class surrender { function = QFUNC(react_surrender); priority = PRIO_SURRENDER; status = "surrendered"; };
    class panic { function = QFUNC(react_panic); priority = PRIO_PANIC; status = "panic"; };
    class shelter { function = QFUNC(react_shelter); priority = PRIO_SHELTER; status = "shelter"; };
    class getDown { function = QFUNC(react_getDown); priority = PRIO_GETDOWN; status = "down"; };
    class stop { function = QFUNC(react_stop); priority = PRIO_STOP; status = "stopped"; };
    class sentAway { function = QFUNC(react_sentAway); priority = PRIO_SENTAWAY; status = "sentAway"; };
    class avoid { function = QFUNC(react_avoid); priority = PRIO_AVOID; status = "avoiding"; };
    class wary { function = QFUNC(react_wary); priority = PRIO_WARY; status = "wary"; };
};
