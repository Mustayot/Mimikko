package org.mimikko.launcher;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;

import com.android.launcher3.Launcher;

import java.util.function.BooleanSupplier;

/** M46: try our Home filter, then our exact launcher; never resolve another app's Home. */
final class HomeEntry {
    private static final int TASK_FLAGS =
            Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED;

    private HomeEntry() {}

    static boolean open(Activity owner) {
        return open(() -> start(owner, homeTask().setPackage(owner.getPackageName())
                        .addCategory(Intent.CATEGORY_HOME)),
                () -> start(owner, homeTask().setClass(owner, Launcher.class)));
    }

    static boolean open(BooleanSupplier scopedHome, BooleanSupplier explicitLauncher) {
        return scopedHome.getAsBoolean() || explicitLauncher.getAsBoolean();
    }

    private static Intent homeTask() {
        return new Intent(Intent.ACTION_MAIN).addFlags(TASK_FLAGS);
    }

    private static boolean start(Activity owner, Intent target) {
        try {
            owner.startActivity(target);
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            return false;
        }
    }
}
