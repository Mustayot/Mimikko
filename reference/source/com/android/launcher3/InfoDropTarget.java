package com.android.launcher3;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.Toast;
import com.android.launcher3.UninstallDropTarget;
import com.android.launcher3.ba;
import com.android.launcher3.m;

/* loaded from: classes.dex */
public class InfoDropTarget extends UninstallDropTarget {
    private static final String TAG = "InfoDropTarget";

    public InfoDropTarget(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public InfoDropTarget(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // com.android.launcher3.UninstallDropTarget
    protected void iF() {
        this.rX = com.android.launcher3.util.ac.aT(getContext());
        setDrawable(ba.h.ic_info_shadow);
    }

    @Override // com.android.launcher3.UninstallDropTarget, com.android.launcher3.ButtonDropTarget
    public void f(m.a aVar) {
        a(aVar.wl, this.pD, aVar.wn instanceof UninstallDropTarget.a ? (UninstallDropTarget.a) aVar.wn : null);
    }

    public static boolean a(aa aaVar, Launcher launcher, UninstallDropTarget.a aVar) {
        return a(aaVar, launcher, aVar, (Rect) null, (Bundle) null);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0067  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean a(aa aaVar, Launcher launcher, UninstallDropTarget.a aVar, Rect rect, Bundle bundle) {
        boolean z = true;
        if (aaVar instanceof az) {
            launcher.startActivity(((az) aaVar).mo());
            return true;
        }
        ComponentName componentName = null;
        if (aaVar instanceof e) {
            componentName = ((e) aaVar).componentName;
        } else if (aaVar instanceof bb) {
            componentName = aaVar.iQ();
        } else if (aaVar instanceof av) {
            componentName = com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.a.alW().a(launcher, ((av) aaVar).componentName);
        } else if (aaVar instanceof af) {
            componentName = com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.a.alW().a(launcher, ((af) aaVar).Cm);
        }
        if (componentName != null) {
            try {
                com.android.launcher3.compat.i.an(launcher).b(componentName, aaVar.yl, rect, bundle);
            } catch (ActivityNotFoundException | SecurityException e) {
                Toast.makeText(launcher, ba.q.activity_not_found, 0).show();
                Log.e(TAG, "Unable to launch settings", e);
            }
            if (aVar != null) {
                a(launcher, z, componentName, aaVar.yl, aVar);
            }
            return z;
        }
        z = false;
        if (aVar != null) {
        }
        return z;
    }

    @Override // com.android.launcher3.UninstallDropTarget, com.android.launcher3.ButtonDropTarget
    protected boolean a(l lVar, aa aaVar) {
        return lVar.ip() && a(getContext(), aaVar);
    }

    public static boolean a(Context context, aa aaVar) {
        if ((Settings.Global.getInt(context.getContentResolver(), "development_settings_enabled", 0) == 1) && aaVar.ze != 1) {
            if (aaVar instanceof e) {
                return true;
            }
            if ((aaVar instanceof bb) && !((bb) aaVar).mr()) {
                return true;
            }
            if (((aaVar instanceof af) && ((af) aaVar).Cn == 0) || (aaVar instanceof av)) {
                return true;
            }
        }
        return false;
    }
}
