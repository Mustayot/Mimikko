/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arz
 * 原始类名 : AuthUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.AuthConfigManager;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: AuthUtil.java */
/* loaded from: classes3.dex */
public final class AuthUtil {
    private static String D = null;
    private static String E = null;
    private static String a = "提示信息";
    private static String b = "确认";
    private static String c = "取消";
    private static String d = "";
    private static String e = "";
    private static String f = "";
    private static boolean g = false;
    private static long h = 0;
    private static long i = 0;
    private static long j = 5000;
    private static boolean k = false;
    private static int l = 0;
    private static boolean m = false;
    private static int n = 0;
    private static boolean o = false;
    private static boolean p = true;
    private static int q = 3600000;
    private static int r = 0;
    private static int s = 0;
    private static boolean t = true;
    private static boolean u = true;
    private static boolean v = true;
    private static int w = -1;
    private static long x;
    private static ArrayList<String> y = new ArrayList<>();
    private static boolean z = true;
    private static int A = -1;
    private static long bFg = 0;
    private static ArrayList<String> bFc = new ArrayList<>();
    private static boolean bFh = false;
    private static boolean bDJ = false;
    private static int bFi = 3000;
    private static int I = 3000;
    private static boolean bFj = true;
    private static long bDL = 300000;
    private static int L = -1;
    private static boolean bFk = false;
    private static boolean N = false;
    private static boolean O = false;
    private static boolean bFl = false;
    private static List<asa> bFm = new ArrayList();
    private static boolean R = false;
    private static long bFn = 0;
    private static int T = 0;
    private static int bFo = 0;
    private static List<String> bFp = new ArrayList();
    private static boolean bDR = true;
    private static int bFq = 80;
    private static int bFr = 1800000;
    private static int bFs = 3600000;
    private static boolean bDT = false;

    /* compiled from: SPUtil.java */
    public static class R {
        boolean a = false;
        String b = "0";
        boolean c = false;
        int d = 5;

        a() {
        }

        public static String a(Context context, String str, String str2, String str3) {
            try {
                return context.getSharedPreferences(str, 0).getString(str2, str3);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "getPrefsInt");
                return str3;
            }
        }

