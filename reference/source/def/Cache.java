/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aro
 * 原始类名 : Cache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aro.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import com.autonavi.aps.amapapi.model.AMapLocationServer;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.Set;
import org.json.JSONObject;

/* compiled from: Cache.java */
/* loaded from: classes3.dex */
public final class Cache {
    private static aro bES;
    private Hashtable<String, ArrayList<a>> bET = new Hashtable<>();
    private long c = 0;
    private volatile boolean d = false;

    /* compiled from: Cache.java */
    static class R {
        private AMapLocationServer bEU = null;
        private String b = null;

        protected a() {
        }

        public final AMapLocationServer VX() {
            return this.bEU;
        }

        public final void a(AMapLocationServer aMapLocationServer) {
            this.bEU = aMapLocationServer;
        }

        public final void a(String str) {
            this.b = TextUtils.isEmpty(str) ? null : str.replace("##", bkm.dbu);
        }

        public final String b() {
            return this.b;
        }
    }

    private aro() {
    }

    public static synchronized aro Ws() {
        aro aroVar;
        synchronized (aro.class) {
            if (bES == null) {
                bES = new Cache();
            }
            aroVar = bES;
        }
        return aroVar;
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00bd A[Catch: all -> 0x019b, TryCatch #0 {, blocks: (B:4:0x0005, B:6:0x000e, B:9:0x0016, B:14:0x0020, B:16:0x003f, B:18:0x004f, B:20:0x005a, B:23:0x0061, B:25:0x0069, B:30:0x00bd, B:67:0x018d, B:33:0x00d0, B:34:0x00e9, B:36:0x00ef, B:38:0x00fb, B:39:0x0103, B:41:0x0109, B:43:0x0115, B:45:0x012d, B:47:0x0133, B:50:0x014a, B:54:0x0154, B:58:0x015a, B:60:0x016d, B:63:0x017b, B:72:0x0186, B:82:0x0075, B:84:0x0085, B:85:0x0097, B:88:0x009e, B:89:0x0095), top: B:3:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00ef A[Catch: all -> 0x019b, LOOP:1: B:34:0x00e9->B:36:0x00ef, LOOP_END, TryCatch #0 {, blocks: (B:4:0x0005, B:6:0x000e, B:9:0x0016, B:14:0x0020, B:16:0x003f, B:18:0x004f, B:20:0x005a, B:23:0x0061, B:25:0x0069, B:30:0x00bd, B:67:0x018d, B:33:0x00d0, B:34:0x00e9, B:36:0x00ef, B:38:0x00fb, B:39:0x0103, B:41:0x0109, B:43:0x0115, B:45:0x012d, B:47:0x0133, B:50:0x014a, B:54:0x0154, B:58:0x015a, B:60:0x016d, B:63:0x017b, B:72:0x0186, B:82:0x0075, B:84:0x0085, B:85:0x0097, B:88:0x009e, B:89:0x0095), top: B:3:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0109 A[Catch: all -> 0x019b, LOOP:2: B:39:0x0103->B:41:0x0109, LOOP_END, TryCatch #0 {, blocks: (B:4:0x0005, B:6:0x000e, B:9:0x0016, B:14:0x0020, B:16:0x003f, B:18:0x004f, B:20:0x005a, B:23:0x0061, B:25:0x0069, B:30:0x00bd, B:67:0x018d, B:33:0x00d0, B:34:0x00e9, B:36:0x00ef, B:38:0x00fb, B:39:0x0103, B:41:0x0109, B:43:0x0115, B:45:0x012d, B:47:0x0133, B:50:0x014a, B:54:0x0154, B:58:0x015a, B:60:0x016d, B:63:0x017b, B:72:0x0186, B:82:0x0075, B:84:0x0085, B:85:0x0097, B:88:0x009e, B:89:0x0095), top: B:3:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x012d A[Catch: all -> 0x019b, TryCatch #0 {, blocks: (B:4:0x0005, B:6:0x000e, B:9:0x0016, B:14:0x0020, B:16:0x003f, B:18:0x004f, B:20:0x005a, B:23:0x0061, B:25:0x0069, B:30:0x00bd, B:67:0x018d, B:33:0x00d0, B:34:0x00e9, B:36:0x00ef, B:38:0x00fb, B:39:0x0103, B:41:0x0109, B:43:0x0115, B:45:0x012d, B:47:0x0133, B:50:0x014a, B:54:0x0154, B:58:0x015a, B:60:0x016d, B:63:0x017b, B:72:0x0186, B:82:0x0075, B:84:0x0085, B:85:0x0097, B:88:0x009e, B:89:0x0095), top: B:3:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0145  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x0152  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0154 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0148  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x016d A[Catch: all -> 0x019b, TryCatch #0 {, blocks: (B:4:0x0005, B:6:0x000e, B:9:0x0016, B:14:0x0020, B:16:0x003f, B:18:0x004f, B:20:0x005a, B:23:0x0061, B:25:0x0069, B:30:0x00bd, B:67:0x018d, B:33:0x00d0, B:34:0x00e9, B:36:0x00ef, B:38:0x00fb, B:39:0x0103, B:41:0x0109, B:43:0x0115, B:45:0x012d, B:47:0x0133, B:50:0x014a, B:54:0x0154, B:58:0x015a, B:60:0x016d, B:63:0x017b, B:72:0x0186, B:82:0x0075, B:84:0x0085, B:85:0x0097, B:88:0x009e, B:89:0x0095), top: B:3:0x0005 }] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0179  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x016c A[ADDED_TO_REGION, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x00cf  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized a a(StringBuilder sb, String str) {
        a aVar;
        boolean z;
        boolean z2;
        Iterator it;
        Iterator it2;
        double[] dArr;
        double[] dArr2;
        Iterator it3;
        int i;
        double[] a2;
        String str2;
        if (!this.bET.isEmpty() && !TextUtils.isEmpty(sb)) {
            if (!this.bET.containsKey(str)) {
                return null;
            }
            Hashtable hashtable = new Hashtable();
            Hashtable hashtable2 = new Hashtable();
            Hashtable hashtable3 = new Hashtable();
            ArrayList<a> arrayList = this.bET.get(str);
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                a aVar2 = arrayList.get(size);
                if (!TextUtils.isEmpty(aVar2.b())) {
                    String b = aVar2.b();
                    if (!TextUtils.isEmpty(b) && !TextUtils.isEmpty(sb) && b.contains(",access")) {
                        if (sb.indexOf(",access") != -1) {
                            String[] split = b.split(",access");
                            String substring = split[0].contains(bkm.dbu) ? split[0].substring(split[0].lastIndexOf(bkm.dbu) + 1) : split[0];
                            if (!TextUtils.isEmpty(substring)) {
                                z = sb.toString().contains(substring + ",access");
                                if (!z) {
                                    z2 = false;
                                } else {
                                    if (a(aVar2.b(), sb.toString())) {
                                        aVar = aVar2;
                                        break;
                                    }
                                    z2 = true;
                                }
                                a(aVar2.b(), (Hashtable<String, String>) hashtable);
                                a(sb.toString(), (Hashtable<String, String>) hashtable2);
                                hashtable3.clear();
                                it = hashtable.keySet().iterator();
                                while (it.hasNext()) {
                                    hashtable3.put((String) it.next(), "");
                                }
                                it2 = hashtable2.keySet().iterator();
                                while (it2.hasNext()) {
                                    hashtable3.put((String) it2.next(), "");
                                }
                                Set keySet = hashtable3.keySet();
                                dArr = new double[keySet.size()];
                                dArr2 = new double[keySet.size()];
                                it3 = keySet.iterator();
                                i = 0;
                                while (it3 != null && it3.hasNext()) {
                                    str2 = (String) it3.next();
                                    double d = 0.0d;
                                    dArr[i] = !hashtable.containsKey(str2) ? 1.0d : 0.0d;
                                    if (!hashtable2.containsKey(str2)) {
                                        d = 1.0d;
                                    }
                                    dArr2[i] = d;
                                    i++;
                                }
                                keySet.clear();
                                a2 = a(dArr, dArr2);
                                if (a2[0] >= 0.800000011920929d) {
                                    if (a2[1] < 0.618d) {
                                        if (z2 && a2[0] >= 0.618d) {
                                        }
                                    }
                                }
                                aVar = aVar2;
                                break;
                            }
                        }
                        z = false;
                        if (!z) {
                        }
                        a(aVar2.b(), (Hashtable<String, String>) hashtable);
                        a(sb.toString(), (Hashtable<String, String>) hashtable2);
                        hashtable3.clear();
                        it = hashtable.keySet().iterator();
                        while (it.hasNext()) {
                        }
                        it2 = hashtable2.keySet().iterator();
                        while (it2.hasNext()) {
                        }
                        Set keySet2 = hashtable3.keySet();
                        dArr = new double[keySet2.size()];
                        dArr2 = new double[keySet2.size()];
                        it3 = keySet2.iterator();
                        i = 0;
                        while (it3 != null) {
                            str2 = (String) it3.next();
                            double d2 = 0.0d;
                            dArr[i] = !hashtable.containsKey(str2) ? 1.0d : 0.0d;
                            if (!hashtable2.containsKey(str2)) {
                            }
                            dArr2[i] = d2;
                            i++;
                        }
                        keySet2.clear();
                        a2 = a(dArr, dArr2);
                        if (a2[0] >= 0.800000011920929d && a2[1] < 0.618d) {
                        }
                        aVar = aVar2;
                        break;
                    }
                    z = false;
                    if (!z) {
                    }
                    a(aVar2.b(), (Hashtable<String, String>) hashtable);
                    a(sb.toString(), (Hashtable<String, String>) hashtable2);
                    hashtable3.clear();
                    it = hashtable.keySet().iterator();
                    while (it.hasNext()) {
                    }
                    it2 = hashtable2.keySet().iterator();
                    while (it2.hasNext()) {
                    }
                    Set keySet22 = hashtable3.keySet();
                    dArr = new double[keySet22.size()];
                    dArr2 = new double[keySet22.size()];
                    it3 = keySet22.iterator();
                    i = 0;
                    while (it3 != null) {
                    }
                    keySet22.clear();
                    a2 = a(dArr, dArr2);
                    if (a2[0] >= 0.800000011920929d) {
                    }
                    aVar = aVar2;
                    break;
                }
            }
            aVar = null;
            hashtable.clear();
            hashtable2.clear();
            hashtable3.clear();
            return aVar;
        }
        return null;
    }

