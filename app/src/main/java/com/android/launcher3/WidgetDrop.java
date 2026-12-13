package com.android.launcher3;

import java.util.function.BooleanSupplier;

/** Authorize only the ID allocated for this drop. An activity result never chooses what to delete. */
final class WidgetDrop {
    enum Next { CANCEL, CONFIGURE, PLACE }

    /** A platform that rejects a direct bind can still present its system consent dialog. */
    static boolean bindWithGrant(BooleanSupplier bind) {
        try {
            return bind.getAsBoolean();
        } catch (SecurityException denied) {
            return false;
        }
    }

    static Next afterResult(int allocated, int returned, boolean ok, boolean sameBinding,
            boolean vacant, boolean needsConfiguration, boolean configurationResult) {
        if (allocated <= 0 || allocated != returned || !ok || !sameBinding || !vacant) {
            return Next.CANCEL;
        }
        return needsConfiguration && !configurationResult ? Next.CONFIGURE : Next.PLACE;
    }

    static boolean matches(int id, int[] owned, Object expected, Object actual,
            Object expectedUser, Object actualUser, Object currentUser) {
        if (id <= 0 || expected == null || !expected.equals(actual)
                || currentUser == null || !currentUser.equals(expectedUser)
                || !currentUser.equals(actualUser)) return false;
        for (int candidate : owned) if (candidate == id) return true;
        return false;
    }
}