        public static void a(Context context, String str, String str2, int i) {
            try {
                SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
                edit.putInt(str2, i);
                a(edit);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "setPrefsInt");
            }
        }

        public static void a(Context context, String str, String str2, long j) {
            try {
                SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
                edit.putLong(str2, j);
                a(edit);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "setPrefsLong");
            }
        }

        @SuppressLint({"NewApi"})
        public static void a(SharedPreferences.Editor editor) {
            if (editor == null) {
                return;
            }
            if (Build.VERSION.SDK_INT >= 9) {
                editor.apply();
                return;
            }
            try {
                new SPUtil(editor).execute(null, null, null);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "commit1");
            }
        }

        public static int b(Context context, String str, String str2, int i) {
            try {
                return context.getSharedPreferences(str, 0).getInt(str2, 0);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "getPrefsInt");
                return 0;
            }
        }

        public static long b(Context context, String str, String str2, long j) {
            try {
                return context.getSharedPreferences(str, 0).getLong(str2, 0L);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "getPrefsLong");
                return 0L;
            }
        }

        public static void c(Context context, String str, String str2, boolean z) {
            try {
                SharedPreferences.Editor edit = context.getSharedPreferences(str, 0).edit();
                edit.putBoolean(str2, z);
                a(edit);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "updatePrefsBoolean");
            }
        }

        public static boolean d(Context context, String str, String str2, boolean z) {
            try {
                return context.getSharedPreferences(str, 0).getBoolean(str2, z);
            } catch (Throwable th) {
                asj.b(th, "SPUtil", "getPrefsBoolean");
                return z;
            }
        }
    }

    public static boolean VY() {
        return bFj;
    }

    public static synchronized List<asa> WA() {
        List<asa> list;
        synchronized (arz.class) {
            list = bFm;
        }
        return list;
    }

    public static int WB() {
        return bFq;
    }

    public static synchronized int WC() {
        int i2;
        synchronized (arz.class) {
            i2 = bFr;
        }
        return i2;
    }

    public static synchronized int WD() {
        int i2;
        synchronized (arz.class) {
            i2 = bFs;
        }
        return i2;
    }

    public static boolean WE() {
        return bDT;
    }

    public static ArrayList<String> Wq() {
        return y;
    }

    public static ArrayList<String> Ww() {
        return bFc;
    }

    public static boolean Wx() {
        return t;
    }

    public static boolean Wy() {
        return bDJ;
    }

    public static boolean Wz() {
        return N;
    }

    public static void a(boolean z2) {
        u = false;
    }

    public static boolean a() {
        return k;
    }

    public static boolean a(long j2) {
        long b2 = asf.b();
        return g && b2 - i <= h && b2 - j2 >= j;
    }

    public static synchronized boolean a(Context context) {
        boolean z2;
        synchronized (arz.class) {
            z2 = false;
            u = true;
            try {
                ass.b a2 = ass.a(context, asj.ej("loc"), asj.b(context), null);
                if (a2 != null) {
                    L = a2.a;
                    z2 = a(context, a2);
                }
            } catch (Throwable th) {
                asj.b(th, "AuthUtil", "getConfig");
            }
        }
        return z2;
    }

    public static boolean a(Context context, long j2) {
        if (!bDJ) {
            return false;
        }
        long a2 = asf.a();
        if (a2 - j2 < bFi) {
            return false;
        }
        if (I == -1) {
            return true;
        }
        if (asf.t(a2, a.b(context, "pref", "ngpsTime", 0L))) {
            int b2 = a.b(context, "pref", "ngpsCount", 0);
            if (b2 >= I) {
                return false;
            }
            a.a(context, "pref", "ngpsCount", b2 + 1);
            return true;
        }
        try {
            SharedPreferences.Editor edit = context.getSharedPreferences("pref", 0).edit();
            edit.putLong("ngpsTime", a2);
            edit.putInt("ngpsCount", 0);
            a.a(edit);
        } catch (Throwable th) {
            asj.b(th, "AuthUtil", "resetPrefsNGPS");
        }
        a.a(context, "pref", "ngpsCount", 1);
        return true;
    }

    private static boolean a(Context context, ass.b.C0137b c0137b, String str, String str2) {
        boolean z2;
        if (c0137b == null) {
            return false;
        }
        try {
            z2 = c0137b.a;
            try {
                String str3 = c0137b.b;
                String str4 = c0137b.c;
                String str5 = c0137b.d;
                if (!z2 || TextUtils.isEmpty(str4) || TextUtils.isEmpty(str3) || TextUtils.isEmpty(str5)) {
                    return z2;
                }
                aqb.a(context, new Utils(str3, str4), asj.P(str, str2));
                return z2;
            } catch (Throwable th) {
                th = th;
                asj.b(th, "AuthUtil", "downLoadPluginDex");
                return z2;
            }
        } catch (Throwable th2) {
            th = th2;
            z2 = false;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(48:(3:2|3|(1:5))|7|(3:267|268|(1:270))|9|(3:10|11|(2:13|(4:15|(3:19|(2:22|20)|23)|24|(2:28|(1:30)))))|(3:32|33|(2:35|(4:37|(3:41|(2:44|42)|45)|46|(2:50|(1:52)))))|54|55|(4:57|(1:59)|60|(1:66))|(2:72|73)|(2:75|(36:82|83|84|(2:86|(1:90))|92|93|(1:95)|97|98|99|(6:103|(3:105|106|107)|111|(5:113|114|115|116|(1:118))|122|(4:124|(1:126)|127|128))|133|134|(2:136|(3:138|(1:140)(1:143)|141))|144|145|(2:147|(1:149))|151|152|(1:154)|156|157|(2:159|(1:163))|165|166|(2:168|(1:170))|172|173|(2:175|(5:181|(5:184|185|(2:187|188)(4:190|(4:192|(6:195|196|197|199|200|193)|202|203)|204|205)|189|182)|208|209|(2:211|(4:214|(2:216|217)(1:219)|218|212))))|221|222|(2:224|(1:226))|228|229|(1:231)|233))|258|83|84|(0)|92|93|(0)|97|98|99|(7:101|103|(0)|111|(0)|122|(0))|133|134|(0)|144|145|(0)|151|152|(0)|156|157|(0)|165|166|(0)|172|173|(0)|221|222|(0)|228|229|(0)|233|(3:(1:237)|(1:132)|(0))) */
    /* JADX WARN: Can't wrap try/catch for region: R(50:(3:2|3|(1:5))|7|(3:267|268|(1:270))|9|10|11|(2:13|(4:15|(3:19|(2:22|20)|23)|24|(2:28|(1:30))))|(3:32|33|(2:35|(4:37|(3:41|(2:44|42)|45)|46|(2:50|(1:52)))))|54|55|(4:57|(1:59)|60|(1:66))|(2:72|73)|(2:75|(36:82|83|84|(2:86|(1:90))|92|93|(1:95)|97|98|99|(6:103|(3:105|106|107)|111|(5:113|114|115|116|(1:118))|122|(4:124|(1:126)|127|128))|133|134|(2:136|(3:138|(1:140)(1:143)|141))|144|145|(2:147|(1:149))|151|152|(1:154)|156|157|(2:159|(1:163))|165|166|(2:168|(1:170))|172|173|(2:175|(5:181|(5:184|185|(2:187|188)(4:190|(4:192|(6:195|196|197|199|200|193)|202|203)|204|205)|189|182)|208|209|(2:211|(4:214|(2:216|217)(1:219)|218|212))))|221|222|(2:224|(1:226))|228|229|(1:231)|233))|258|83|84|(0)|92|93|(0)|97|98|99|(7:101|103|(0)|111|(0)|122|(0))|133|134|(0)|144|145|(0)|151|152|(0)|156|157|(0)|165|166|(0)|172|173|(0)|221|222|(0)|228|229|(0)|233|(3:(1:237)|(1:132)|(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:235:0x04e4, code lost:
    
        r13 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:236:0x04e5, code lost:
    
        def.asj.b(r13, "AuthUtil", "loadConfigData_hotUpdate");
     */
    /* JADX WARN: Code restructure failed: missing block: B:238:0x04ad, code lost:
    
        r13 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:239:0x04ae, code lost:
    
        def.asj.b(r13, "AuthUtil", "loadConfigData_gpsGeoAble");
     */
    /* JADX WARN: Code restructure failed: missing block: B:240:0x0488, code lost:
    
        r13 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:241:0x0489, code lost:
    
        def.asj.b(r13, "AuthUtil", "loadConfigData_otherServiceList");
     */
    /* JADX WARN: Code restructure failed: missing block: B:242:0x038f, code lost:
    
        r13 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:243:0x0390, code lost:
    
        def.asj.b(r13, "AuthUtil", "loadConfigData_CallBackDex");
     */
    /* JADX WARN: Code restructure failed: missing block: B:244:0x036f, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:245:0x0370, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_dnsDex");
     */
    /* JADX WARN: Code restructure failed: missing block: B:246:0x0341, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:247:0x0342, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_CollectorDex");
     */
    /* JADX WARN: Code restructure failed: missing block: B:248:0x032a, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:249:0x032b, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_cacheAble");
     */
    /* JADX WARN: Code restructure failed: missing block: B:250:0x0302, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:251:0x0303, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_ngps");
     */
    /* JADX WARN: Code restructure failed: missing block: B:252:0x02cd, code lost:
    
        r4 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:253:0x02ce, code lost:
    
        def.asj.b(r4, "AuthUtil", "loadConfigData_locate");
     */
    /* JADX WARN: Code restructure failed: missing block: B:254:0x0240, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:255:0x0241, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_uploadException");
     */
    /* JADX WARN: Code restructure failed: missing block: B:256:0x0226, code lost:
    
        r3 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:257:0x0227, code lost:
    
        def.asj.b(r3, "AuthUtil", "loadConfigData_groupOffset");
     */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0261 A[Catch: Throwable -> 0x02cd, TRY_LEAVE, TryCatch #13 {Throwable -> 0x02cd, blocks: (B:99:0x0249, B:101:0x024d, B:103:0x0259, B:105:0x0261, B:110:0x026f, B:111:0x0276, B:113:0x027e, B:116:0x0297, B:118:0x029b, B:121:0x0290, B:122:0x029d, B:124:0x02a5, B:126:0x02ab, B:131:0x02c5, B:128:0x02b8, B:115:0x0286, B:107:0x0265), top: B:98:0x0249, outer: #14, inners: #7, #17, #18 }] */
    /* JADX WARN: Removed duplicated region for block: B:113:0x027e A[Catch: Throwable -> 0x02cd, TRY_LEAVE, TryCatch #13 {Throwable -> 0x02cd, blocks: (B:99:0x0249, B:101:0x024d, B:103:0x0259, B:105:0x0261, B:110:0x026f, B:111:0x0276, B:113:0x027e, B:116:0x0297, B:118:0x029b, B:121:0x0290, B:122:0x029d, B:124:0x02a5, B:126:0x02ab, B:131:0x02c5, B:128:0x02b8, B:115:0x0286, B:107:0x0265), top: B:98:0x0249, outer: #14, inners: #7, #17, #18 }] */
    /* JADX WARN: Removed duplicated region for block: B:124:0x02a5 A[Catch: Throwable -> 0x02cd, TryCatch #13 {Throwable -> 0x02cd, blocks: (B:99:0x0249, B:101:0x024d, B:103:0x0259, B:105:0x0261, B:110:0x026f, B:111:0x0276, B:113:0x027e, B:116:0x0297, B:118:0x029b, B:121:0x0290, B:122:0x029d, B:124:0x02a5, B:126:0x02ab, B:131:0x02c5, B:128:0x02b8, B:115:0x0286, B:107:0x0265), top: B:98:0x0249, outer: #14, inners: #7, #17, #18 }] */
    /* JADX WARN: Removed duplicated region for block: B:136:0x02d9 A[Catch: Throwable -> 0x0302, TryCatch #4 {Throwable -> 0x0302, blocks: (B:134:0x02d5, B:136:0x02d9, B:138:0x02e7, B:140:0x02ef, B:141:0x02f8, B:143:0x02f4), top: B:133:0x02d5, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:147:0x030e A[Catch: Throwable -> 0x032a, TryCatch #11 {Throwable -> 0x032a, blocks: (B:145:0x030a, B:147:0x030e, B:149:0x031c), top: B:144:0x030a, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0336 A[Catch: Throwable -> 0x0341, TRY_LEAVE, TryCatch #2 {Throwable -> 0x0341, blocks: (B:152:0x0332, B:154:0x0336), top: B:151:0x0332, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:159:0x034d A[Catch: Throwable -> 0x036f, TryCatch #16 {Throwable -> 0x036f, blocks: (B:157:0x0349, B:159:0x034d, B:161:0x0359, B:163:0x0367), top: B:156:0x0349, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:168:0x037b A[Catch: Throwable -> 0x038f, TryCatch #15 {Throwable -> 0x038f, blocks: (B:166:0x0377, B:168:0x037b, B:170:0x0389), top: B:165:0x0377, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:175:0x039b A[Catch: Throwable -> 0x0488, TryCatch #10 {Throwable -> 0x0488, blocks: (B:173:0x0397, B:175:0x039b, B:177:0x03c7, B:179:0x03cb, B:181:0x03d1, B:182:0x03d8, B:209:0x0461, B:212:0x046a, B:214:0x0470, B:216:0x0480), top: B:172:0x0397, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:224:0x0494 A[Catch: Throwable -> 0x04ad, TryCatch #12 {Throwable -> 0x04ad, blocks: (B:222:0x0490, B:224:0x0494, B:226:0x04a2), top: B:221:0x0490, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:231:0x04b9 A[Catch: Throwable -> 0x04e4, TRY_LEAVE, TryCatch #6 {Throwable -> 0x04e4, blocks: (B:229:0x04b5, B:231:0x04b9), top: B:228:0x04b5, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x01ff A[Catch: Throwable -> 0x0226, TryCatch #8 {Throwable -> 0x0226, blocks: (B:84:0x01fb, B:86:0x01ff, B:88:0x020f, B:90:0x0217), top: B:83:0x01fb, outer: #14 }] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0232 A[Catch: Throwable -> 0x0240, TRY_LEAVE, TryCatch #3 {Throwable -> 0x0240, blocks: (B:93:0x022e, B:95:0x0232), top: B:92:0x022e, outer: #14 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static boolean a(Context context, ass.b bVar) {
        JSONObject jSONObject;
        JSONObject jSONObject2;
        JSONObject jSONObject3;
        JSONObject jSONObject4;
        ass.b.C0137b c0137b;
        ass.b.C0137b c0137b2;
        JSONObject jSONObject5;
        JSONObject jSONObject6;
        JSONObject jSONObject7;
        a e2;
        a e3;
        a e4;
        ass.b.a aVar;
        ass.b.c cVar;
        ast ej;
        ass.b.d dVar;
        try {
            try {
                JSONObject jSONObject8 = bVar.auj;
                if (jSONObject8 != null) {
                    boolean a2 = ass.a(jSONObject8.optString("opflag"), true);
                    p = a2;
                    are.a = a2;
                }
            } catch (Throwable th) {
                asj.b(th, "AuthUtil", "loadConfigData_offlineLoc");
            }
            if (p) {
                try {
                    ass.b.C0137b c0137b3 = bVar.bGH;
                    if (c0137b3 != null) {
                        N = a(context, c0137b3, "OfflineLocation", com.daasuu.ei.a.VERSION_NAME);
                        a.c(context, "pref", "oAble", N);
                    }
                } catch (Throwable th2) {
                    asj.b(th2, "AuthUtil", "loadConfigData_OfflineDex");
                }
            }
            try {
                JSONObject jSONObject9 = bVar.c;
                if (jSONObject9 != null) {
                    boolean a3 = ass.a(jSONObject9.optString("callamapflag"), true);
                    v = a3;
                    if (a3) {
                        w = jSONObject9.optInt("count", w);
                        x = jSONObject9.optLong("sysTime", x);
                        JSONArray optJSONArray = jSONObject9.optJSONArray("sn");
                        if (optJSONArray != null && optJSONArray.length() > 0) {
                            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                                y.add(optJSONArray.getString(i2));
                            }
                        }
                        if (w != -1 && x != 0) {
                            if (!asf.s(x, a.b(context, "pref", "nowtime", 0L))) {
                                bU(context);
                            }
                        }
                    }
                }
            } catch (Throwable th3) {
                asj.b(th3, "AuthUtil", "loadConfigData_callAMapSer");
            }
            try {
                JSONObject jSONObject10 = bVar.f;
                if (jSONObject10 != null) {
                    boolean a4 = ass.a(jSONObject10.optString("amappushflag"), false);
                    z = a4;
                    if (a4) {
                        A = jSONObject10.optInt("count", A);
                        bFg = jSONObject10.optLong("sysTime", bFg);
                        JSONArray optJSONArray2 = jSONObject10.optJSONArray("sn");
                        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                            for (int i3 = 0; i3 < optJSONArray2.length(); i3++) {
                                bFc.add(optJSONArray2.getString(i3));
                            }
                        }
                        if (A != -1 && bFg != 0) {
                            if (!asf.s(bFg, a.b(context, "pref", "pushSerTime", 0L))) {
                                i(context);
                            }
                        }
                    }
                }
            } catch (Throwable th4) {
                asj.b(th4, "AuthUtil", "loadConfigData_callAMapPush");
            }
            try {
                JSONObject jSONObject11 = bVar.bGC;
                if (jSONObject11 != null) {
                    bFh = ass.a(jSONObject11.optString(atc.b), false);
                    r = jSONObject11.optInt("mco", 0);
                    s = jSONObject11.optInt("co", 0);
                    int optInt = jSONObject11.optInt("it", 3600) * 1000;
                    q = optInt;
                    if (optInt < 3600000) {
                        q = 3600000;
                    }
                    a = jSONObject11.optString(com.umeng.commonsdk.proguard.g.al, "提示信息");
                    b = jSONObject11.optString("o", "确认");
                    c = jSONObject11.optString("c", "取消");
                    d = jSONObject11.optString(com.umeng.commonsdk.proguard.g.aq, "");
                    e = jSONObject11.optString("u", "");
                    f = jSONObject11.optString("t", "");
                    if (((TextUtils.isEmpty(d) || "null".equals(d)) && (TextUtils.isEmpty(e) || "null".equals(e))) || s > r) {
                        bFh = false;
                    }
                }
            } catch (Throwable th5) {
                asj.b(th5, "AuthUtil", "loadConfigData_openAMap");
            }
            try {
                ej = asj.ej("loc");
                dVar = bVar.bGE;
            } catch (Throwable th6) {
                asj.b(th6, "AuthUtil", "loadConfigData_sdkUpdate");
            }
            if (dVar != null) {
                String str = dVar.b;
                String str2 = dVar.a;
                String str3 = dVar.c;
                if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3)) {
                    aqb.a(context, new Utils(str2, str), ej);
                    cVar = bVar.bGF;
                    if (cVar != null) {
                        D = cVar.a;
                        E = cVar.b;
                        if (!TextUtils.isEmpty(D) && !TextUtils.isEmpty(E)) {
                            new SDKCoordinatorDownload(context, "loc", D, E).a();
                        }
                    }
                    aVar = bVar.bGD;
                    if (aVar != null) {
                        t = aVar.a;
                        a.c(context, "pref", com.umeng.analytics.pro.b.ao, t);
                    }
                    jSONObject7 = bVar.h;
                    if (jSONObject7 != null && ass.a(jSONObject7.optString("able"), false)) {
                        e2 = e(jSONObject7, "fs");
                        if (e2 != null) {
                            k = e2.c;
                            try {
                                l = Integer.parseInt(e2.b);
                            } catch (Throwable th7) {
                                asj.b(th7, "AuthUtil", "loadconfig part2");
                            }
                        }
                        e3 = e(jSONObject7, "us");
                        if (e3 != null) {
                            m = e3.c;
                            o = e3.a;
                            try {
                                n = Integer.parseInt(e3.b);
                            } catch (Throwable th8) {
                                asj.b(th8, "AuthUtil", "loadconfig part1");
                            }
                            if (n < 2) {
                                m = false;
                            }
                        }
                        e4 = e(jSONObject7, "rs");
                        if (e4 != null) {
                            boolean z2 = e4.c;
                            g = z2;
                            if (z2) {
                                i = asf.b();
                                j = e4.d * 1000;
                            }
                            try {
                                h = Integer.parseInt(e4.b) * 1000;
                            } catch (Throwable th9) {
                                asj.b(th9, "AuthUtil", "loadconfig part");
                            }
                        }
                    }
                    jSONObject6 = bVar.j;
                    if (jSONObject6 != null) {
                        boolean a5 = ass.a(jSONObject6.optString("able"), false);
                        bDJ = a5;
                        if (a5) {
                            int optInt2 = jSONObject6.optInt("c", 0);
                            if (optInt2 == 0) {
                                bFi = 3000;
                            } else {
                                bFi = optInt2 * 1000;
                            }
                            I = jSONObject6.getInt("t") / 2;
                        }
                    }
                    jSONObject5 = bVar.k;
                    if (jSONObject5 != null) {
                        boolean a6 = ass.a(jSONObject5.optString("able"), true);
                        bFj = a6;
                        if (a6) {
                            bDL = jSONObject5.optInt("c", 300) * 1000;
                        }
                    }
                    c0137b2 = bVar.bGG;
                    if (c0137b2 != null) {
                        bFk = a(context, c0137b2, "Collection", com.daasuu.ei.a.VERSION_NAME);
                    }
                    c0137b = bVar.bGI;
                    if (c0137b != null) {
                        boolean a7 = a(context, c0137b, "HttpDNS", com.daasuu.ei.a.VERSION_NAME);
                        O = a7;
                        if (!a7 && asc.b(context, asj.P("HttpDNS", com.daasuu.ei.a.VERSION_NAME))) {
                            asd.a(context, "HttpDNS", "config|get dnsDex able is false");
                        }
                    }
                    jSONObject4 = bVar.l;
                    if (jSONObject4 != null) {
                        boolean a8 = ass.a(jSONObject4.optString("able"), true);
                        bFl = a8;
                        if (a8) {
                            aqb.a(context, "loc");
                        }
                    }
                    jSONObject3 = bVar.bGB;
                    if (jSONObject3 != null) {
                        R = ass.a(jSONObject3.optString("able"), false);
                        bFn = jSONObject3.optLong("sysTime", asf.a());
                        T = jSONObject3.optInt("n", 1);
                        bFo = jSONObject3.optInt("nh", 1);
                        if (R && (T == -1 || T >= bFo)) {
                            JSONArray optJSONArray3 = jSONObject3.optJSONArray("l");
                            for (int i4 = 0; i4 < optJSONArray3.length(); i4++) {
                                try {
                                    JSONObject optJSONObject = optJSONArray3.optJSONObject(i4);
                                    asa asaVar = new OtherServiceEntity();
                                    boolean a9 = ass.a(optJSONObject.optString("able", SonicSession.OFFLINE_MODE_FALSE), false);
                                    asaVar.a = a9;
                                    if (a9) {
                                        asaVar.b = optJSONObject.optString("pn", "");
                                        asaVar.c = optJSONObject.optString("cn", "");
                                        asaVar.e = optJSONObject.optString(com.umeng.commonsdk.proguard.g.al, "");
                                        JSONArray optJSONArray4 = optJSONObject.optJSONArray("b");
                                        if (optJSONArray4 != null) {
                                            ArrayList arrayList = new ArrayList();
                                            for (int i5 = 0; i5 < optJSONArray4.length(); i5++) {
                                                JSONObject optJSONObject2 = optJSONArray4.optJSONObject(i5);
                                                HashMap hashMap = new HashMap();
                                                try {
                                                    hashMap.put(optJSONObject2.optString("k"), optJSONObject2.optString("v"));
                                                    arrayList.add(hashMap);
                                                } catch (Throwable unused) {
                                                }
                                            }
                                            asaVar.d = arrayList;
                                        }
                                        asaVar.f = ass.a(optJSONObject.optString(com.umeng.commonsdk.proguard.g.ac, SonicSession.OFFLINE_MODE_FALSE), false);
                                        bFm.add(asaVar);
                                    }
                                } catch (Throwable unused2) {
                                }
                            }
                            JSONArray optJSONArray5 = jSONObject3.optJSONArray("sl");
                            if (optJSONArray5 != null) {
                                for (int i6 = 0; i6 < optJSONArray5.length(); i6++) {
                                    String optString = optJSONArray5.optJSONObject(i6).optString("pan");
                                    if (!TextUtils.isEmpty(optString)) {
                                        bFp.add(optString);
                                    }
                                }
                            }
                        }
                    }
                    jSONObject2 = bVar.bGA;
                    if (jSONObject2 != null) {
                        boolean a10 = ass.a(jSONObject2.optString("able"), true);
                        bDR = a10;
                        if (a10) {
                            bFq = jSONObject2.optInt("c", bFq);
                        }
                    }
                    jSONObject = bVar.bGz;
                    if (jSONObject != null) {
                        bFr = jSONObject.optInt("ht", 30) * 60 * 1000;
                        bFs = jSONObject.optInt("at", 60) * 60 * 1000;
                        bDT = ass.a(jSONObject.optString("ila"), bDT);
                    }
                    return true;
                }
            }
            aqb.a(context, (aqb) null, ej);
            cVar = bVar.bGF;
            if (cVar != null) {
            }
            aVar = bVar.bGD;
            if (aVar != null) {
            }
            jSONObject7 = bVar.h;
            if (jSONObject7 != null) {
                e2 = e(jSONObject7, "fs");
                if (e2 != null) {
                }
                e3 = e(jSONObject7, "us");
                if (e3 != null) {
                }
                e4 = e(jSONObject7, "rs");
                if (e4 != null) {
                }
            }
            jSONObject6 = bVar.j;
            if (jSONObject6 != null) {
            }
            jSONObject5 = bVar.k;
            if (jSONObject5 != null) {
            }
            c0137b2 = bVar.bGG;
            if (c0137b2 != null) {
            }
            c0137b = bVar.bGI;
            if (c0137b != null) {
            }
            jSONObject4 = bVar.l;
            if (jSONObject4 != null) {
            }
            jSONObject3 = bVar.bGB;
            if (jSONObject3 != null) {
            }
            jSONObject2 = bVar.bGA;
            if (jSONObject2 != null) {
            }
            jSONObject = bVar.bGz;
            if (jSONObject != null) {
            }
            return true;
        } catch (Throwable unused3) {
            return false;
        }
    }

    public static int b() {
        return l;
    }

    public static boolean b(long j2) {
        if (bFj) {
            return bDL < 0 || asf.a() - j2 < bDL;
        }
        return false;
    }

    public static boolean b(Context context) {
        if (!v) {
            return false;
        }
        if (w == -1 || x == 0) {
            return true;
        }
        if (!asf.s(x, a.b(context, "pref", "nowtime", 0L))) {
            bU(context);
            a.a(context, "pref", "count", 1);
            return true;
        }
        int b2 = a.b(context, "pref", "count", 0);
        if (b2 >= w) {
            return false;
        }
        a.a(context, "pref", "count", b2 + 1);
        return true;
    }

    public static synchronized boolean bR(Context context) {
        synchronized (arz.class) {
            if (!bFh) {
                return false;
            }
            if (s > 0 && r > 0 && s <= r) {
                long b2 = a.b(context, "abcd", "lct", 0L);
                long b3 = a.b(context, "abcd", "lst", 0L);
                long b4 = asf.b();
                if (b4 < b2) {
                    a.a(context, "abcd", "lct", b4);
                    return false;
                }
                if (b4 - b2 > 86400000) {
                    a.a(context, "abcd", "lct", b4);
                    a.a(context, "abcd", "t", 0);
                }
                if (b4 - b3 < q) {
                    return false;
                }
                int b5 = a.b(context, "abcd", "t", 0) + 1;
                if (b5 > r) {
                    return false;
                }
                a.a(context, "abcd", "lst", b4);
                a.a(context, "abcd", "t", b5);
                return true;
            }
            return false;
        }
    }

    private static void bU(Context context) {
        try {
            SharedPreferences.Editor edit = context.getSharedPreferences("pref", 0).edit();
            edit.putLong("nowtime", x);
            edit.putInt("count", 0);
            a.a(edit);
        } catch (Throwable th) {
            asj.b(th, "AuthUtil", "resetPrefsBind");
        }
    }

    public static void bV(Context context) {
        try {
            t = a.d(context, "pref", com.umeng.analytics.pro.b.ao, true);
            f(context);
        } catch (Throwable th) {
            asj.b(th, "AuthUtil", "loadLastAbleState p1");
        }
        try {
            N = a.d(context, "pref", "oAble", false);
        } catch (Throwable th2) {
            asj.b(th2, "AuthUtil", "loadLastAbleState p2");
        }
    }

    public static synchronized boolean bW(Context context) {
        synchronized (arz.class) {
            if (R && T != 0 && bFo != 0 && bFn != 0 && (T == -1 || T >= bFo)) {
                if (bFp != null && bFp.size() > 0) {
                    Iterator<String> it = bFp.iterator();
                    while (it.hasNext()) {
                        if (asf.x(context, it.next())) {
                            return false;
                        }
                    }
                }
                if (T == -1 && bFo == -1) {
                    return true;
                }
                long b2 = a.b(context, "pref", "ots", 0L);
                long b3 = a.b(context, "pref", "otsh", 0L);
                int b4 = a.b(context, "pref", "otn", 0);
                int b5 = a.b(context, "pref", "otnh", 0);
                if (T != -1) {
                    if (!asf.s(bFn, b2)) {
                        try {
                            SharedPreferences.Editor edit = context.getSharedPreferences("pref", 0).edit();
                            edit.putLong("ots", bFn);
                            edit.putLong("otsh", bFn);
                            edit.putInt("otn", 0);
                            edit.putInt("otnh", 0);
                            a.a(edit);
                        } catch (Throwable th) {
                            asj.b(th, "AuthUtil", "resetPrefsBind");
                        }
                        a.a(context, "pref", "otn", 1);
                        a.a(context, "pref", "otnh", 1);
                        return true;
                    }
                    if (b4 < T) {
                        if (bFo == -1) {
                            a.a(context, "pref", "otn", b4 + 1);
                            a.a(context, "pref", "otnh", 0);
                            return true;
                        }
                        if (!asf.a(bFn, b3)) {
                            a.a(context, "pref", "otsh", bFn);
                            a.a(context, "pref", "otn", b4 + 1);
                            a.a(context, "pref", "otnh", 1);
                            return true;
                        }
                        if (b5 < bFo) {
                            a.a(context, "pref", "otn", b4 + 1);
                            a.a(context, "pref", "otnh", b5 + 1);
                            return true;
                        }
                    }
                }
                if (T == -1) {
                    a.a(context, "pref", "otn", 0);
                    if (bFo == -1) {
                        a.a(context, "pref", "otnh", 0);
                        return true;
                    }
                    if (!asf.a(bFn, b3)) {
                        a.a(context, "pref", "otsh", bFn);
                        a.a(context, "pref", "otnh", 1);
                        return true;
                    }
                    if (b5 < bFo) {
                        a.a(context, "pref", "otnh", b5 + 1);
                        return true;
                    }
                }
                return false;
            }
            return false;
        }
    }

    public static boolean c() {
        return m;
    }

    public static boolean c(Context context) {
        if (!z) {
            return false;
        }
        if (A == -1 || bFg == 0) {
            return true;
        }
        if (!asf.s(bFg, a.b(context, "pref", "pushSerTime", 0L))) {
            i(context);
            a.a(context, "pref", "pushCount", 1);
            return true;
        }
        int b2 = a.b(context, "pref", "pushCount", 0);
        if (b2 >= A) {
            return false;
        }
        a.a(context, "pref", "pushCount", b2 + 1);
        return true;
    }

    public static int d() {
        return n;
    }

    private static a e(JSONObject jSONObject, String str) {
        a aVar;
        if (jSONObject != null) {
            try {
                JSONObject jSONObject2 = jSONObject.getJSONObject(str);
                if (jSONObject2 != null) {
                    aVar = new R();
                    try {
                        aVar.a = ass.a(jSONObject2.optString("b"), false);
                        aVar.b = jSONObject2.optString("t");
                        aVar.c = ass.a(jSONObject2.optString(SocializeProtocolConstants.PROTOCOL_KEY_ST), false);
                        aVar.d = jSONObject2.optInt(com.umeng.commonsdk.proguard.g.aq, 0);
                        return aVar;
                    } catch (Throwable th) {
                        th = th;
                        asj.b(th, "AuthUtil", "getLocateObj");
                        return aVar;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                aVar = null;
            }
        }
        return null;
    }

    public static boolean e() {
        return o;
    }

    public static synchronized void f(Context context) {
        synchronized (arz.class) {
            try {
                ast ej = asj.ej("loc");
                ej.a(t);
                aph.a(context, ej);
            } catch (Throwable unused) {
            }
        }
    }

    public static boolean f() {
        are.a = p;
        return p;
    }

    public static String g() {
        return a;
    }

    public static String h() {
        return b;
    }

    public static String i() {
        return c;
    }

    private static void i(Context context) {
        try {
            SharedPreferences.Editor edit = context.getSharedPreferences("pref", 0).edit();
            edit.putLong("pushSerTime", bFg);
            edit.putInt("pushCount", 0);
            a.a(edit);
        } catch (Throwable th) {
            asj.b(th, "AuthUtil", "resetPrefsBind");
        }
    }

    public static String j() {
        return d;
    }

    public static String k() {
        return e;
    }

    public static String l() {
        return f;
    }

    public static boolean p() {
        return u;
    }

    public static synchronized int s() {
        int i2;
        synchronized (arz.class) {
            i2 = L;
        }
        return i2;
    }

    public static boolean t() {
        return bFk;
    }

    public static boolean w() {
        return bDR;
    }
}
