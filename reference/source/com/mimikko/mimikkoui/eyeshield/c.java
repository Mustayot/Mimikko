package com.mimikko.mimikkoui.eyeshield;

import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.v4.app.NotificationCompat;
import android.support.v4.content.ContextCompat;
import android.util.SparseIntArray;
import android.view.WindowManager;
import com.mimikko.mimikkoui.eyeshield.d;
import com.mimikko.mimikkoui.eyeshield.setting.EyeShieldSettingActivity;
import com.mimikko.mimikkoui.eyeshield.ui.EyeShieldView;
import com.mimikko.mimikkoui.task.f;
import def.ath;
import def.bgl;
import def.bhk;
import def.bhm;

/* compiled from: EyeShieldManager.java */
/* loaded from: classes.dex */
public class c {
    private static final String TAG = "EyeShieldManager";
    private static final int bVt;
    private WindowManager bVu;
    private EyeShieldView bVv;
    private SparseIntArray bVw = new SparseIntArray(4);
    private Boolean bVx = null;

    /* compiled from: EyeShieldManager.java */
    public static class a {
        static final c bVy = new c();
    }

    static {
        bVt = Build.VERSION.SDK_INT >= 26 ? 2038 : f.cPk;
    }

    public c() {
        this.bVw.put(0, d.f.eyes_shield_temp_color_0);
        this.bVw.put(1, d.f.eyes_shield_temp_color_1);
        this.bVw.put(2, d.f.eyes_shield_temp_color_2);
        this.bVw.put(3, d.f.eyes_shield_temp_color_3);
    }

    public static c abP() {
        return a.bVy;
    }

    public boolean abQ() {
        return this.bVv != null;
    }

    public void dy(Context context) {
        if (this.bVv == null) {
            int fn = bhm.fn(context);
            int gm = bhk.gm(context);
            if (!dG(context)) {
                gm += fn;
            }
            WindowManager dA = dA(context);
            WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
            layoutParams.width = bhk.gl(context);
            layoutParams.height = gm;
            layoutParams.y = dG(context) ? 0 : -fn;
            layoutParams.type = bVt;
            layoutParams.gravity = 8388659;
            layoutParams.format = -3;
            layoutParams.flags = 591640;
            this.bVv = new EyeShieldView(context);
            a(this.bVv, dB(context));
            this.bVv.setColorAlpha(dC(context));
            this.bVv.setMaskAlpha(dD(context));
            this.bVv.setWindowLayoutParams(layoutParams);
            dA.addView(this.bVv, layoutParams);
        }
    }

    public void dz(Context context) {
        if (this.bVv != null) {
            try {
                dA(context).removeView(this.bVv);
            } catch (Exception e) {
                bgl.e(TAG, "removeFloatWindowView", e);
            }
            this.bVv = null;
        }
    }

    public WindowManager dA(Context context) {
        if (this.bVu == null) {
            this.bVu = (WindowManager) context.getApplicationContext().getSystemService("window");
        }
        return this.bVu;
    }

    public int dB(@NonNull Context context) {
        return e.getPrefs(context).getInt(b.bVi, 0);
    }

    public void q(@NonNull Context context, int i) {
        e.getPrefs(context).edit().putInt(b.bVi, i).apply();
        a(this.bVv, i);
    }

    private void a(EyeShieldView eyeShieldView, int i) {
        if (eyeShieldView == null) {
            return;
        }
        eyeShieldView.setColor(ContextCompat.getColor(eyeShieldView.getContext(), this.bVw.get(i, d.f.eyes_shield_temp_color_0)));
    }

    public float dC(@NonNull Context context) {
        return e.getPrefs(context).getFloat(b.bVj, 0.5f);
    }

    public void e(@NonNull Context context, float f) {
        if (this.bVv != null) {
            this.bVv.setColorAlpha(f);
        }
        e.getPrefs(context).edit().putFloat(b.bVj, f).apply();
    }

    public float dD(@NonNull Context context) {
        return e.getPrefs(context).getFloat(b.bVk, 0.0f);
    }

    public void c(@NonNull Context context, float f) {
        if (this.bVv != null) {
            this.bVv.setMaskAlpha(f);
        }
        e.getPrefs(context).edit().putFloat(b.bVk, f).apply();
    }

    private void dE(@NonNull Context context) {
        NotificationCompat.Builder autoCancel = new NotificationCompat.Builder(context, ath.bJf).setOngoing(true).setSmallIcon(d.h.ic_launcher_48dp).setContentTitle(context.getString(d.m.eyes_shield_notify_title)).setContentText(context.getString(d.m.eyes_shield_notify_content)).setContentIntent(PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) EyeShieldSettingActivity.class), 0)).setAutoCancel(false);
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.notify(b.bVs, autoCancel.build());
        }
    }

    private void dF(@NonNull Context context) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.cancel(b.bVs);
        }
    }

    public boolean dG(Context context) {
        if (this.bVx == null) {
            this.bVx = Boolean.valueOf(e.dG(context));
        }
        return this.bVx.booleanValue();
    }
}
