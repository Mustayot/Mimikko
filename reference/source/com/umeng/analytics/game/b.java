package com.umeng.analytics.game;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.mimikko.servant.beans.ServantFileAction;
import com.umeng.analytics.AnalyticsConfig;
import com.umeng.analytics.MobclickAgent;
import com.umeng.analytics.game.a;
import com.umeng.analytics.pro.r;
import com.umeng.commonsdk.UMConfigure;
import com.umeng.commonsdk.statistics.common.MLog;
import com.umeng.commonsdk.statistics.internal.PreferenceWrapper;
import com.umeng.socialize.sina.params.ShareRequestParam;
import def.bfi;
import java.io.UnsupportedEncodingException;
import java.util.HashMap;

/* compiled from: InternalGameAgent.java */
/* loaded from: classes2.dex */
class b implements r {
    public static boolean a = true;
    private Context A;
    private com.umeng.analytics.b b = MobclickAgent.getAgent();
    private a c = null;
    private final int d = 100;
    private final int e = 1;
    private final int f = 0;
    private final int g = -1;
    private final int h = 1;
    private final String i = ServantFileAction.HANDLER_LEVEL;
    private final String j = "pay";
    private final String k = "buy";
    private final String l = "use";
    private final String m = "bonus";
    private final String n = bfi.cRl;
    private final String o = "cash";
    private final String p = "coin";
    private final String q = ShareRequestParam.REQ_PARAM_SOURCE;
    private final String r = "amount";
    private final String s = "user_level";
    private final String t = "bonus_source";
    private final String u = ServantFileAction.HANDLER_LEVEL;
    private final String v = "status";
    private final String w = "duration";
    private final String x = "curtype";
    private final String y = "orderid";
    private final String z = "UMGameAgent.init(Context) should be called before any game api";

    public b() {
        a = true;
    }

    void a(Context context) {
        if (context == null) {
            MLog.e("Context is null, can't init GameAgent");
            return;
        }
        this.A = context.getApplicationContext();
        this.b.a((r) this);
        this.c = new a(this.A);
    }

    void a(boolean z) {
        MLog.d(String.format("Trace sleep time : %b", Boolean.valueOf(z)));
        a = z;
    }

    void a(String str) {
        try {
            if (this.A == null) {
                MLog.e("UMGameAgent.init(Context) should be called before any game api");
                return;
            }
            this.c.b = str;
            SharedPreferences sharedPreferences = PreferenceWrapper.getDefault(this.A);
            if (sharedPreferences != null) {
                sharedPreferences.edit().putString("userlevel", str).commit();
            }
        } catch (Throwable unused) {
        }
    }

