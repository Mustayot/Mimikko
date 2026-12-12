package com.android.launcher3.shortcuts;

import android.annotation.TargetApi;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.UserHandle;

/* compiled from: ShortcutInfoCompat.java */
@TargetApi(24)
/* loaded from: classes.dex */
public class e {
    private static final String ajk = "com.android.launcher3.DEEP_SHORTCUT";
    public static final String ajo = "shortcut_id";
    private ShortcutInfo ajp;

    public e(ShortcutInfo shortcutInfo) {
        this.ajp = shortcutInfo;
    }

    @TargetApi(24)
    public Intent sq() {
        return new Intent("android.intent.action.MAIN").addCategory(ajk).setComponent(getActivity()).setPackage(getPackage()).setFlags(270532608).putExtra(ajo, getId());
    }

    public ShortcutInfo getShortcutInfo() {
        return this.ajp;
    }

    public String getPackage() {
        return this.ajp.getPackage();
    }

    public String getId() {
        return this.ajp.getId();
    }

    public CharSequence getShortLabel() {
        return this.ajp.getShortLabel();
    }

    public CharSequence getLongLabel() {
        return this.ajp.getLongLabel();
    }

    public long getLastChangedTimestamp() {
        return this.ajp.getLastChangedTimestamp();
    }

    public ComponentName getActivity() {
        return this.ajp.getActivity();
    }

    public UserHandle getUserHandle() {
        return this.ajp.getUserHandle();
    }

    public boolean hasKeyFieldsOnly() {
        return this.ajp.hasKeyFieldsOnly();
    }

    public boolean isPinned() {
        return this.ajp.isPinned();
    }

    public boolean isDeclaredInManifest() {
        return this.ajp.isDeclaredInManifest();
    }

    public boolean isEnabled() {
        return this.ajp.isEnabled();
    }

    public boolean isDynamic() {
        return this.ajp.isDynamic();
    }

    public int getRank() {
        return this.ajp.getRank();
    }

    public CharSequence getDisabledMessage() {
        return this.ajp.getDisabledMessage();
    }

    public String toString() {
        return this.ajp.toString();
    }
}
