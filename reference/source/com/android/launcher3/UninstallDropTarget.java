package com.android.launcher3;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.Toast;
import com.android.launcher3.ba;
import com.android.launcher3.m;
import java.net.URISyntaxException;

/* loaded from: classes.dex */
public class UninstallDropTarget extends ButtonDropTarget {
    private static Boolean Jf = null;
    private static final String TAG = "UninstallDropTarget";

    public interface a {
        void au(boolean z);
    }

    public interface b extends a {
        void mw();
    }

    public UninstallDropTarget(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public UninstallDropTarget(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // com.android.launcher3.ButtonDropTarget, android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        iF();
    }

    protected void iF() {
        this.rX = getResources().getColor(ba.f.uninstall_target_hover_tint);
        setDrawable(ba.h.ic_uninstall_shadow);
    }

    @Override // com.android.launcher3.ButtonDropTarget
    protected boolean a(l lVar, aa aaVar) {
        return a(getContext(), aaVar);
    }

    public static boolean a(Context context, aa aaVar) {
        if (Jf == null) {
            Bundle userRestrictions = ((UserManager) context.getSystemService("user")).getUserRestrictions();
            Jf = Boolean.valueOf(userRestrictions.getBoolean("no_control_apps", false) || userRestrictions.getBoolean("no_uninstall_apps", false));
        }
        if (Jf.booleanValue()) {
            return false;
        }
        if (aaVar instanceof e) {
            e eVar = (e) aaVar;
            if (eVar.pu != 0) {
                return (eVar.pu & 2) != 0;
            }
        }
        return b(context, aaVar) != null;
    }

    private static ComponentName b(Context context, aa aaVar) {
        UserHandle userHandle;
        Intent intent;
        com.android.launcher3.compat.f b2;
        if (aaVar == null || aaVar.ze != 0) {
            userHandle = null;
            intent = null;
        } else {
            intent = aaVar.getIntent();
            userHandle = aaVar.yl;
        }
        if (intent == null || (b2 = com.android.launcher3.compat.i.an(context).b(intent, userHandle)) == null || (b2.getApplicationInfo().flags & 1) != 0) {
            return null;
        }
        return b2.getComponentName();
    }

    @Override // com.android.launcher3.ButtonDropTarget, com.android.launcher3.m
    public void e(m.a aVar) {
        if (aVar.wn instanceof b) {
            ((b) aVar.wn).mw();
        }
        super.e(aVar);
    }

    @Override // com.android.launcher3.ButtonDropTarget
    public void f(m.a aVar) {
        a(this.pD, aVar.wl, aVar.wn instanceof a ? (a) aVar.wn : null);
    }

    public static boolean a(Launcher launcher, aa aaVar) {
        return a(launcher, aaVar, null);
    }

    public static boolean a(Launcher launcher, aa aaVar, a aVar) {
        ComponentName b2 = b(launcher, aaVar);
        boolean z = false;
        if (b2 == null) {
            Toast.makeText(launcher, ba.q.uninstall_system_app_text, 0).show();
        } else {
            try {
                launcher.startActivity(Intent.parseUri(launcher.getString(ba.q.delete_package_intent), 0).setData(Uri.fromParts("package", b2.getPackageName(), b2.getClassName())).putExtra("android.intent.extra.USER", aaVar.yl));
                z = true;
            } catch (URISyntaxException unused) {
                Log.e(TAG, "Failed to parse intent to start uninstall activity for item=" + aaVar);
            }
        }
        if (aVar != null) {
            a(launcher, z, b2, aaVar.yl, aVar);
        }
        return z;
    }

    protected static void a(final Launcher launcher, boolean z, final ComponentName componentName, final UserHandle userHandle, final a aVar) {
        if (z) {
            launcher.g(new Runnable() { // from class: com.android.launcher3.UninstallDropTarget.1
                @Override // java.lang.Runnable
                public void run() {
                    aVar.au(com.android.launcher3.compat.i.an(Launcher.this).getApplicationInfo(componentName.getPackageName(), 8192, userHandle) == null);
                }
            });
        } else {
            aVar.au(false);
        }
    }
}
