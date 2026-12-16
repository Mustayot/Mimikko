package org.mimikko.launcher.companion;

/** L3 NetworkReceiver.a: the destination alone cannot distinguish the two disconnect orders. */
enum ClassicConnectivity {
    OFFLINE, MOBILE, WIFI, OTHER;

    enum Action {
        MOBILE_ON("network_yes"), MOBILE_OFF("network_no"), WIFI_ON("wifi_yes"), WIFI_OFF("wifi_no");

        final String machineName;
        Action(String name) { machineName = name; }
    }

    Action enteringFrom(ClassicConnectivity prior) {
        // Never reinterpret an unsupported route, including a VPN, as a loss or a new connection.
        if (prior == OTHER || this == OTHER || prior == this) return null;
        switch (this) {
            case WIFI: return Action.WIFI_ON;
            case MOBILE: return Action.MOBILE_ON;
            default: return prior == WIFI ? Action.WIFI_OFF : Action.MOBILE_OFF;
        }
    }
}
