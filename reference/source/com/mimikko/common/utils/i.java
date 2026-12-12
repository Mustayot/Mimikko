package com.mimikko.common.utils;

import android.content.Context;
import android.os.Vibrator;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;

/* compiled from: SystemAlarmUtils.java */
/* loaded from: classes.dex */
public class i {
    private static Vibrator bMj;

    public static synchronized void cw(Context context) {
        synchronized (i.class) {
            bMj = (Vibrator) context.getSystemService("vibrator");
            bMj.vibrate(new long[]{1000, FloatBallView.cfW}, 0);
        }
    }

    public static void XS() {
        if (bMj != null) {
            bMj.cancel();
        }
    }
}
