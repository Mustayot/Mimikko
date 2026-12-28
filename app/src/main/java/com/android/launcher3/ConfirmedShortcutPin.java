package com.android.launcher3;

import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.LauncherApps.ShortcutQuery;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import android.text.TextUtils;

import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.shortcuts.ShortcutInfoCompat;

import java.util.Collections;
import java.util.List;

/** A native workspace item whose pin is owned by the system confirmation, not the model. */
public final class ConfirmedShortcutPin extends ShortcutInfo {
    private ConfirmedShortcutPin(ShortcutInfoCompat shortcut, Context context) {
        super(shortcut, context);
        iconBitmap = LauncherIcons.createShortcutIcon(shortcut, context);
    }

    static ConfirmedShortcutPin resolve(Context context, Intent intent, UserHandle user) {
        try {
            ShortcutInfoCompat live = query(context, intent, user);
            return live == null ? null : new ConfirmedShortcutPin(live, context);
        } catch (RuntimeException unavailable) {
            // An unavailable launcher service or icon cannot install a confirmed item.
            return null;
        }
    }

    public static ConfirmedShortcutPin resolveAcceptedDrop(Context context,
            android.content.pm.ShortcutInfo expected) {
        if (expected == null) return null;
        try {
            Intent isPinned = new Intent().setPackage(expected.getPackage())
                    .putExtra(ShortcutInfoCompat.EXTRA_SHORTCUT_ID, expected.getId());
            ShortcutInfoCompat live = query(context, isPinned, expected.getUserHandle());
            return live == null || !TextUtils.equals(live.getShortLabel(), expected.getShortLabel())
                    ? null : new ConfirmedShortcutPin(live, context);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    public boolean isStillPinned(Context context) {
        try {
            return query(context, getIntent(), user) != null;
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private static ShortcutInfoCompat query(Context context, Intent intent, UserHandle user) {
        if (!Process.myUserHandle().equals(user)) return null;
        String pkg = intent.getPackage();
        String id = intent.getStringExtra(ShortcutInfoCompat.EXTRA_SHORTCUT_ID);
        if (TextUtils.isEmpty(pkg) || TextUtils.isEmpty(id)) return null;

        UserManager users = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        if (users == null || !users.isUserUnlocked() || apps == null
                || !apps.hasShortcutHostPermission() || !apps.isPackageEnabled(pkg, user)) return null;
        ShortcutQuery query = new ShortcutQuery().setPackage(pkg)
                .setShortcutIds(Collections.singletonList(id)).setQueryFlags(ShortcutQuery.FLAG_MATCH_PINNED);
        List<android.content.pm.ShortcutInfo> matches = apps.getShortcuts(query, user);
        if (matches == null || matches.size() != 1) return null;
        android.content.pm.ShortcutInfo info = matches.get(0);
        return info != null && pkg.equals(info.getPackage()) && id.equals(info.getId())
                && user.equals(info.getUserHandle()) && info.isEnabled() && info.isPinned()
                && !TextUtils.isEmpty(info.getShortLabel()) ? new ShortcutInfoCompat(info) : null;
    }
}
