package org.mimikko.launcher;

import android.app.Activity;
import android.app.role.RoleManager;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Build;
import android.provider.Settings;

/** User-initiated role requests only. Neither a successful launch nor a result code implies a grant. */
final class HomeChoice {
    private HomeChoice() {}

    static boolean held(Activity owner) {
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
        // A change away from us always goes through system settings, never a forced default.
        if (requested && Build.VERSION.SDK_INT >= 29) {
            try {
                RoleManager roles = owner.getSystemService(RoleManager.class);
                if (roles != null && roles.isRoleAvailable(RoleManager.ROLE_HOME)
                        && !roles.isRoleHeld(RoleManager.ROLE_HOME)) {
                    owner.startActivity(roles.createRequestRoleIntent(RoleManager.ROLE_HOME));
                    return true;
                }
            } catch (ActivityNotFoundException | SecurityException missing) {
                // Some system images expose the role without the request activity.
            }
        }
        try {
            owner.startActivity(new Intent(Settings.ACTION_HOME_SETTINGS));
            return true;
        } catch (ActivityNotFoundException | SecurityException missing) {
            return false;
        }
    }
}
