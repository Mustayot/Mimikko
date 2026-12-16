package org.mimikko.launcher.planner;

/** M220 closes only for its successful M221 result. Tokens are local to the open picker. */
final class RosterTaskReturn {
    static final int REQUEST = 2233;
    private static final int RESULT_OK = -1; // Activity.RESULT_OK in the original result contract.

    enum Outcome { IGNORE, REOPEN, ACCEPT }

    static final class Attempt {
        private Attempt() { }
    }

    private Attempt pending;
    private boolean retired;

    Attempt begin() {
        if (retired || pending != null) return null;
        pending = new Attempt();
        return pending;
    }

    boolean waiting() {
        return pending != null;
    }

    Outcome finish(Attempt owner, int request, int result) {
        if (retired || pending == null || pending != owner || request != REQUEST) return Outcome.IGNORE;
        pending = null;
        if (result != RESULT_OK) return Outcome.REOPEN;
        retire();
        return Outcome.ACCEPT;
    }

    void retire() {
        pending = null;
        retired = true;
    }
}
