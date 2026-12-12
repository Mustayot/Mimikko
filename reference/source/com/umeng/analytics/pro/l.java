package com.umeng.analytics.pro;

import android.content.Context;
import com.umeng.commonsdk.framework.UMEnvelopeBuild;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* compiled from: DefconProcesser.java */
/* loaded from: classes2.dex */
public class l {
    private static final int a = 0;
    private static final int b = 1;
    private static final int c = 2;
    private static final int d = 3;
    private final long e;

    private l() {
        this.e = 60000L;
    }

    /* compiled from: DefconProcesser.java */
    private static class a {
        public static final l a = new l();

        private a() {
        }
    }

    public static l a() {
        return a.a;
    }

    public int a(Context context) {
        return Integer.valueOf(UMEnvelopeBuild.imprintProperty(context, "defcon", String.valueOf(0))).intValue();
    }

    public void a(JSONObject jSONObject, Context context) {
        int a2 = a(context);
        if (a2 == 1) {
            jSONObject.remove(b.Y);
            g.a(context).f();
            return;
        }
        if (a2 != 2) {
            if (a2 == 3) {
                jSONObject.remove(b.Y);
                jSONObject.remove(b.ac);
                jSONObject.remove(b.ah);
                g.a(context).f();
                return;
            }
            return;
        }
        jSONObject.remove(b.Y);
        jSONObject.remove(b.ac);
        jSONObject.remove(b.ah);
        try {
            jSONObject.put(b.ac, c());
        } catch (JSONException e) {
            e.printStackTrace();
        }
        g.a(context).f();
    }

    public void b(JSONObject jSONObject, Context context) {
        int a2 = a(context);
        if (a2 == 1) {
            jSONObject.remove("error");
            jSONObject.remove(b.N);
            jSONObject.remove(b.O);
            g.a(context).a(false, true);
            return;
        }
        if (a2 == 2) {
            jSONObject.remove(b.n);
            try {
                jSONObject.put(b.n, b());
            } catch (Exception unused) {
            }
            jSONObject.remove("error");
            jSONObject.remove(b.N);
            jSONObject.remove(b.O);
            g.a(context).a(false, true);
            return;
        }
        if (a2 == 3) {
            jSONObject.remove(b.n);
            jSONObject.remove("error");
            jSONObject.remove(b.N);
            jSONObject.remove(b.O);
            g.a(context).a(false, true);
        }
    }

    public JSONObject b() {
        JSONObject jSONObject = new JSONObject();
        try {
            long currentTimeMillis = System.currentTimeMillis();
            jSONObject.put("id", o.a().d());
            jSONObject.put(b.p, currentTimeMillis);
            jSONObject.put(b.q, currentTimeMillis + 60000);
            jSONObject.put("duration", 60000L);
        } catch (Throwable unused) {
        }
        return jSONObject;
    }

    private JSONArray c() {
        JSONArray jSONArray = new JSONArray();
        try {
            long currentTimeMillis = System.currentTimeMillis();
            JSONObject jSONObject = new JSONObject();
            JSONObject j = com.umeng.analytics.b.a().j();
            if (j.length() > 0) {
                jSONObject.put(b.ab, j);
            }
            jSONObject.put(b.ad, o.a().d());
            jSONObject.put(b.ae, currentTimeMillis);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put(b.af, o.a().d());
            jSONObject2.put(b.ag, currentTimeMillis + 60000);
            if (j.length() > 0) {
                jSONObject2.put(b.ab, j);
            }
            jSONArray.put(jSONObject).put(jSONObject2);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONArray;
    }
}