    void b(String str) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15101", 0, "\\|");
            return;
        }
        this.c.a = str;
        this.c.a(str);
        HashMap<String, Object> hashMap = new HashMap<>();
        hashMap.put(ServantFileAction.HANDLER_LEVEL, str);
        hashMap.put("status", 0);
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        this.b.a(this.A, ServantFileAction.HANDLER_LEVEL, hashMap);
    }

    private void a(String str, int i) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            return;
        }
        a.C0112a b = this.c.b(str);
        if (b != null) {
            long e = b.e();
            if (e <= 0) {
                MLog.d("level duration is 0");
                return;
            }
            HashMap<String, Object> hashMap = new HashMap<>();
            hashMap.put(ServantFileAction.HANDLER_LEVEL, str);
            hashMap.put("status", Integer.valueOf(i));
            hashMap.put("duration", Long.valueOf(e));
            if (this.c.b != null) {
                hashMap.put("user_level", this.c.b);
            }
            this.b.a(this.A, ServantFileAction.HANDLER_LEVEL, hashMap);
            return;
        }
        MLog.w(String.format("finishLevel(or failLevel) called before startLevel", new Object[0]));
    }

    void c(String str) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
        } else if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15102", 0, "\\|");
        } else {
            a(str, 1);
        }
    }

    void d(String str) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
        } else if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15103", 0, "\\|");
        } else {
            a(str, -1);
        }
    }

    void a(double d, double d2, int i) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15104", 0, "\\|");
            return;
        }
        HashMap<String, Object> hashMap = new HashMap<>();
        hashMap.put("cash", Long.valueOf((long) (d * 100.0d)));
        hashMap.put("coin", Long.valueOf((long) (d2 * 100.0d)));
        hashMap.put(ShareRequestParam.REQ_PARAM_SOURCE, Integer.valueOf(i));
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        if (this.c.a != null) {
            hashMap.put(ServantFileAction.HANDLER_LEVEL, this.c.a);
        }
        this.b.a(this.A, "pay", hashMap);
    }

    void a(double d, String str, int i, double d2, int i2) {
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15104", 0, "\\|");
        } else {
            double d3 = i;
            Double.isNaN(d3);
            a(d, d2 * d3, i2);
            a(str, i, d2);
        }
    }

    void a(String str, int i, double d) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15106", 0, "\\|");
            return;
        }
        HashMap<String, Object> hashMap = new HashMap<>();
        hashMap.put(bfi.cRl, str);
        hashMap.put("amount", Integer.valueOf(i));
        double d2 = i;
        Double.isNaN(d2);
        hashMap.put("coin", Long.valueOf((long) (d2 * d * 100.0d)));
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        if (this.c.a != null) {
            hashMap.put(ServantFileAction.HANDLER_LEVEL, this.c.a);
        }
        this.b.a(this.A, "buy", hashMap);
    }

    void b(String str, int i, double d) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15107", 0, "\\|");
            return;
        }
        HashMap<String, Object> hashMap = new HashMap<>();
        hashMap.put(bfi.cRl, str);
        hashMap.put("amount", Integer.valueOf(i));
        double d2 = i;
        Double.isNaN(d2);
        hashMap.put("coin", Long.valueOf((long) (d2 * d * 100.0d)));
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        if (this.c.a != null) {
            hashMap.put(ServantFileAction.HANDLER_LEVEL, this.c.a);
        }
        this.b.a(this.A, "use", hashMap);
    }

    void a(double d, int i) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15108", 0, "\\|");
            return;
        }
        HashMap<String, Object> hashMap = new HashMap<>();
        hashMap.put("coin", Long.valueOf((long) (d * 100.0d)));
        hashMap.put("bonus_source", Integer.valueOf(i));
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        if (this.c.a != null) {
            hashMap.put(ServantFileAction.HANDLER_LEVEL, this.c.a);
        }
        this.b.a(this.A, "bonus", hashMap);
    }

    void a(String str, int i, double d, int i2) {
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15108", 0, "\\|");
        } else {
            double d2 = i;
            Double.isNaN(d2);
            a(d2 * d, i2);
            a(str, i, d);
        }
    }

    @Override // com.umeng.analytics.pro.r
    public void a() {
        MLog.d("App resume from background");
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15109", 0, "\\|");
        } else if (a) {
            this.c.b();
        }
    }

    @Override // com.umeng.analytics.pro.r
    public void b() {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15110", 0, "\\|");
        } else if (a) {
            this.c.a();
        }
    }

    void a(double d, String str, double d2, int i, String str2) {
        if (this.A == null) {
            MLog.e("UMGameAgent.init(Context) should be called before any game api");
            return;
        }
        if (AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_DUM_NORMAL.toValue() || AnalyticsConfig.getVerticalType(this.A) == MobclickAgent.EScenarioType.E_UM_NORMAL.toValue()) {
            MLog.e("UMGameAgent class is UMGameAgent API, can't be use in no-game scenario. ");
            UMConfigure.umDebugLog.aq("A_15105", 0, "\\|");
            return;
        }
        if (d < 0.0d || d2 < 0.0d) {
            return;
        }
        HashMap<String, Object> hashMap = new HashMap<>();
        if (!TextUtils.isEmpty(str) && str.length() > 0 && str.length() <= 3) {
            hashMap.put("curtype", str);
        }
        if (!TextUtils.isEmpty(str2)) {
            try {
                int length = str2.getBytes("UTF-8").length;
                if (length > 0 && length <= 1024) {
                    hashMap.put("orderid", str2);
                }
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
        }
        hashMap.put("cash", Long.valueOf((long) (d * 100.0d)));
        hashMap.put("coin", Long.valueOf((long) (d2 * 100.0d)));
        hashMap.put(ShareRequestParam.REQ_PARAM_SOURCE, Integer.valueOf(i));
        if (this.c.b != null) {
            hashMap.put("user_level", this.c.b);
        }
        if (this.c.a != null) {
            hashMap.put(ServantFileAction.HANDLER_LEVEL, this.c.a);
        }
        this.b.a(this.A, "pay", hashMap);
    }
}
