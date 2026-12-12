package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Intent;
import android.content.IntentSender;
import android.content.pm.ActivityInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import android.util.Log;
import android.widget.Toast;
import com.android.launcher3.ba;
import com.android.launcher3.bb;

/* compiled from: ShortcutConfigActivityInfo.java */
/* loaded from: classes.dex */
public abstract class q {
    private static final String TAG = "SCActivityInfo";
    private final ComponentName SL;
    private final UserHandle xA;

    public abstract Drawable c(com.android.launcher3.t tVar);

    public int getItemType() {
        return 1;
    }

    public abstract CharSequence getLabel();

    public bb oV() {
        return null;
    }

    public boolean oW() {
        return true;
    }

    protected q(ComponentName componentName, UserHandle userHandle) {
        this.SL = componentName;
        this.xA = userHandle;
    }

    public ComponentName getComponent() {
        return this.SL;
    }

    public UserHandle getUser() {
        return this.xA;
    }

    public boolean c(Activity activity, int i) {
        Intent component = new Intent("android.intent.action.CREATE_SHORTCUT").setComponent(getComponent());
        try {
            activity.startActivityForResult(component, i);
            return true;
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(activity, ba.q.activity_not_found, 0).show();
            return false;
        } catch (SecurityException e) {
            Toast.makeText(activity, ba.q.activity_not_found, 0).show();
            Log.e(TAG, "Launcher does not have the permission to launch " + component + ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity.", e);
            return false;
        }
    }

    /* compiled from: ShortcutConfigActivityInfo.java */
    static class a extends q {
        private final ActivityInfo SN;
        private final PackageManager Sp;

        public a(ActivityInfo activityInfo, PackageManager packageManager) {
            super(new ComponentName(activityInfo.packageName, activityInfo.name), Process.myUserHandle());
            this.SN = activityInfo;
            this.Sp = packageManager;
        }

        @Override // com.android.launcher3.compat.q
        public CharSequence getLabel() {
            return this.SN.loadLabel(this.Sp);
        }

        @Override // com.android.launcher3.compat.q
        public Drawable c(com.android.launcher3.t tVar) {
            return tVar.a(this.SN);
        }
    }

    /* compiled from: ShortcutConfigActivityInfo.java */
    @TargetApi(26)
    public static class b extends q {
        private final LauncherActivityInfo SO;
        private final PackageManager SQ;

        public b(LauncherActivityInfo launcherActivityInfo, PackageManager packageManager) {
            super(launcherActivityInfo.getComponentName(), launcherActivityInfo.getUser());
            this.SO = launcherActivityInfo;
            this.SQ = packageManager;
        }

        @Override // com.android.launcher3.compat.q
        public CharSequence getLabel() {
            return this.SO.getLabel();
        }

        @Override // com.android.launcher3.compat.q
        public Drawable c(com.android.launcher3.t tVar) {
            return tVar.b(new h(this.SO, this.SQ));
        }

        @Override // com.android.launcher3.compat.q
        public boolean c(Activity activity, int i) {
            if (getUser().equals(Process.myUserHandle())) {
                return super.c(activity, i);
            }
            try {
                activity.startIntentSenderForResult(((LauncherApps) activity.getSystemService(LauncherApps.class)).getShortcutConfigActivityIntent(this.SO), i, null, 0, 0, 0);
                return true;
            } catch (IntentSender.SendIntentException unused) {
                Toast.makeText(activity, ba.q.activity_not_found, 0).show();
                return false;
            }
        }
    }
}
