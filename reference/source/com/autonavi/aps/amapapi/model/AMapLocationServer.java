package com.autonavi.aps.amapapi.model;

import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import def.asf;
import def.asj;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class AMapLocationServer extends AMapLocation {
    public static String d;
    private JSONObject auj;
    private String e;
    private int f;
    private String g;
    private String h;
    private String j;
    private boolean k;
    private String l;
    private long m;
    private String n;

    public AMapLocationServer(String str) {
        super(str);
        this.e = "";
        this.g = "";
        this.h = "new";
        this.auj = null;
        this.j = "";
        this.k = true;
        this.l = "";
        this.m = 0L;
        this.n = null;
    }

    @Override // com.amap.api.location.AMapLocation
    public String H(int i) {
        JSONObject jSONObject;
        try {
            jSONObject = super.I(i);
            jSONObject.put("nb", this.n);
        } catch (Throwable th) {
            asj.b(th, "AMapLocation", "toStr part2");
            jSONObject = null;
        }
        if (jSONObject == null) {
            return null;
        }
        return jSONObject.toString();
    }

    @Override // com.amap.api.location.AMapLocation
    public final JSONObject I(int i) {
        try {
            JSONObject I = super.I(i);
            switch (i) {
                case 1:
                    I.put("retype", this.g);
                    I.put("cens", this.l);
                    I.put("poiid", this.a);
                    I.put("floor", this.b);
                    I.put("coord", this.f);
                    I.put("mcell", this.j);
                    I.put("desc", this.c);
                    I.put("address", getAddress());
                    if (this.auj != null && asf.f(I, "offpct")) {
                        I.put("offpct", this.auj.getString("offpct"));
                    }
                    break;
                case 2:
                case 3:
                    I.put("type", this.h);
                    I.put("isReversegeo", this.k);
                    return I;
                default:
                    return I;
            }
        } catch (Throwable th) {
            asj.b(th, "AmapLoc", "toStr");
            return null;
        }
    }

    public final String a() {
        return this.e;
    }

    public final void a(long j) {
        this.m = j;
    }

    public final void a(String str) {
        this.e = str;
    }

    public final void a(JSONObject jSONObject) {
        this.auj = jSONObject;
    }

    public final void a(boolean z) {
        this.k = z;
    }

    @Override // com.amap.api.location.AMapLocation
    public void au(String str) {
        if (!TextUtils.isEmpty(str)) {
            str = str.replace("F", "");
            try {
                Integer.parseInt(str);
            } catch (Throwable th) {
                asj.b(th, "AmapLoc", "setFloor");
                str = null;
            }
        }
        this.b = str;
    }

    public final int b() {
        return this.f;
    }

    public final void b(String str) {
        int i;
        if (!TextUtils.isEmpty(str)) {
            if (getProvider().equals("gps")) {
                this.f = 0;
                return;
            } else if (str.equals("0")) {
                this.f = 0;
                return;
            } else if (str.equals("1")) {
                i = 1;
                this.f = i;
            }
        }
        i = -1;
        this.f = i;
    }

    public final void b(JSONObject jSONObject) {
        if (jSONObject != null) {
            try {
                asj.a(this, jSONObject);
                if (asf.f(jSONObject, "type")) {
                    this.h = jSONObject.getString("type");
                }
                if (asf.f(jSONObject, "retype")) {
                    this.g = jSONObject.getString("retype");
                }
                if (asf.f(jSONObject, "cens")) {
                    String string = jSONObject.getString("cens");
                    if (!TextUtils.isEmpty(string)) {
                        String[] split = string.split("\\*");
                        int length = split.length;
                        int i = 0;
                        while (true) {
                            if (i >= length) {
                                break;
                            }
                            String str = split[i];
                            if (!TextUtils.isEmpty(str)) {
                                String[] split2 = str.split(",");
                                setLongitude(Double.parseDouble(split2[0]));
                                setLatitude(Double.parseDouble(split2[1]));
                                setAccuracy(Integer.parseInt(split2[2]));
                                break;
                            }
                            i++;
                        }
                        this.l = string;
                    }
                }
                if (asf.f(jSONObject, "desc")) {
                    this.c = jSONObject.getString("desc");
                }
                if (asf.f(jSONObject, "poiid")) {
                    at(jSONObject.getString("poiid"));
                }
                if (asf.f(jSONObject, "pid")) {
                    at(jSONObject.getString("pid"));
                }
                if (asf.f(jSONObject, "floor")) {
                    au(jSONObject.getString("floor"));
                }
                if (asf.f(jSONObject, "flr")) {
                    au(jSONObject.getString("flr"));
                }
                if (asf.f(jSONObject, "coord")) {
                    b(jSONObject.getString("coord"));
                }
                if (asf.f(jSONObject, "mcell")) {
                    this.j = jSONObject.getString("mcell");
                }
                if (asf.f(jSONObject, "isReversegeo")) {
                    this.k = jSONObject.getBoolean("isReversegeo");
                }
            } catch (Throwable th) {
                asj.b(th, "AmapLoc", "AmapLoc");
            }
        }
    }

    public final String c() {
        return this.g;
    }

    public final void c(String str) {
        this.g = str;
    }

    public final String d() {
        return this.h;
    }

    public final void d(String str) {
        this.h = str;
    }

    public final void e(String str) {
        this.c = str;
    }

    public final String f() {
        return this.j;
    }

    public final void f(String str) {
        this.n = str;
    }

    public final boolean h() {
        return this.k;
    }

    public final long i() {
        return this.m;
    }

    public final JSONObject vB() {
        return this.auj;
    }

    public final AMapLocationServer vC() {
        String str = this.j;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String[] split = str.split(",");
        if (split.length != 3) {
            return null;
        }
        AMapLocationServer aMapLocationServer = new AMapLocationServer("");
        aMapLocationServer.setProvider(getProvider());
        aMapLocationServer.setLongitude(Double.parseDouble(split[0]));
        aMapLocationServer.setLatitude(Double.parseDouble(split[1]));
        aMapLocationServer.setAccuracy(Float.parseFloat(split[2]));
        aMapLocationServer.ao(fX());
        aMapLocationServer.ap(fY());
        aMapLocationServer.al(getCountry());
        aMapLocationServer.ag(fO());
        aMapLocationServer.setCity(getCity());
        aMapLocationServer.setTime(getTime());
        aMapLocationServer.h = this.h;
        aMapLocationServer.b(String.valueOf(this.f));
        if (asf.e(aMapLocationServer)) {
            return aMapLocationServer;
        }
        return null;
    }
}
