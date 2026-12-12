package com.tencent.sonic.sdk;

import android.content.Intent;
import com.tencent.sonic.sdk.SonicSessionConnection;

/* loaded from: classes2.dex */
public abstract class SonicSessionConnectionInterceptor {
    public abstract SonicSessionConnection getConnection(SonicSession sonicSession, Intent intent);

    public static SonicSessionConnection getSonicSessionConnection(SonicSession sonicSession, Intent intent) {
        SonicSessionConnectionInterceptor sonicSessionConnectionInterceptor = sonicSession.config.connectionInterceptor;
        if (sonicSessionConnectionInterceptor != null) {
            return sonicSessionConnectionInterceptor.getConnection(sonicSession, intent);
        }
        return new SonicSessionConnection.SessionConnectionDefaultImpl(sonicSession, intent);
    }
}
