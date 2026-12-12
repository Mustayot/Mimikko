package com.umeng.commonsdk;

import android.content.Context;
import android.text.TextUtils;
import com.umeng.commonsdk.framework.UMEnvelopeBuild;
import com.umeng.commonsdk.framework.UMLogDataProtocol;
import com.umeng.commonsdk.framework.UMModuleRegister;
import com.umeng.commonsdk.framework.UMWorkDispatch;
import com.umeng.commonsdk.framework.b;
import com.umeng.commonsdk.statistics.common.e;

/* compiled from: UMConfigureInternation.java */
/* loaded from: classes2.dex */
public class a {
    private static boolean a = false;

    public static synchronized void a(final Context context) {
        synchronized (a.class) {
            if (context != null) {
                try {
                    if (!a) {
                        new Thread(new Runnable() { // from class: com.umeng.commonsdk.a.1
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    String a2 = b.a(context);
                                    String packageName = context.getPackageName();
                                    if (TextUtils.isEmpty(a2) || TextUtils.isEmpty(packageName) || !a2.equals(packageName) || !UMEnvelopeBuild.isReadyBuild(context, UMLogDataProtocol.UMBusinessType.U_INTERNAL)) {
                                        return;
                                    }
                                    UMWorkDispatch.sendEvent(context, com.umeng.commonsdk.internal.a.m, com.umeng.commonsdk.internal.b.a(context).a(), null);
                                } catch (Throwable unused) {
                                }
                            }
                        }).start();
                        a = true;
                    }
                } catch (Throwable th) {
                    e.c(UMModuleRegister.INNER, "e is " + th.getMessage());
                }
            }
        }
    }
}