    private static void a(String str, Hashtable<String, String> hashtable) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        hashtable.clear();
        for (String str2 : str.split(bkm.dbu)) {
            if (!TextUtils.isEmpty(str2) && !str2.contains("|")) {
                hashtable.put(str2, "");
            }
        }
    }

    public static boolean a(String str, String str2) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            String[] split = str.split(bkm.dbu);
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < split.length; i++) {
                if (split[i].contains(",nb") || split[i].contains(",access")) {
                    arrayList.add(split[i]);
                }
            }
            String[] split2 = str2.toString().split(bkm.dbu);
            int i2 = 0;
            int i3 = 0;
            for (int i4 = 0; i4 < split2.length; i4++) {
                if (split2[i4].contains(",nb") || split2[i4].contains(",access")) {
                    i2++;
                    if (arrayList.contains(split2[i4])) {
                        i3++;
                    }
                }
            }
            int size = arrayList.size() + i2;
            double d = i3 << 1;
            double d2 = size;
            Double.isNaN(d2);
            if (d >= d2 * 0.618d) {
                return true;
            }
        }
        return false;
    }

    private static double[] a(double[] dArr, double[] dArr2) {
        double[] dArr3 = new double[3];
        double d = 0.0d;
        double d2 = 0.0d;
        double d3 = 0.0d;
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < dArr.length; i3++) {
            d += dArr[i3] * dArr[i3];
            d2 += dArr2[i3] * dArr2[i3];
            d3 += dArr[i3] * dArr2[i3];
            if (dArr2[i3] == 1.0d) {
                i2++;
                if (dArr[i3] == 1.0d) {
                    i++;
                }
            }
        }
        dArr3[0] = d3 / (Math.sqrt(d) * Math.sqrt(d2));
        double d4 = i;
        Double.isNaN(d4);
        double d5 = i2;
        Double.isNaN(d5);
        dArr3[1] = (d4 * 1.0d) / d5;
        dArr3[2] = d4;
        for (int i4 = 0; i4 < dArr3.length - 1; i4++) {
            if (dArr3[i4] > 1.0d) {
                dArr3[i4] = 1.0d;
            }
        }
        return dArr3;
    }

    private boolean c() {
        return this.c != 0 && (this.bET.size() > 360 || asf.b() - this.c > 36000000);
    }

    private void d() {
        this.c = 0L;
        if (!this.bET.isEmpty()) {
            this.bET.clear();
        }
        this.d = false;
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x0088 A[DONT_GENERATE] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized AMapLocationServer a(String str, StringBuilder sb, boolean z) {
        a aVar;
        AMapLocationServer VX;
        if (!str.contains("gps") && z && arz.VY() && sb != null) {
            if (c()) {
                d();
                return null;
            }
            if (this.bET.isEmpty()) {
                return null;
            }
            if (!str.contains("cgiwifi") && !str.contains("wifi")) {
                aVar = (str.contains("cgi") && this.bET.containsKey(str)) ? this.bET.get(str).get(0) : null;
                if (aVar != null && asf.e(aVar.VX())) {
                    VX = aVar.VX();
                    VX.d("mem");
                    VX.f(aVar.b());
                    if (arz.b(VX.getTime())) {
                        return VX;
                    }
                }
                return null;
            }
            aVar = a(sb, str);
            if (aVar != null) {
                VX = aVar.VX();
                VX.d("mem");
                VX.f(aVar.b());
                if (arz.b(VX.getTime())) {
                }
            }
            return null;
        }
        return null;
    }

    public final synchronized String a(String str, StringBuilder sb, Context context) {
        return arq.Wt().a(str, sb, context);
    }

    public final synchronized void a(Context context, String str) {
        if (this.d) {
            return;
        }
        try {
            d();
            arq.Wt().a(context, str);
        } catch (Throwable th) {
            asj.b(th, "Cache", "loadDB");
        }
        if (str == null) {
            this.d = true;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0022 A[DONT_GENERATE] */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0024 A[Catch: all -> 0x0174, TRY_ENTER, TRY_LEAVE, TryCatch #1 {, blocks: (B:3:0x0001, B:5:0x0008, B:8:0x000f, B:11:0x0018, B:16:0x0024, B:20:0x0032, B:24:0x0040, B:28:0x004e, B:30:0x0054, B:31:0x0057, B:33:0x0063, B:34:0x006b, B:36:0x0073, B:40:0x007b, B:42:0x0085, B:44:0x0093, B:55:0x00b4, B:57:0x00bc, B:59:0x00c6, B:61:0x00d8, B:63:0x0106, B:65:0x0110, B:69:0x0121, B:72:0x013b, B:74:0x0146, B:79:0x0161, B:84:0x016b, B:86:0x0152, B:87:0x0137, B:88:0x00a8, B:93:0x00e4, B:95:0x00ec, B:100:0x00f7), top: B:2:0x0001, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized void a(String str, StringBuilder sb, AMapLocationServer aMapLocationServer, Context context, boolean z) {
        boolean z2;
        if (!TextUtils.isEmpty(str) && asf.e(aMapLocationServer) && !str.startsWith(bkm.dbu)) {
            z2 = str.contains("network");
            if (z2) {
                return;
            }
            if (aMapLocationServer.d().equals("mem")) {
                return;
            }
            if (aMapLocationServer.d().equals("file")) {
                return;
            }
            if (aMapLocationServer.c().equals("-3")) {
                return;
            }
            if (c()) {
                d();
            }
            JSONObject vB = aMapLocationServer.vB();
            if (asf.f(vB, "offpct")) {
                vB.remove("offpct");
                aMapLocationServer.a(vB);
            }
            if (str.contains("wifi")) {
                if (TextUtils.isEmpty(sb)) {
                    return;
                }
                if (aMapLocationServer.getAccuracy() >= 300.0f) {
                    int i = 0;
                    for (String str2 : sb.toString().split(bkm.dbu)) {
                        if (str2.contains(",")) {
                            i++;
                        }
                    }
                    if (i >= 8) {
                        return;
                    }
                } else if (aMapLocationServer.getAccuracy() <= 10.0f) {
                    return;
                }
                if (str.contains("cgiwifi") && !TextUtils.isEmpty(aMapLocationServer.f())) {
                    String replace = str.replace("cgiwifi", "cgi");
                    AMapLocationServer vC = aMapLocationServer.vC();
                    if (asf.e(vC)) {
                        a(replace, new StringBuilder(), vC, context, true);
                    }
                }
            } else if (str.contains("cgi")) {
                if (sb.indexOf(",") != -1) {
                    return;
                }
                if (aMapLocationServer.c().equals("4")) {
                    return;
                }
            }
            AMapLocationServer a2 = a(str, sb, true);
            if (asf.e(a2) && a2.gh().equals(aMapLocationServer.H(3))) {
                return;
            }
            this.c = asf.b();
            a aVar = new R();
            aVar.a(aMapLocationServer);
            aVar.a(TextUtils.isEmpty(sb) ? null : sb.toString());
            if (this.bET.containsKey(str)) {
                this.bET.get(str).add(aVar);
            } else {
                ArrayList<a> arrayList = new ArrayList<>();
                arrayList.add(aVar);
                this.bET.put(str, arrayList);
            }
            if (z) {
                try {
                    arq.Wt().a(str, aMapLocationServer, sb, context);
                    return;
                } catch (Throwable th) {
                    asj.b(th, "Cache", "add");
                }
            }
            return;
        }
        z2 = false;
        if (z2) {
        }
    }

    public final synchronized boolean b() {
        return this.d;
    }
}
