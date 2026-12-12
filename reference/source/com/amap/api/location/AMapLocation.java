package com.amap.api.location;

import android.location.Location;
import com.umeng.commonsdk.proguard.g;
import def.asf;
import def.asj;
import def.bkm;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class AMapLocation extends Location {
    public static final int ERROR_CODE_UNKNOWN = 8;
    public static final int nP = 1;
    public static final int nQ = 4;
    public static final int nR = 7;
    public static final int oA = 1;
    public static final int oB = 2;
    public static final int oC = 3;
    public static final int oD = 4;
    public static final int oE = 5;
    public static final int oF = 6;
    public static final int oG = 7;
    public static final int oH = 8;
    public static final int oI = 1;
    public static final int oJ = 0;
    public static final int oK = -1;
    public static final int om = 0;
    public static final int on = 2;
    public static final int oo = 3;
    public static final int op = 5;
    public static final int oq = 6;
    public static final int ot = 9;
    public static final int ou = 10;
    public static final int ov = 11;
    public static final int ow = 12;
    public static final int ox = 13;
    public static final int oy = 14;
    public static final int oz = 15;
    protected String a;
    protected String b;
    protected String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;
    private String k;
    private String l;
    private String m;
    private String n;
    private boolean o;
    private double oL;
    private double oM;
    private int p;
    private String q;
    private String r;
    private int s;
    private int v;
    private String w;
    private int x;

    public AMapLocation(Location location) {
        super(location);
        this.d = "";
        this.e = "";
        this.f = "";
        this.g = "";
        this.h = "";
        this.i = "";
        this.j = "";
        this.k = "";
        this.l = "";
        this.m = "";
        this.n = "";
        this.o = true;
        this.p = 0;
        this.q = "success";
        this.r = "";
        this.s = 0;
        this.oL = 0.0d;
        this.oM = 0.0d;
        this.v = 0;
        this.w = "";
        this.x = -1;
        this.a = "";
        this.b = "";
        this.c = "";
        this.oL = location.getLatitude();
        this.oM = location.getLongitude();
    }

    public AMapLocation(String str) {
        super(str);
        this.d = "";
        this.e = "";
        this.f = "";
        this.g = "";
        this.h = "";
        this.i = "";
        this.j = "";
        this.k = "";
        this.l = "";
        this.m = "";
        this.n = "";
        this.o = true;
        this.p = 0;
        this.q = "success";
        this.r = "";
        this.s = 0;
        this.oL = 0.0d;
        this.oM = 0.0d;
        this.v = 0;
        this.w = "";
        this.x = -1;
        this.a = "";
        this.b = "";
        this.c = "";
    }

    public void A(boolean z) {
        this.o = z;
    }

    public void E(int i) {
        this.x = i;
    }

    public void F(int i) {
        this.s = i;
    }

    public void G(int i) {
        this.v = i;
    }

    public String H(int i) {
        JSONObject jSONObject;
        try {
            jSONObject = I(i);
        } catch (Throwable th) {
            asj.b(th, "AMapLocation", "toStr part2");
            jSONObject = null;
        }
        if (jSONObject == null) {
            return null;
        }
        return jSONObject.toString();
    }

    protected JSONObject I(int i) {
        try {
            JSONObject jSONObject = new JSONObject();
            switch (i) {
                case 1:
                    jSONObject.put("altitude", getAltitude());
                    jSONObject.put("speed", getSpeed());
                    jSONObject.put("bearing", getBearing());
                    jSONObject.put("citycode", this.g);
                    jSONObject.put("desc", this.c);
                    jSONObject.put("adcode", this.h);
                    jSONObject.put(g.N, this.k);
                    jSONObject.put("province", this.d);
                    jSONObject.put("city", this.e);
                    jSONObject.put("district", this.f);
                    jSONObject.put("road", this.l);
                    jSONObject.put("street", this.m);
                    jSONObject.put("number", this.n);
                    jSONObject.put("poiname", this.j);
                    jSONObject.put("errorCode", this.p);
                    jSONObject.put("errorInfo", this.q);
                    jSONObject.put("locationType", this.s);
                    jSONObject.put("locationDetail", this.r);
                    jSONObject.put("aoiname", this.w);
                    jSONObject.put("address", this.i);
                    jSONObject.put("poiid", this.a);
                    jSONObject.put("floor", this.b);
                case 2:
                    jSONObject.put("time", getTime());
                case 3:
                    jSONObject.put(com.umeng.analytics.pro.b.H, getProvider());
                    jSONObject.put("lon", getLongitude());
                    jSONObject.put("lat", getLatitude());
                    jSONObject.put("accuracy", getAccuracy());
                    jSONObject.put("isOffset", this.o);
                    return jSONObject;
                default:
                    return jSONObject;
            }
        } catch (Throwable th) {
            asj.b(th, "AmapLoc", "toStr");
            return null;
        }
    }

    public void ag(String str) {
        this.d = str;
    }

    public void ah(String str) {
        this.j = str;
    }

    public void aj(String str) {
        this.r = str;
    }

    public void ak(String str) {
        this.q = str;
    }

    public void al(String str) {
        this.k = str;
    }

    public void am(String str) {
        this.l = str;
    }

    public void an(String str) {
        this.f = str;
    }

    public void ao(String str) {
        this.g = str;
    }

    public void ap(String str) {
        this.h = str;
    }

    public void aq(String str) {
        this.m = str;
    }

    public void ar(String str) {
        this.n = str;
    }

    public void as(String str) {
        this.w = str;
    }

    public void at(String str) {
        this.a = str;
    }

    public void au(String str) {
        this.b = str;
    }

    public String fO() {
        return this.d;
    }

    public String fQ() {
        return this.j;
    }

    public int fR() {
        return this.x;
    }

    public int fS() {
        return this.s;
    }

    public String fT() {
        return this.r;
    }

    public String fU() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.q);
        if (this.p != 0) {
            sb.append(" 请到http://lbs.amap.com/api/android-location-sdk/guide/utilities/errorcode/查看错误码说明.");
        }
        this.q = sb.toString();
        return this.q;
    }

    public String fV() {
        return this.l;
    }

    public String fW() {
        return this.f;
    }

    public String fX() {
        return this.g;
    }

    public String fY() {
        return this.h;
    }

    public int fZ() {
        return this.v;
    }

    public String ga() {
        return this.m;
    }

    public String gb() {
        return this.n;
    }

    public boolean gd() {
        return this.o;
    }

    public String ge() {
        return this.w;
    }

    @Override // android.location.Location
    public float getAccuracy() {
        return super.getAccuracy();
    }

    public String getAddress() {
        return this.i;
    }

    @Override // android.location.Location
    public double getAltitude() {
        return super.getAltitude();
    }

    @Override // android.location.Location
    public float getBearing() {
        return super.getBearing();
    }

    public String getCity() {
        return this.e;
    }

    public String getCountry() {
        return this.k;
    }

    public int getErrorCode() {
        return this.p;
    }

    @Override // android.location.Location
    public double getLatitude() {
        return this.oL;
    }

    @Override // android.location.Location
    public double getLongitude() {
        return this.oM;
    }

    @Override // android.location.Location
    public String getProvider() {
        return super.getProvider();
    }

    @Override // android.location.Location
    public float getSpeed() {
        return super.getSpeed();
    }

    public String gf() {
        return this.a;
    }

    public String gg() {
        return this.b;
    }

    public String gh() {
        return H(1);
    }

    public void setAddress(String str) {
        this.i = str;
    }

    public void setCity(String str) {
        this.e = str;
    }

    public void setErrorCode(int i) {
        if (this.p != 0) {
            return;
        }
        this.q = asf.b(i);
        this.p = i;
    }

    @Override // android.location.Location
    public void setLatitude(double d) {
        this.oL = d;
    }

    @Override // android.location.Location
    public void setLongitude(double d) {
        this.oM = d;
    }

    @Override // android.location.Location
    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        try {
            stringBuffer.append("latitude=" + this.oL + bkm.dbu);
            stringBuffer.append("longitude=" + this.oM + bkm.dbu);
            stringBuffer.append("province=" + this.d + bkm.dbu);
            stringBuffer.append("city=" + this.e + bkm.dbu);
            stringBuffer.append("district=" + this.f + bkm.dbu);
            stringBuffer.append("cityCode=" + this.g + bkm.dbu);
            stringBuffer.append("adCode=" + this.h + bkm.dbu);
            stringBuffer.append("address=" + this.i + bkm.dbu);
            stringBuffer.append("country=" + this.k + bkm.dbu);
            stringBuffer.append("road=" + this.l + bkm.dbu);
            stringBuffer.append("poiName=" + this.j + bkm.dbu);
            stringBuffer.append("street=" + this.m + bkm.dbu);
            stringBuffer.append("streetNum=" + this.n + bkm.dbu);
            stringBuffer.append("aoiName=" + this.w + bkm.dbu);
            stringBuffer.append("poiid=" + this.a + bkm.dbu);
            stringBuffer.append("floor=" + this.b + bkm.dbu);
            stringBuffer.append("errorCode=" + this.p + bkm.dbu);
            stringBuffer.append("errorInfo=" + this.q + bkm.dbu);
            stringBuffer.append("locationDetail=" + this.r + bkm.dbu);
            StringBuilder sb = new StringBuilder("locationType=");
            sb.append(this.s);
            stringBuffer.append(sb.toString());
        } catch (Throwable unused) {
        }
        return stringBuffer.toString();
    }
}
