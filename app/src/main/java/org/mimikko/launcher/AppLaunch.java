package org.mimikko.launcher;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.UserHandle;
import android.os.UserManager;

/** Revalidate workspace and drawer entries at the last possible point before dispatch. */
public final class AppLaunch {
    public static boolean start(Context context, ComponentName component, UserHandle user,
            Rect bounds, Bundle options) {
        UserManager profiles = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (profiles == null || apps == null) return false;
        return ExactLaunch.tryStart(new ExactLaunch.Host<ComponentName, UserHandle>() {
            public boolean available(UserHandle profile) {
                return profiles.getUserProfiles().contains(profile)
                        && !profiles.isQuietModeEnabled(profile)
                        && profiles.isUserUnlocked(profile);
            }

            public boolean listed(ComponentName target, UserHandle profile) {
                for (LauncherActivityInfo item :
                        apps.getActivityList(target.getPackageName(), profile)) {
                    if (profile.equals(item.getUser()) && target.equals(item.getComponentName())) {
                        return true;
                    }
                }
                return false;
            }

            public void start(ComponentName target, UserHandle profile) {
                apps.startMainActivity(target, profile, bounds, options);
            }
        }, component, user);
    }
}
