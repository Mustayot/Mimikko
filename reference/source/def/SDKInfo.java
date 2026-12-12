/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ast
 * 原始类名 : SDKInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ast.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* compiled from: SDKInfo.java */
@apo(a = com.umeng.commonsdk.proguard.g.al)
/* loaded from: classes3.dex */
public class SDKInfo {

    @app(a = "a1", b = 6)
    private String a;

    @app(a = "a2", b = 6)
    private String b;
    private String[] bGy;

    @app(a = "a6", b = 2)
    private int c;

    @app(a = "a4", b = 6)
    private String d;

    @app(a = "a5", b = 6)
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;

    /* compiled from: SDKInfo.java */
    public static class R {
        private String a;
        private String b;
        private String c;
        private String d;
        private boolean e = true;
        private String f = "standard";
        private String[] g = null;

        public a(String str, String str2, String str3) {
            this.a = str2;
            this.b = str2;
            this.d = str3;
            this.c = str;
        }

        public final ast WM() throws AMapCoreException {
            if (this.g != null) {
                return new SDKInfo(this, (byte) 0);
            }
            throw new AMapCoreException("sdk packages is null");
        }

        public final a d(String[] strArr) {
            this.g = (String[]) strArr.clone();
            return this;
        }

        public final a eo(String str) {
            this.b = str;
            return this;
        }
    }

    private ast() {
        this.c = 1;
        this.bGy = null;
    }

    private ast(a aVar) {
        this.c = 1;
        this.bGy = null;
        this.f = aVar.a;
        this.g = aVar.b;
        this.i = aVar.c;
        this.h = aVar.d;
        this.c = aVar.e ? 1 : 0;
        this.j = aVar.f;
        this.bGy = aVar.g;
        this.b = asy.b(this.g);
        this.a = asy.b(this.i);
        asy.b(this.h);
        this.d = asy.b(a(this.bGy));
        this.e = asy.b(this.j);
    }

    /* synthetic */ ast(a aVar, byte b) {
        this(aVar);
    }

    public static String a(String str) {
        HashMap hashMap = new HashMap();
        hashMap.put("a1", asy.b(str));
        return apn.a((Map<String, String>) hashMap);
    }

    private static String a(String[] strArr) {
        if (strArr == null) {
            return null;
        }
        try {
            StringBuilder sb = new StringBuilder();
            for (String str : strArr) {
                sb.append(str);
                sb.append(";");
            }
            return sb.toString();
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    private static String[] b(String str) {
        try {
            return str.split(";");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    public static String g() {
        return "a6=1";
    }

    public final String[] WL() {
        if ((this.bGy == null || this.bGy.length == 0) && !TextUtils.isEmpty(this.d)) {
            this.bGy = b(asy.c(this.d));
        }
        return (String[]) this.bGy.clone();
    }

    public final String a() {
        if (TextUtils.isEmpty(this.i) && !TextUtils.isEmpty(this.a)) {
            this.i = asy.c(this.a);
        }
        return this.i;
    }

    public final void a(boolean z) {
        this.c = z ? 1 : 0;
    }

    public final String b() {
        return this.f;
    }

    public final String c() {
        if (TextUtils.isEmpty(this.g) && !TextUtils.isEmpty(this.b)) {
            this.g = asy.c(this.b);
        }
        return this.g;
    }

    public final String d() {
        if (TextUtils.isEmpty(this.j) && !TextUtils.isEmpty(this.e)) {
            this.j = asy.c(this.e);
        }
        if (TextUtils.isEmpty(this.j)) {
            this.j = "standard";
        }
        return this.j;
    }

    public final boolean e() {
        return this.c == 1;
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        return getClass() == obj.getClass() && hashCode() == ((ast) obj).hashCode();
    }

    public int hashCode() {
        ata ataVar = new HashCodeBuilder();
        ataVar.ak(this.i).ak(this.f).ak(this.g).e(this.bGy);
        return ataVar.a();
    }
}
