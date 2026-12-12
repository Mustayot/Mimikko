/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ari
 * 原始类名 : GeoFenceSearchResultParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ari.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Bundle;
import com.amap.api.fence.DistrictItem;
import com.amap.api.fence.GeoFence;
import com.amap.api.fence.PoiItem;
import com.amap.api.location.DPoint;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: GeoFenceSearchResultParser.java */
/* loaded from: classes3.dex */
public final class GeoFenceSearchResultParser {
    private static long a;

    public static int a(String str, List<GeoFence> list, Bundle bundle) {
        int i;
        try {
            JSONObject jSONObject = new JSONObject(str);
            char c = 0;
            int optInt = jSONObject.optInt("status", 0);
            int optInt2 = jSONObject.optInt("infocode", 0);
            if (optInt == 1) {
                try {
                    JSONArray optJSONArray = jSONObject.optJSONArray("pois");
                    if (optJSONArray != null) {
                        int i2 = 0;
                        while (i2 < optJSONArray.length()) {
                            GeoFence geoFence = new GeoFence();
                            PoiItem poiItem = new PoiItem();
                            JSONObject jSONObject2 = optJSONArray.getJSONObject(i2);
                            poiItem.ac(jSONObject2.optString("id"));
                            poiItem.ah(jSONObject2.optString("name"));
                            poiItem.ad(jSONObject2.optString("type"));
                            poiItem.ae(jSONObject2.optString("typecode"));
                            poiItem.setAddress(jSONObject2.optString("address"));
                            String optString = jSONObject2.optString("location");
                            if (optString != null) {
                                String[] split = optString.split(",");
                                poiItem.setLongitude(Double.parseDouble(split[c]));
                                poiItem.setLatitude(Double.parseDouble(split[1]));
                                List<List<DPoint>> arrayList = new ArrayList<>();
                                ArrayList arrayList2 = new ArrayList();
                                i = optInt2;
                                try {
                                    DPoint dPoint = new DPoint(poiItem.getLatitude(), poiItem.getLongitude());
                                    arrayList2.add(dPoint);
                                    arrayList.add(arrayList2);
                                    geoFence.i(arrayList);
                                    geoFence.a(dPoint);
                                } catch (Throwable unused) {
                                    return i;
                                }
                            } else {
                                i = optInt2;
                            }
                            poiItem.af(jSONObject2.optString("tel"));
                            poiItem.ag(jSONObject2.optString("pname"));
                            poiItem.setCity(jSONObject2.optString("cityname"));
                            poiItem.ai(jSONObject2.optString("adname"));
                            geoFence.a(poiItem);
                            StringBuilder sb = new StringBuilder();
                            sb.append(a());
                            geoFence.Y(sb.toString());
                            if (bundle != null) {
                                geoFence.Z(bundle.getString("customerId"));
                                geoFence.aa(bundle.getString("pendingIntentAction"));
                                geoFence.setType(2);
                                geoFence.setRadius(bundle.getFloat("geoRadius"));
                                geoFence.setExpiration(bundle.getLong("expiration"));
                                geoFence.C(bundle.getInt("activatesAction", 1));
                            }
                            if (list != null) {
                                list.add(geoFence);
                            }
                            i2++;
                            optInt2 = i;
                            c = 0;
                        }
                    }
                } catch (Throwable unused2) {
                    return optInt2;
                }
            }
            return optInt2;
        } catch (Throwable unused3) {
            return -1;
        }
    }

