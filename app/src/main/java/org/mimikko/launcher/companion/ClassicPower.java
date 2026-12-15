package org.mimikko.launcher.companion;

/** One foreground L3 battery reaction stream. No polling, background state or fabricated event. */
final class ClassicPower {
    enum Action {
        CHARGING("charging"), CHARGED("charged"), LOW_POWER("lowpower");

        final String machineName;

        Action(String machineName) { this.machineName = machineName; }
    }

    private int previousPlugged = -1;
    private boolean connectedNoticeSeen;

    Action connected() {
        if (connectedNoticeSeen) return null;
        connectedNoticeSeen = true;
        return Action.CHARGING;
    }

    Action sample(int plugged, int level, int scale, boolean initialSticky) {
        if (plugged < 0) return null;
        if (initialSticky) {
            // A returned/callback sticky snapshot initializes the window, not an unplug event.
            if (previousPlugged < 0) previousPlugged = plugged;
            return null;
        }
        boolean unplugged = previousPlugged > 0 && plugged == 0;
        previousPlugged = plugged;
        if (!unplugged) return null;
        connectedNoticeSeen = false;
        if (scale <= 0 || level < 0 || level > scale) return null;
        float fraction = (float) level / scale;
        if (fraction >= .8f) return Action.CHARGED;
        if (fraction <= .2f) return Action.LOW_POWER;
        return null;
    }
}
