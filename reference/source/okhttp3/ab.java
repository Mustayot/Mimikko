package okhttp3;

import java.net.URL;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.annotation.Nullable;
import okhttp3.internal.Util;
import okhttp3.internal.http.HttpMethod;
import okhttp3.u;

/* compiled from: Request.java */
/* loaded from: classes.dex */
public final class ab {

    @Nullable
    final ac body;
    final Map<Class<?>, Object> dXW;
    private volatile d dXX;
    final u headers;
    final String method;
    final v url;

    ab(a aVar) {
        this.url = aVar.url;
        this.method = aVar.method;
        this.headers = aVar.dXY.aSD();
        this.body = aVar.body;
        this.dXW = Util.immutableMap(aVar.dXW);
    }

    public v aRf() {
        return this.url;
    }

    public String method() {
        return this.method;
    }

    public u headers() {
        return this.headers;
    }

    @Nullable
    public String oO(String str) {
        return this.headers.get(str);
    }

    public List<String> oP(String str) {
        return this.headers.og(str);
    }

    @Nullable
    public ac aTi() {
        return this.body;
    }

    @Nullable
    public Object aTE() {
        return aH(Object.class);
    }

    @Nullable
    public <T> T aH(Class<? extends T> cls) {
        return cls.cast(this.dXW.get(cls));
    }

    public a aTF() {
        return new a(this);
    }

    public d aTG() {
        d dVar = this.dXX;
        if (dVar != null) {
            return dVar;
        }
        d a2 = d.a(this.headers);
        this.dXX = a2;
        return a2;
    }

    public boolean aRv() {
        return this.url.aRv();
    }

    public String toString() {
        return "Request{method=" + this.method + ", url=" + this.url + ", tags=" + this.dXW + '}';
    }

    /* compiled from: Request.java */
    public static class a {
        ac body;
        Map<Class<?>, Object> dXW;
        u.a dXY;
        String method;
        v url;

        public a() {
            this.dXW = Collections.emptyMap();
            this.method = "GET";
            this.dXY = new u.a();
        }

        a(ab abVar) {
            Map<Class<?>, Object> linkedHashMap;
            this.dXW = Collections.emptyMap();
            this.url = abVar.url;
            this.method = abVar.method;
            this.body = abVar.body;
            if (abVar.dXW.isEmpty()) {
                linkedHashMap = Collections.emptyMap();
            } else {
                linkedHashMap = new LinkedHashMap<>(abVar.dXW);
            }
            this.dXW = linkedHashMap;
            this.dXY = abVar.headers.aSB();
        }

        public a d(v vVar) {
            if (vVar == null) {
                throw new NullPointerException("url == null");
            }
            this.url = vVar;
            return this;
        }

        public a oQ(String str) {
            if (str == null) {
                throw new NullPointerException("url == null");
            }
            if (str.regionMatches(true, 0, "ws:", 0, 3)) {
                str = "http:" + str.substring(3);
            } else if (str.regionMatches(true, 0, "wss:", 0, 4)) {
                str = "https:" + str.substring(4);
            }
            return d(v.or(str));
        }

        public a i(URL url) {
            if (url == null) {
                throw new NullPointerException("url == null");
            }
            return d(v.or(url.toString()));
        }

        public a aP(String str, String str2) {
            this.dXY.aH(str, str2);
            return this;
        }

        public a aQ(String str, String str2) {
            this.dXY.aF(str, str2);
            return this;
        }

        public a oR(String str) {
            this.dXY.oj(str);
            return this;
        }

        public a c(u uVar) {
            this.dXY = uVar.aSB();
            return this;
        }

        public a a(d dVar) {
            String dVar2 = dVar.toString();
            return dVar2.isEmpty() ? oR("Cache-Control") : aP("Cache-Control", dVar2);
        }

        public a aTH() {
            return a("GET", null);
        }

        public a aTI() {
            return a("HEAD", null);
        }

        public a j(ac acVar) {
            return a("POST", acVar);
        }

        public a k(@Nullable ac acVar) {
            return a("DELETE", acVar);
        }

        public a aTJ() {
            return k(Util.EMPTY_REQUEST);
        }

        public a l(ac acVar) {
            return a("PUT", acVar);
        }

        public a m(ac acVar) {
            return a("PATCH", acVar);
        }

        public a a(String str, @Nullable ac acVar) {
            if (str == null) {
                throw new NullPointerException("method == null");
            }
            if (str.length() == 0) {
                throw new IllegalArgumentException("method.length() == 0");
            }
            if (acVar != null && !HttpMethod.permitsRequestBody(str)) {
                throw new IllegalArgumentException("method " + str + " must not have a request body.");
            }
            if (acVar == null && HttpMethod.requiresRequestBody(str)) {
                throw new IllegalArgumentException("method " + str + " must have a request body.");
            }
            this.method = str;
            this.body = acVar;
            return this;
        }

        public a dH(@Nullable Object obj) {
            return n(Object.class, obj);
        }

        public <T> a n(Class<? super T> cls, @Nullable T t) {
            if (cls == null) {
                throw new NullPointerException("type == null");
            }
            if (t == null) {
                this.dXW.remove(cls);
            } else {
                if (this.dXW.isEmpty()) {
                    this.dXW = new LinkedHashMap();
                }
                this.dXW.put(cls, cls.cast(t));
            }
            return this;
        }

        public ab build() {
            if (this.url == null) {
                throw new IllegalStateException("url == null");
            }
            return new ab(this);
        }
    }
}
