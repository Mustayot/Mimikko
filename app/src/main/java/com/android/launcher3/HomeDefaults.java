package com.android.launcher3;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import android.provider.MediaStore;

import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/** Resolve first-use targets. Never dispatch the role probes or persist a package inventory. */
final class HomeDefaults {
    private HomeDefaults() {}

    /** Null means this owner could not be observed. An observed empty layout is final. */
    static StarterLayout load(Context context, long owner, InvariantDeviceProfile grid) {
        UserManager users = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        UserHandle current = Process.myUserHandle();
        if (users == null || apps == null || owner < 0) return null;
        Map<String, Boolean> visible = new LinkedHashMap<>();
        try {
            if (!qualifiedOwner(users, current, owner)) return null;
            for (LauncherActivityInfo info : apps.getActivityList(null, current)) {
                ComponentName component = info.getComponentName();
                if (!current.equals(info.getUser())
                        || context.getPackageName().equals(component.getPackageName())) continue;
                try {
                    if (apps.isActivityEnabled(component, current)) {
                        visible.put(component.flattenToString(),
                                (info.getApplicationInfo().flags & ApplicationInfo.FLAG_SYSTEM) != 0);
                    }
                } catch (SecurityException | IllegalArgumentException | IllegalStateException gone) {
                    // An app may disappear between listing and validation. Skip only that entry.
                }
            }
        } catch (SecurityException | IllegalArgumentException | IllegalStateException denied) {
            return null;
        }

        if (!qualifiedOwner(users, current, owner)) return null;

        PackageManager pm = context.getPackageManager();
        Map<String, String> renamed = new HashMap<>();
        for (String key : visible.keySet()) {
            String pkg = key.substring(0, key.indexOf('/'));
            renamed.put(pkg, pkg);
        }
        // Ask only about packages already exposed to this user by LauncherApps.
        String[] packages = renamed.keySet().toArray(new String[0]);
        try {
            String[] old = pm.currentToCanonicalPackageNames(packages);
            for (int i = 0; i < packages.length; i++) {
                if (old[i] != null) renamed.put(old[i], packages[i]);
            }
        } catch (SecurityException | IllegalArgumentException | IllegalStateException unavailable) {
            // Exact matches remain usable.
        }
        StarterLayout layout = StarterLayout.resolve(owner, grid.numHotseatIcons,
                grid.getAllAppsButtonRank(), visible, role -> resolve(pm, role, visible), renamed::get);
        // A profile can lock, enter quiet mode or disappear while its apps are queried.
        // Never let that loss of access masquerade as a successful empty/partial catalog.
        return qualifiedOwner(users, current, owner) ? layout : null;
    }

    private static boolean qualifiedOwner(UserManager users, UserHandle current, long owner) {
        try {
            return current.equals(users.getUserForSerialNumber(owner))
                    && users.isUserUnlocked(current) && !users.isQuietModeEnabled(current);
        } catch (SecurityException | IllegalArgumentException | IllegalStateException denied) {
            return false;
        }
    }

    private static String resolve(PackageManager pm, StarterLayout.Role role,
            Map<String, Boolean> visible) {
        for (Intent query : probes(role)) {
            try {
                Map<String, Boolean> handlers = new LinkedHashMap<>();
                for (ResolveInfo candidate : pm.queryIntentActivities(query, PackageManager.MATCH_DEFAULT_ONLY)) {
                    ActivityInfo activity = candidate.activityInfo;
                    if (activity != null) {
                        handlers.put(key(activity),
                                (activity.applicationInfo.flags & ApplicationInfo.FLAG_SYSTEM) != 0);
                    }
                }
                ResolveInfo result = pm.resolveActivity(query, PackageManager.MATCH_DEFAULT_ONLY);
                String resolved = result == null || result.activityInfo == null
                        ? null : key(result.activityInfo);
                String target = StarterLayout.chooseHandler(resolved, handlers);
                if (target == null) continue;
                String pkg = ComponentName.unflattenFromString(target).getPackageName();
                Intent launch = pm.getLaunchIntentForPackage(pkg);
                ComponentName component = launch == null ? null : launch.getComponent();
                if (component != null && pkg.equals(component.getPackageName())
                        && visible.containsKey(component.flattenToString())) {
                    return component.flattenToString();
                }
            } catch (SecurityException | IllegalArgumentException | IllegalStateException missing) {
                // Try the next documented probe, never a package-name guess.
            }
        }
        return null;
    }

    private static String key(ActivityInfo activity) {
        return new ComponentName(activity.packageName, activity.name).flattenToString();
    }

    private static Intent category(String name) {
        return new Intent(Intent.ACTION_MAIN).addCategory(name);
    }

    private static Intent view(String scheme) {
        return new Intent(Intent.ACTION_VIEW, Uri.parse(scheme));
    }

    private static Intent[] probes(StarterLayout.Role role) {
        switch (role) {
            case DIAL:
                return new Intent[]{new Intent(Intent.ACTION_DIAL), view("tel:123"),
                        new Intent(Intent.ACTION_CALL_BUTTON)};
            case MESSAGES:
                return new Intent[]{category(Intent.CATEGORY_APP_MESSAGING), view("sms:"),
                        view("smsto:"), view("mms:"), view("mmsto:")};
            case BROWSER:
                return new Intent[]{category(Intent.CATEGORY_APP_BROWSER), view("http://www.example.com/")};
            case CAMERA:
                return new Intent[]{new Intent(MediaStore.INTENT_ACTION_STILL_IMAGE_CAMERA),
                        new Intent(Intent.ACTION_CAMERA_BUTTON)};
            case EMAIL:
                return new Intent[]{category(Intent.CATEGORY_APP_EMAIL), view("mailto:")};
            case MUSIC:
                return new Intent[]{category(Intent.CATEGORY_APP_MUSIC)};
            case GALLERY:
                return new Intent[]{category(Intent.CATEGORY_APP_GALLERY),
                        new Intent(Intent.ACTION_VIEW).setType("images/*")};
            default:
                throw new IllegalArgumentException("Unknown dock role");
        }
    }
}
