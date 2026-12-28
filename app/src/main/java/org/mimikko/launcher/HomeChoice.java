package org.mimikko.launcher;

import android.app.Activity;
import android.app.role.RoleManager;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Build;
import android.provider.Settings;

import java.util.function.IntConsumer;
import java.util.function.IntPredicate;

/** User-initiated role requests only. Neither a successful launch nor a result code implies a grant. */
public final class HomeChoice {
    // Launcher3's internal activity codes are below REQUEST_LAST (100); 46 is reserved here.
    private static final int REQUEST_HOME_CHOICE = 46;

    private HomeChoice() {}

    static boolean handles(int requestCode) {
        return requestCode == REQUEST_HOME_CHOICE;
    }

    /** Read-only; also used by the model worker, which has no Activity. */
    public static boolean held(Context owner) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                RoleManager roles = owner.getSystemService(RoleManager.class);
                if (roles != null && roles.isRoleAvailable(RoleManager.ROLE_HOME)) {
                    return roles.isRoleHeld(RoleManager.ROLE_HOME);
                }
            }
            ResolveInfo resolved = owner.getPackageManager().resolveActivity(
                    new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME),
                    PackageManager.MATCH_DEFAULT_ONLY);
            return resolved != null && resolved.activityInfo != null
                    && owner.getPackageName().equals(resolved.activityInfo.packageName);
        } catch (SecurityException denied) {
            return false;
        }
    }

    static boolean open(Activity owner, boolean requested) {
        return launchForResult(code -> {
            // A change away from us uses system settings, never a forced default.
            if (!requested || Build.VERSION.SDK_INT < 29) return false;
            RoleManager roles = owner.getSystemService(RoleManager.class);
            if (roles == null || !roles.isRoleAvailable(RoleManager.ROLE_HOME)
                    || roles.isRoleHeld(RoleManager.ROLE_HOME)) return false;
            // PermissionController obtains the requesting package from the for-result launch.
            owner.startActivityForResult(roles.createRequestRoleIntent(RoleManager.ROLE_HOME), code);
            return true;
        }, code -> owner.startActivityForResult(new Intent(Settings.ACTION_HOME_SETTINGS), code));
    }

    static boolean openRecoverySettings(Activity owner) {
        try {
            owner.startActivityForResult(new Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS),
                    REQUEST_HOME_CHOICE);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            try {
                owner.startActivityForResult(new Intent(Settings.ACTION_SETTINGS), REQUEST_HOME_CHOICE);
            } catch (ActivityNotFoundException | SecurityException denied) {
                return false;
            }
        }
        return true;
    }

    static boolean launchForResult(IntPredicate requestRole, IntConsumer openSettings) {
        try {
            if (requestRole.test(REQUEST_HOME_CHOICE)) return true;
        } catch (ActivityNotFoundException | SecurityException missing) {
            // Some system images expose the role without a usable request activity.
        }
        try {
            openSettings.accept(REQUEST_HOME_CHOICE);
            return true;
        } catch (ActivityNotFoundException | SecurityException missing) {
            return false;
        }
    }
}
