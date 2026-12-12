/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nz
 * 原始类名 : LazyHeaders
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: LazyHeaders.java */
/* loaded from: classes.dex */
public final class LazyHeaders implements Headers {
    private volatile Map<String, String> aDE;
    private final Map<String, List<ny>> headers;

    nz(Map<String, List<ny>> map) {
        this.headers = Collections.unmodifiableMap(map);
    }

    @Override // def.nx
    public Map<String, String> getHeaders() {
        if (this.aDE == null) {
            synchronized (this) {
                if (this.aDE == null) {
                    this.aDE = Collections.unmodifiableMap(yT());
                }
            }
        }
        return this.aDE;
    }

    private Map<String, String> yT() {
        HashMap hashMap = new HashMap();
        for (Map.Entry<String, List<ny>> entry : this.headers.entrySet()) {
            String z = z(entry.getValue());
            if (!TextUtils.isEmpty(z)) {
                hashMap.put(entry.getKey(), z);
            }
        }
        return hashMap;
    }

    @NonNull
    private String z(@NonNull List<ny> list) {
        StringBuilder sb = new StringBuilder();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            String yS = list.get(i).yS();
            if (!TextUtils.isEmpty(yS)) {
                sb.append(yS);
                if (i != list.size() - 1) {
                    sb.append(',');
                }
            }
        }
        return sb.toString();
    }

    public String toString() {
        return "LazyHeaders{headers=" + this.headers + '}';
    }

    public boolean equals(Object obj) {
        if (obj instanceof LazyHeaders) {
            return this.headers.equals(((nz) obj).headers);
        }
        return false;
    }

    public int hashCode() {
        return this.headers.hashCode();
    }

    /* compiled from: LazyHeaders.java */
    public static final class R {
        private static final String aDF = "User-Agent";
        private static final String aDG = yX();
        private static final Map<String, List<ny>> aDH;
        private boolean aDI = true;
        private Map<String, List<ny>> headers = aDH;
        private boolean aDJ = true;

        static {
            HashMap hashMap = new HashMap(2);
            if (!TextUtils.isEmpty(aDG)) {
                hashMap.put("User-Agent", Collections.singletonList(new ArchTaskExecutor(aDG)));
            }
            aDH = Collections.unmodifiableMap(hashMap);
        }

        public a z(String str, String str2) {
            return a(str, new ArchTaskExecutor(str2));
        }

        public a a(String str, ny nyVar) {
            if (this.aDJ && "User-Agent".equalsIgnoreCase(str)) {
                return b(str, nyVar);
            }
            yU();
            aY(str).add(nyVar);
            return this;
        }

        public a A(String str, String str2) {
            return b(str, str2 == null ? null : new ArchTaskExecutor(str2));
        }

        public a b(String str, ny nyVar) {
            yU();
            if (nyVar == null) {
                this.headers.remove(str);
            } else {
                List<ny> aY = aY(str);
                aY.clear();
                aY.add(nyVar);
            }
            if (this.aDJ && "User-Agent".equalsIgnoreCase(str)) {
                this.aDJ = false;
            }
            return this;
        }

        private List<ny> aY(String str) {
            List<ny> list = this.headers.get(str);
            if (list != null) {
                return list;
            }
            ArrayList arrayList = new ArrayList();
            this.headers.put(str, arrayList);
            return arrayList;
        }

        private void yU() {
            if (this.aDI) {
                this.aDI = false;
                this.headers = yW();
            }
        }

        public nz yV() {
            this.aDI = true;
            return new LazyHeaders(this.headers);
        }

        private Map<String, List<ny>> yW() {
            HashMap hashMap = new HashMap(this.headers.size());
            for (Map.Entry<String, List<ny>> entry : this.headers.entrySet()) {
                hashMap.put(entry.getKey(), new ArrayList(entry.getValue()));
            }
            return hashMap;
        }

        @VisibleForTesting
        static String yX() {
            String property = System.getProperty("http.agent");
            if (TextUtils.isEmpty(property)) {
                return property;
            }
            int length = property.length();
            StringBuilder sb = new StringBuilder(property.length());
            for (int i = 0; i < length; i++) {
                char charAt = property.charAt(i);
                if ((charAt > 31 || charAt == '\t') && charAt < 127) {
                    sb.append(charAt);
                } else {
                    sb.append('?');
                }
            }
            return sb.toString();
        }
    }

    /* compiled from: LazyHeaders.java */
    static final class ArchTaskExecutor implements LazyHeaderFactory {
        private final String value;

        b(String str) {
            this.value = str;
        }

        @Override // def.ny
        public String yS() {
            return this.value;
        }

        public String toString() {
            return "StringHeaderFactory{value='" + this.value + "'}";
        }

        public boolean equals(Object obj) {
            if (obj instanceof ArchTaskExecutor) {
                return this.value.equals(((b) obj).value);
            }
            return false;
        }

        public int hashCode() {
            return this.value.hashCode();
        }
    }
}
