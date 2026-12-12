package com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.app_widget_providers.IPluginCallback;
import com.mimikko.mimikkoui.app_widget_providers.IPluginProvider;
import def.bgl;
import def.ec;
import java.util.Iterator;
import java.util.List;

/* compiled from: PluginMasterProxyManager.java */
/* loaded from: classes2.dex */
public class e {
    private static final String TAG = "PluginMasterProxyManager";
    private List<IPluginProvider> csD;
    private Activity mActivity;

    public e(Activity activity) {
        this.mActivity = activity;
    }

    public View a(int i, ViewGroup viewGroup, String str) {
        IPluginProvider lP = lP(i);
        if (lP == null) {
            bgl.e(TAG, "restorePlugin, can not found IPluginMaster itemType=" + i);
            return null;
        }
        return lP.a(viewGroup, str);
    }

    public void y(int i, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        IPluginProvider lP = lP(i);
        if (lP == null) {
            bgl.e(TAG, "removePluginRecord, can not found IPluginMaster itemType=" + i);
            return;
        }
        lP.eZ(str);
    }

    public boolean c(int i, int i2, Intent intent) {
        IPluginProvider lP = lP(al.d.EE);
        if (lP == null) {
            bgl.e(TAG, "handleMimikkoWeatherWidgetConfig, can not found IPluginMaster ");
            return false;
        }
        return lP.onActivityResult(i, i2, intent);
    }

    public View a(int i, ViewGroup viewGroup, ComponentName componentName, IPluginCallback iPluginCallback) {
        IPluginProvider lP = lP(i);
        if (lP == null) {
            bgl.e(TAG, "addPlugin, can not found IPluginMaster itemType=" + i);
            return null;
        }
        return lP.a(viewGroup, componentName, iPluginCallback);
    }

    private List<IPluginProvider> alX() {
        if (this.csD == null) {
            this.csD = ec.l(IPluginProvider.class);
            Iterator<IPluginProvider> it = this.csD.iterator();
            while (it.hasNext()) {
                it.next().m(this.mActivity);
            }
        }
        return this.csD;
    }

    @Nullable
    private IPluginProvider lP(int i) {
        for (IPluginProvider iPluginProvider : alX()) {
            if (i == iPluginProvider.hY()) {
                return iPluginProvider;
            }
        }
        return null;
    }
}
