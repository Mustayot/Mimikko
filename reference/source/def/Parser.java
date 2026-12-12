/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arx
 * 原始类名 : Parser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import com.mimikko.servant.service.filesystem.FileManagerService;
import java.nio.ByteBuffer;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: Parser.java */
/* loaded from: classes3.dex */
public final class Parser {
    private StringBuilder a = new StringBuilder();

    private static String b(String str) {
        return "[]".equals(str) ? "" : str;
    }

    /* JADX WARN: Code restructure failed: missing block: B:149:0x02ab, code lost:
    
        if (r15 == null) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:150:0x02ad, code lost:
    
        r15.clear();
     */
    /* JADX WARN: Code restructure failed: missing block: B:152:0x02ee, code lost:
    
        if (r14.a.length() <= 0) goto L118;
     */
    /* JADX WARN: Code restructure failed: missing block: B:153:0x02f0, code lost:
    
        r14.a.delete(0, r14.a.length());
     */
    /* JADX WARN: Code restructure failed: missing block: B:154:0x02fb, code lost:
    
        return r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:159:0x02e5, code lost:
    
        if (r15 == null) goto L115;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:162:0x02ff  */
    /* JADX WARN: Type inference failed for: r15v0, types: [byte[]] */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v5, types: [java.nio.ByteBuffer] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final AMapLocationServer Q(byte[] bArr) {
        Throwable th;
        ByteBuffer byteBuffer;
        Throwable th2;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        try {
            try {
                AMapLocationServer aMapLocationServer = new AMapLocationServer("");
                if (bArr == 0) {
                    aMapLocationServer.setErrorCode(5);
                    this.a.append("byte[] is null");
                    aMapLocationServer.aj(this.a.toString());
                    this.a.delete(0, this.a.length());
                    return aMapLocationServer;
                }
                byteBuffer = ByteBuffer.wrap(bArr);
                try {
                    if (byteBuffer.get() == 0) {
                        aMapLocationServer.a(String.valueOf((int) byteBuffer.getShort()));
                        byteBuffer.clear();
                        if (byteBuffer != null) {
                            byteBuffer.clear();
                        }
                        return aMapLocationServer;
                    }
                    double d = byteBuffer.getInt();
                    Double.isNaN(d);
                    aMapLocationServer.setLongitude(asf.b(d / 1000000.0d));
                    double d2 = byteBuffer.getInt();
                    Double.isNaN(d2);
                    aMapLocationServer.setLatitude(asf.b(d2 / 1000000.0d));
                    aMapLocationServer.setAccuracy(byteBuffer.getShort());
                    aMapLocationServer.b(String.valueOf((int) byteBuffer.get()));
                    aMapLocationServer.c(String.valueOf((int) byteBuffer.get()));
                    if (byteBuffer.get() == 1) {
                        byte[] bArr2 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr2);
                        try {
                            aMapLocationServer.al(new String(bArr2, "UTF-8"));
                        } catch (Throwable unused) {
                        }
                        byte[] bArr3 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr3);
                        try {
                            str = new String(bArr3, "UTF-8");
                            try {
                                aMapLocationServer.ag(str);
                            } catch (Throwable unused2) {
                            }
                        } catch (Throwable unused3) {
                            str = "";
                        }
                        byte[] bArr4 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr4);
                        try {
                            str2 = new String(bArr4, "UTF-8");
                            try {
                                aMapLocationServer.setCity(str2);
                            } catch (Throwable unused4) {
                            }
                        } catch (Throwable unused5) {
                            str2 = "";
                        }
                        byte[] bArr5 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr5);
                        try {
                            str3 = new String(bArr5, "UTF-8");
                            try {
                                aMapLocationServer.an(str3);
                            } catch (Throwable unused6) {
                            }
                        } catch (Throwable unused7) {
                            str3 = "";
                        }
                        byte[] bArr6 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr6);
                        try {
                            str4 = new String(bArr6, "UTF-8");
                            try {
                                aMapLocationServer.aq(str4);
                                aMapLocationServer.am(str4);
                            } catch (Throwable unused8) {
                            }
                        } catch (Throwable unused9) {
                            str4 = "";
                        }
                        byte[] bArr7 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr7);
                        try {
                            aMapLocationServer.ar(new String(bArr7, "UTF-8"));
                        } catch (Throwable unused10) {
                        }
                        byte[] bArr8 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr8);
                        try {
                            str5 = new String(bArr8, "UTF-8");
                            try {
                                aMapLocationServer.ah(str5);
                            } catch (Throwable unused11) {
                            }
                        } catch (Throwable unused12) {
                            str5 = "";
                        }
                        byte[] bArr9 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr9);
                        try {
                            aMapLocationServer.as(new String(bArr9, "UTF-8"));
                        } catch (Throwable unused13) {
                        }
                        byte[] bArr10 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr10);
                        try {
                            str6 = new String(bArr10, "UTF-8");
                            try {
                                aMapLocationServer.ap(str6);
                            } catch (Throwable unused14) {
                            }
                        } catch (Throwable unused15) {
                            str6 = "";
                        }
                        byte[] bArr11 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr11);
                        try {
                            aMapLocationServer.ao(new String(bArr11, "UTF-8"));
                        } catch (Throwable unused16) {
                        }
                        StringBuilder sb = new StringBuilder();
                        if (!TextUtils.isEmpty(str)) {
                            sb.append(str);
                            sb.append(" ");
                        }
                        if (!TextUtils.isEmpty(str2) && (!str.contains("市") || !str.equals(str2))) {
                            sb.append(str2);
                            sb.append(" ");
                        }
                        if (!TextUtils.isEmpty(str3)) {
                            sb.append(str3);
                            sb.append(" ");
                        }
                        if (!TextUtils.isEmpty(str4)) {
                            sb.append(str4);
                            sb.append(" ");
                        }
                        if (!TextUtils.isEmpty(str5)) {
                            if (!TextUtils.isEmpty(str6)) {
                                sb.append("靠近");
                            }
                            sb.append(str5);
                            sb.append(" ");
                        }
                        Bundle bundle = new Bundle();
                        bundle.putString("citycode", aMapLocationServer.fX());
                        bundle.putString("desc", sb.toString());
                        bundle.putString("adcode", aMapLocationServer.fY());
                        aMapLocationServer.setExtras(bundle);
                        aMapLocationServer.e(sb.toString());
                        String fY = aMapLocationServer.fY();
                        aMapLocationServer.setAddress((fY == null || fY.trim().length() <= 0) ? sb.toString() : sb.toString().replace(" ", ""));
                    }
                    byteBuffer.get(new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr]);
                    if (byteBuffer.get() == 1) {
                        byteBuffer.getInt();
                        byteBuffer.getInt();
                        byteBuffer.getShort();
                    }
                    if (byteBuffer.get() == 1) {
                        byte[] bArr12 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr12);
                        try {
                            aMapLocationServer.at(new String(bArr12, "UTF-8"));
                        } catch (Throwable unused17) {
                        }
                        byte[] bArr13 = new byte[byteBuffer.get() & com.liulishuo.filedownloader.model.b.bAr];
                        byteBuffer.get(bArr13);
                        try {
                            aMapLocationServer.au(new String(bArr13, "UTF-8"));
                        } catch (Throwable unused18) {
                        }
                    }
                    if (byteBuffer.get() == 1) {
                        byteBuffer.get();
                        byteBuffer.getInt();
                        byteBuffer.get();
                    }
                    if (byteBuffer.get() == 1) {
                        aMapLocationServer.setTime(byteBuffer.getLong());
                    }
                    byte[] bArr14 = new byte[byteBuffer.getShort()];
                    byteBuffer.get(bArr14);
                    try {
                        AMapLocationServer.d = new String(bArr14, "UTF-8");
                    } catch (Throwable unused19) {
                    }
                } catch (Throwable th3) {
                    th = th3;
                    aMapLocationServer = new AMapLocationServer("");
                    aMapLocationServer.setErrorCode(5);
                    this.a.append("parser data error:" + th.getMessage());
                    aMapLocationServer.aj(this.a.toString());
                }
            } catch (Throwable th4) {
                th2 = th4;
                if (bArr != 0) {
                    bArr.clear();
                }
                throw th2;
            }
        } catch (Throwable th5) {
            th = th5;
            byteBuffer = null;
        }
    }

    public final AMapLocationServer a(String str, Context context, aqw aqwVar) {
        AMapLocationServer aMapLocationServer = new AMapLocationServer("");
        aMapLocationServer.setErrorCode(7);
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("status") || !jSONObject.has(FileManagerService.djj)) {
                this.a.append("json is error " + str);
            }
            String string = jSONObject.getString("status");
            String string2 = jSONObject.getString(FileManagerService.djj);
            if (string.equals("0")) {
                this.a.append("auth fail:" + string2);
            }
        } catch (Throwable th) {
            this.a.append("json exception error:" + th.getMessage());
            asj.b(th, "parser", "paseAuthFailurJson");
        }
        try {
            StringBuilder sb = this.a;
            sb.append("#SHA1AndPackage#");
            sb.append(asr.e(context));
            String str2 = aqwVar.b.get("gsid").get(0);
            if (!TextUtils.isEmpty(str2)) {
                StringBuilder sb2 = this.a;
                sb2.append(" #gsid#");
                sb2.append(str2);
            }
            String str3 = aqwVar.c;
            if (!TextUtils.isEmpty(str3)) {
                this.a.append(" #csid#" + str3);
            }
        } catch (Throwable unused) {
        }
        aMapLocationServer.aj(this.a.toString());
        if (this.a.length() > 0) {
            this.a.delete(0, this.a.length());
        }
        return aMapLocationServer;
    }

    /* JADX WARN: Code restructure failed: missing block: B:54:0x0075, code lost:
    
        if (r3.length() <= 0) goto L17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x0077, code lost:
    
        r1.setCity(r3);
        r4 = r3;
     */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00c7 A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x00e6 A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0102 A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x012c A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x013a A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0148 A[Catch: Throwable -> 0x01a7, TryCatch #0 {Throwable -> 0x01a7, blocks: (B:3:0x0001, B:5:0x004e, B:7:0x0056, B:9:0x005e, B:12:0x0067, B:13:0x007d, B:15:0x00c7, B:16:0x00da, B:18:0x00e6, B:19:0x00f7, B:21:0x0102, B:22:0x010a, B:24:0x0110, B:26:0x0118, B:28:0x011e, B:29:0x0126, B:31:0x012c, B:32:0x0134, B:34:0x013a, B:35:0x0142, B:37:0x0148, B:39:0x014e, B:40:0x0153, B:41:0x015b, B:43:0x0187, B:45:0x0191, B:46:0x019d, B:50:0x01a1, B:53:0x0071, B:55:0x0077), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00d9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final AMapLocationServer ei(String str) {
        String str2;
        String b;
        String b2;
        JSONArray optJSONArray;
        String str3;
        JSONArray optJSONArray2;
        StringBuilder sb;
        try {
            AMapLocationServer aMapLocationServer = new AMapLocationServer("");
            JSONObject optJSONObject = new JSONObject(str).optJSONObject("regeocode");
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("addressComponent");
            aMapLocationServer.al(b(optJSONObject2.optString(com.umeng.commonsdk.proguard.g.N)));
            String b3 = b(optJSONObject2.optString("province"));
            aMapLocationServer.ag(b3);
            String b4 = b(optJSONObject2.optString("citycode"));
            aMapLocationServer.ao(b4);
            String optString = optJSONObject2.optString("city");
            if (!b4.endsWith("010") && !b4.endsWith("021") && !b4.endsWith("022") && !b4.endsWith("023")) {
                str2 = b(optString);
                aMapLocationServer.setCity(str2);
                b = b(optJSONObject2.optString("district"));
                aMapLocationServer.an(b);
                String b5 = b(optJSONObject2.optString("adcode"));
                aMapLocationServer.ap(b5);
                JSONObject optJSONObject3 = optJSONObject2.optJSONObject("streetNumber");
                b2 = b(optJSONObject3.optString("street"));
                aMapLocationServer.aq(b2);
                aMapLocationServer.am(b2);
                aMapLocationServer.ar(b(optJSONObject3.optString("number")));
                optJSONArray = optJSONObject.optJSONArray("pois");
                if (optJSONArray.length() <= 0) {
                    str3 = b(optJSONArray.getJSONObject(0).optString("name"));
                    aMapLocationServer.ah(str3);
                } else {
                    str3 = null;
                }
                optJSONArray2 = optJSONObject.optJSONArray("aois");
                if (optJSONArray2.length() > 0) {
                    aMapLocationServer.as(b(optJSONArray2.getJSONObject(0).optString("name")));
                }
                sb = new StringBuilder();
                if (!TextUtils.isEmpty(b3)) {
                    sb.append(b3);
                    sb.append(" ");
                }
                if (!TextUtils.isEmpty(str2) && (!b3.contains("市") || !b3.equals(str2))) {
                    sb.append(str2);
                    sb.append(" ");
                }
                if (!TextUtils.isEmpty(b)) {
                    sb.append(b);
                    sb.append(" ");
                }
                if (!TextUtils.isEmpty(b2)) {
                    sb.append(b2);
                    sb.append(" ");
                }
                if (!TextUtils.isEmpty(str3)) {
                    if (!TextUtils.isEmpty(b5)) {
                        sb.append("靠近");
                    }
                    sb.append(str3);
                    sb.append(" ");
                }
                Bundle bundle = new Bundle();
                bundle.putString("citycode", aMapLocationServer.fX());
                bundle.putString("desc", sb.toString());
                bundle.putString("adcode", aMapLocationServer.fY());
                aMapLocationServer.setExtras(bundle);
                aMapLocationServer.e(sb.toString());
                aMapLocationServer.setAddress((b5 != null || b5.trim().length() <= 0) ? sb.toString() : sb.toString().replace(" ", ""));
                return aMapLocationServer;
            }
            str2 = optString;
            b = b(optJSONObject2.optString("district"));
            aMapLocationServer.an(b);
            String b52 = b(optJSONObject2.optString("adcode"));
            aMapLocationServer.ap(b52);
            JSONObject optJSONObject32 = optJSONObject2.optJSONObject("streetNumber");
            b2 = b(optJSONObject32.optString("street"));
            aMapLocationServer.aq(b2);
            aMapLocationServer.am(b2);
            aMapLocationServer.ar(b(optJSONObject32.optString("number")));
            optJSONArray = optJSONObject.optJSONArray("pois");
            if (optJSONArray.length() <= 0) {
            }
            optJSONArray2 = optJSONObject.optJSONArray("aois");
            if (optJSONArray2.length() > 0) {
            }
            sb = new StringBuilder();
            if (!TextUtils.isEmpty(b3)) {
            }
            if (!TextUtils.isEmpty(str2)) {
                sb.append(str2);
                sb.append(" ");
            }
            if (!TextUtils.isEmpty(b)) {
            }
            if (!TextUtils.isEmpty(b2)) {
            }
            if (!TextUtils.isEmpty(str3)) {
            }
            Bundle bundle2 = new Bundle();
            bundle2.putString("citycode", aMapLocationServer.fX());
            bundle2.putString("desc", sb.toString());
            bundle2.putString("adcode", aMapLocationServer.fY());
            aMapLocationServer.setExtras(bundle2);
            aMapLocationServer.e(sb.toString());
            aMapLocationServer.setAddress((b52 != null || b52.trim().length() <= 0) ? sb.toString() : sb.toString().replace(" ", ""));
            return aMapLocationServer;
        } catch (Throwable unused) {
            return null;
        }
    }
}
