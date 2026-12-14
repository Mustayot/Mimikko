package org.mimikko.launcher;

import android.content.ActivityNotFoundException;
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
        return dispatch(context, component, user, bounds, options, false);
    }

    /** App Info shares the exact-entry check but opens Settings, never the app or the market. */
    public static boolean showDetails(Context context, ComponentName component, UserHandle user,
            Rect bounds, Bundle options) {
        return dispatch(context, component, user, bounds, options, true);
    }

    private static boolean dispatch(Context context, ComponentName component, UserHandle user,
            Rect bounds, Bundle options, boolean details) {
        UserManager profiles = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (profiles == null || apps == null) return false;
        try {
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
                    if (details) apps.startAppDetailsActivity(target, profile, bounds, options);
                    else apps.startMainActivity(target, profile, bounds, options);
                }
            }, component, user);
        } catch (ActivityNotFoundException unavailable) {
            return false;
        }
    }
}
