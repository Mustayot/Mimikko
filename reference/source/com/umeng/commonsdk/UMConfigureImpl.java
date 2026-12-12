package com.umeng.commonsdk;

import android.content.Context;
import android.text.TextUtils;
import android.util.Base64;
import com.umeng.commonsdk.framework.UMModuleRegister;
import com.umeng.commonsdk.framework.b;
import com.umeng.commonsdk.internal.d;
import com.umeng.commonsdk.internal.utils.c;
import com.umeng.commonsdk.internal.utils.j;
import com.umeng.commonsdk.internal.utils.l;
import com.umeng.commonsdk.proguard.e;
import com.umeng.commonsdk.stateless.UMSLEnvelopeBuild;
import com.umeng.commonsdk.stateless.f;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.atp;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class UMConfigureImpl {
    private static boolean a = false;
    private static boolean b = false;

    public static void init(Context context) {
        if (context == null) {
            return;
        }
        Context applicationContext = context.getApplicationContext();
        b(applicationContext);
        a(applicationContext);
    }

    private static synchronized void a(final Context context) {
        synchronized (UMConfigureImpl.class) {
            if (context != null) {
                try {
                    if (!b) {
                        String a2 = b.a(context);
                        String packageName = context.getPackageName();
                        if (!TextUtils.isEmpty(a2) && !TextUtils.isEmpty(packageName) && a2.equals(packageName)) {
                            new Thread(new Runnable() { // from class: com.umeng.commonsdk.UMConfigureImpl.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    try {
                                        JSONArray b2 = e.b(context);
                                        if (b2 == null || b2.length() <= 0) {
                                            return;
                                        }
                                        f.a(context, context.getFilesDir() + atp.bKk + com.umeng.commonsdk.stateless.a.e + atp.bKk + Base64.encodeToString(com.umeng.commonsdk.internal.a.n.getBytes(), 0), 10);
                                        JSONObject jSONObject = new JSONObject();
                                        jSONObject.put("lbs", b2);
                                        JSONObject jSONObject2 = new JSONObject();
                                        jSONObject2.put(SocializeProtocolConstants.PROTOCOL_KEY_REQUEST_TYPE, jSONObject);
                                        UMSLEnvelopeBuild uMSLEnvelopeBuild = new UMSLEnvelopeBuild();
                                        uMSLEnvelopeBuild.buildSLEnvelope(context, uMSLEnvelopeBuild.buildSLBaseHeader(context), jSONObject2, com.umeng.commonsdk.internal.a.n);
                                    } catch (Exception e) {
                                        com.umeng.commonsdk.proguard.b.a(context, e);
                                    }
                                }
                            }).start();
                        }
                        b = true;
                    }
                } catch (Throwable th) {
                    com.umeng.commonsdk.proguard.b.a(context, th);
                }
            }
        }
    }

    private static synchronized void b(final Context context) {
        synchronized (UMConfigureImpl.class) {
            if (context != null) {
                try {
                    if (!a) {
                        new Thread(new Runnable() { // from class: com.umeng.commonsdk.UMConfigureImpl.2
                            @Override // java.lang.Runnable
                            public void run() {
                                try {
                                    String a2 = b.a(context);
                                    String packageName = context.getPackageName();
                                    if (TextUtils.isEmpty(a2) || TextUtils.isEmpty(packageName) || !a2.equals(packageName)) {
                                        return;
                                    }
                                    try {
                                        com.umeng.commonsdk.proguard.a.a(context);
                                    } catch (Throwable th) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th);
                                    }
                                    try {
                                        e.a(context);
                                    } catch (Throwable th2) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th2);
                                    }
                                    try {
                                        if (!c.a(context).a()) {
                                            c.a(context).b();
                                        }
                                    } catch (Throwable th3) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th3);
                                    }
                                    try {
                                        l.b(context);
                                    } catch (Throwable th4) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th4);
                                    }
                                    try {
                                        com.umeng.commonsdk.internal.utils.a.n(context);
                                    } catch (Throwable th5) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th5);
                                    }
                                    try {
                                        com.umeng.commonsdk.internal.utils.a.d(context);
                                    } catch (Throwable th6) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th6);
                                    }
                                    try {
                                        j.b(context);
                                    } catch (Throwable th7) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th7);
                                    }
                                    try {
                                        d.b(context);
                                    } catch (Throwable th8) {
                                        com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th8);
                                    }
                                    try {
                                        d.c(context);
                                    } catch (Throwable unused) {
                                    }
                                } catch (Throwable th9) {
                                    com.umeng.commonsdk.proguard.b.a(context, th9);
                                }
                            }
                        }).start();
                        try {
                            if (!com.umeng.commonsdk.internal.utils.b.a(context).a()) {
                                com.umeng.commonsdk.internal.utils.b.a(context).b();
                            }
                        } catch (Throwable unused) {
                            com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "get station is null ");
                        }
                        a = true;
                    }
                } catch (Throwable th) {
                    com.umeng.commonsdk.statistics.common.e.c(UMModuleRegister.INNER, "e is " + th.getMessage());
                    com.umeng.commonsdk.proguard.b.a(context, th);
                }
            }
        }
    }
}
