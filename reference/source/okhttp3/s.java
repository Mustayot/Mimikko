package okhttp3;

import def.cdf;
import def.cdg;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;
import javax.annotation.Nullable;
import okhttp3.internal.Util;

/* compiled from: FormBody.java */
/* loaded from: classes.dex */
public final class s extends ac {
    private static final x dWP = x.oM("application/x-www-form-urlencoded");
    private final List<String> dWQ;
    private final List<String> dWR;

    s(List<String> list, List<String> list2) {
        this.dWQ = Util.immutableList(list);
        this.dWR = Util.immutableList(list2);
    }

    public int size() {
        return this.dWQ.size();
    }

    public String sg(int i) {
        return this.dWQ.get(i);
    }

    public String sh(int i) {
        return v.u(sg(i), true);
    }

    public String si(int i) {
        return this.dWR.get(i);
    }

    public String sj(int i) {
        return v.u(si(i), true);
    }

    @Override // okhttp3.ac
    public x contentType() {
        return dWP;
    }

    @Override // okhttp3.ac
    public long contentLength() {
        return a(null, true);
    }

    @Override // okhttp3.ac
    public void writeTo(cdg cdgVar) throws IOException {
        a(cdgVar, false);
    }

    private long a(@Nullable cdg cdgVar, boolean z) {
        cdf aTW;
        if (z) {
            aTW = new cdf();
        } else {
            aTW = cdgVar.aTW();
        }
        int size = this.dWQ.size();
        for (int i = 0; i < size; i++) {
            if (i > 0) {
                aTW.sC(38);
            }
            aTW.oW(this.dWQ.get(i));
            aTW.sC(61);
            aTW.oW(this.dWR.get(i));
        }
        if (!z) {
            return 0L;
        }
        long size2 = aTW.size();
        aTW.clear();
        return size2;
    }

    /* compiled from: FormBody.java */
    /* loaded from: classes2.dex */
    public static final class a {
        private final Charset awa;
        private final List<String> dWS;
        private final List<String> values;

        public a() {
            this(null);
        }

        public a(Charset charset) {
            this.dWS = new ArrayList();
            this.values = new ArrayList();
            this.awa = charset;
        }

        public a aD(String str, String str2) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (str2 == null) {
                throw new NullPointerException("value == null");
            }
            this.dWS.add(v.a(str, " \"':;<=>@[]^`{}|/\\?#&!$(),~", false, false, true, true, this.awa));
            this.values.add(v.a(str2, " \"':;<=>@[]^`{}|/\\?#&!$(),~", false, false, true, true, this.awa));
            return this;
        }

        public a aE(String str, String str2) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (str2 == null) {
                throw new NullPointerException("value == null");
            }
            this.dWS.add(v.a(str, " \"':;<=>@[]^`{}|/\\?#&!$(),~", true, false, true, true, this.awa));
            this.values.add(v.a(str2, " \"':;<=>@[]^`{}|/\\?#&!$(),~", true, false, true, true, this.awa));
            return this;
        }

        public s aSs() {
            return new s(this.dWS, this.values);
        }
    }
}