    private static synchronized long a() {
        long j;
        synchronized (ari.class) {
            boolean z = false;
            while (!z) {
                try {
                    long b = asf.b();
                    if (b == a) {
                        try {
                            Thread.currentThread();
                            Thread.sleep(1L);
                        } catch (InterruptedException unused) {
                        }
                    } else {
                        a = b;
                        z = true;
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
            j = a;
        }
        return j;
    }

    public static int c(String str, List<GeoFence> list, Bundle bundle) {
        int i;
        String str2;
        JSONArray optJSONArray;
        ArrayList arrayList;
        ArrayList arrayList2;
        int i2;
        float f;
        long j;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        try {
            JSONObject jSONObject = new JSONObject(str);
            int optInt = jSONObject.optInt("status", 0);
            int optInt2 = jSONObject.optInt("infocode", 0);
            float f2 = 0.0f;
            long j2 = 0;
            String str8 = null;
            if (bundle != null) {
                try {
                    str8 = bundle.getString("customerId");
                    String string = bundle.getString("pendingIntentAction");
                    float f3 = bundle.getFloat("geoRadius");
                    long j3 = bundle.getLong("expiration");
                    i = bundle.getInt("activatesAction");
                    str2 = string;
                    f2 = f3;
                    j2 = j3;
                } catch (Throwable unused) {
                    return optInt2;
                }
            } else {
                str2 = null;
                i = 0;
            }
            if (optInt == 1 && (optJSONArray = jSONObject.optJSONArray("districts")) != null) {
                int i3 = 0;
                while (i3 < optJSONArray.length()) {
                    ArrayList arrayList3 = new ArrayList();
                    ArrayList arrayList4 = new ArrayList();
                    GeoFence geoFence = new GeoFence();
                    JSONObject jSONObject2 = optJSONArray.getJSONObject(i3);
                    String optString = jSONObject2.optString("citycode");
                    String optString2 = jSONObject2.optString("adcode");
                    JSONArray jSONArray = optJSONArray;
                    String optString3 = jSONObject2.optString("name");
                    int i4 = optInt2;
                    try {
                        String string2 = jSONObject2.getString("center");
                        int i5 = i3;
                        DPoint dPoint = new DPoint();
                        if (string2 != null) {
                            String[] split = string2.split(",");
                            arrayList = arrayList3;
                            arrayList2 = arrayList4;
                            dPoint.setLatitude(Double.parseDouble(split[1]));
                            dPoint.setLongitude(Double.parseDouble(split[0]));
                            geoFence.a(dPoint);
                        } else {
                            arrayList = arrayList3;
                            arrayList2 = arrayList4;
                        }
                        geoFence.Z(str8);
                        geoFence.aa(str2);
                        geoFence.setType(3);
                        geoFence.setRadius(f2);
                        geoFence.setExpiration(j2);
                        geoFence.C(i);
                        StringBuilder sb = new StringBuilder();
                        sb.append(a());
                        geoFence.Y(sb.toString());
                        String optString4 = jSONObject2.optString("polyline");
                        if (optString4 != null) {
                            String[] split2 = optString4.split("\\|");
                            int length = split2.length;
                            int i6 = 0;
                            float f4 = Float.MIN_VALUE;
                            float f5 = Float.MAX_VALUE;
                            while (i6 < length) {
                                int i7 = i;
                                String str9 = split2[i6];
                                String[] strArr = split2;
                                DistrictItem districtItem = new DistrictItem();
                                float f6 = f2;
                                List<DPoint> arrayList5 = new ArrayList<>();
                                districtItem.V(optString);
                                districtItem.W(optString2);
                                districtItem.X(optString3);
                                String str10 = optString3;
                                String[] split3 = str9.split(";");
                                String str11 = optString;
                                int i8 = 0;
                                while (i8 < split3.length) {
                                    String[] strArr2 = split3;
                                    String[] split4 = split3[i8].split(",");
                                    long j4 = j2;
                                    if (split4.length > 1) {
                                        str5 = str8;
                                        str6 = str2;
                                        str7 = optString2;
                                        arrayList5.add(new DPoint(Double.parseDouble(split4[1]), Double.parseDouble(split4[0])));
                                    } else {
                                        str5 = str8;
                                        str6 = str2;
                                        str7 = optString2;
                                    }
                                    i8++;
                                    split3 = strArr2;
                                    j2 = j4;
                                    str8 = str5;
                                    str2 = str6;
                                    optString2 = str7;
                                }
                                long j5 = j2;
                                String str12 = str8;
                                String str13 = str2;
                                String str14 = optString2;
                                if (arrayList5.size() > 100.0f) {
                                    arrayList5 = asf.a(arrayList5, 100.0f);
                                }
                                ArrayList arrayList6 = arrayList2;
                                arrayList6.add(arrayList5);
                                districtItem.g(arrayList5);
                                ArrayList arrayList7 = arrayList;
                                arrayList7.add(districtItem);
                                f4 = Math.max(f4, asf.b(dPoint, arrayList5));
                                f5 = Math.min(f5, asf.a(dPoint, arrayList5));
                                i6++;
                                arrayList2 = arrayList6;
                                arrayList = arrayList7;
                                i = i7;
                                split2 = strArr;
                                f2 = f6;
                                optString3 = str10;
                                optString = str11;
                                j2 = j5;
                                str8 = str12;
                                str2 = str13;
                                optString2 = str14;
                            }
                            i2 = i;
                            f = f2;
                            j = j2;
                            str3 = str8;
                            str4 = str2;
                            geoFence.k(f4);
                            geoFence.j(f5);
                            geoFence.h(arrayList);
                            geoFence.i(arrayList2);
                            if (list != null) {
                                list.add(geoFence);
                            }
                        } else {
                            i2 = i;
                            f = f2;
                            j = j2;
                            str3 = str8;
                            str4 = str2;
                        }
                        i3 = i5 + 1;
                        optJSONArray = jSONArray;
                        optInt2 = i4;
                        i = i2;
                        f2 = f;
                        j2 = j;
                        str8 = str3;
                        str2 = str4;
                    } catch (Throwable unused2) {
                        return i4;
                    }
                }
            }
            return optInt2;
        } catch (Throwable unused3) {
            return -1;
        }
    }

    public final int b(String str, List<GeoFence> list, Bundle bundle) {
        return a(str, list, bundle);
    }
}
