package okhttp3;

import com.tencent.sonic.sdk.SonicSession;
import def.atp;
import def.bho;
import def.cdf;
import def.ckn;
import java.net.MalformedURLException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import javax.annotation.Nullable;
import okhttp3.internal.Util;
import okhttp3.internal.publicsuffix.PublicSuffixDatabase;

/* compiled from: HttpUrl.java */
/* loaded from: classes.dex */
public final class v {
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
    static final String dWZ = " \"':;<=>@[]^`{}|/\\?#";
    static final String dXa = " \"':;<=>@[]^`{}|/\\?#";
    static final String dXb = " \"<>^`{}|/\\?#";
    static final String dXc = "[]";
    static final String dXd = " \"'<>#";
    static final String dXe = " \"'<>#&=";
    static final String dXf = " !\"#$&'(),/:;<=>?@[]\\^`{|}~";
    static final String dXg = "\\^`{|}";
    static final String dXh = " \"':;<=>@[]^`{}|/\\?#&!$(),~";
    static final String dXi = "";
    static final String dXj = " \"#<>\\^`{|}";
    final String aQB;
    final String dTT;
    private final List<String> dXk;

    @Nullable
    private final List<String> dXl;

    @Nullable
    private final String fragment;
    private final String password;
    final int port;
    private final String url;
    private final String username;

    v(a aVar) {
        this.dTT = aVar.dTT;
        this.username = u(aVar.dXm, false);
        this.password = u(aVar.dXn, false);
        this.aQB = aVar.aQB;
        this.port = aVar.aSZ();
        this.dXk = d(aVar.dXo, false);
        this.dXl = aVar.dXp != null ? d(aVar.dXp, true) : null;
        this.fragment = aVar.dXq != null ? u(aVar.dXq, false) : null;
        this.url = aVar.toString();
    }

    public URL aSE() {
        try {
            return new URL(this.url);
        } catch (MalformedURLException e) {
            throw new RuntimeException(e);
        }
    }

    public URI aSF() {
        String aVar = aSX().aTa().toString();
        try {
            return new URI(aVar);
        } catch (URISyntaxException e) {
            try {
                return URI.create(aVar.replaceAll("[\\u0000-\\u001F\\u007F-\\u009F\\p{javaWhitespace}]", ""));
            } catch (Exception unused) {
                throw new RuntimeException(e);
            }
        }
    }

    public String aRQ() {
        return this.dTT;
    }

    public boolean aRv() {
        return this.dTT.equals(com.alipay.sdk.cons.b.a);
    }

    public String aSG() {
        if (this.username.isEmpty()) {
            return "";
        }
        int length = this.dTT.length() + 3;
        return this.url.substring(length, Util.delimiterOffset(this.url, length, this.url.length(), ":@"));
    }

    public String aSH() {
        return this.username;
    }

    public String aSI() {
        if (this.password.isEmpty()) {
            return "";
        }
        return this.url.substring(this.url.indexOf(58, this.dTT.length() + 3) + 1, this.url.indexOf(64));
    }

    public String aSJ() {
        return this.password;
    }

    public String aSK() {
        return this.aQB;
    }

    public int aSL() {
        return this.port;
    }

    public static int ok(String str) {
        if (str.equals(SonicSession.OFFLINE_MODE_HTTP)) {
            return 80;
        }
        return str.equals(com.alipay.sdk.cons.b.a) ? 443 : -1;
    }

    public int aSM() {
        return this.dXk.size();
    }

    public String aSN() {
        int indexOf = this.url.indexOf(47, this.dTT.length() + 3);
        return this.url.substring(indexOf, Util.delimiterOffset(this.url, indexOf, this.url.length(), "?#"));
    }

    static void a(StringBuilder sb, List<String> list) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            sb.append('/');
            sb.append(list.get(i));
        }
    }

    public List<String> aSO() {
        int indexOf = this.url.indexOf(47, this.dTT.length() + 3);
        int delimiterOffset = Util.delimiterOffset(this.url, indexOf, this.url.length(), "?#");
        ArrayList arrayList = new ArrayList();
        while (indexOf < delimiterOffset) {
            int i = indexOf + 1;
            int delimiterOffset2 = Util.delimiterOffset(this.url, i, delimiterOffset, '/');
            arrayList.add(this.url.substring(i, delimiterOffset2));
            indexOf = delimiterOffset2;
        }
        return arrayList;
    }

    public List<String> aSP() {
        return this.dXk;
    }

    @Nullable
    public String aSQ() {
        if (this.dXl == null) {
            return null;
        }
        int indexOf = this.url.indexOf(63) + 1;
        return this.url.substring(indexOf, Util.delimiterOffset(this.url, indexOf, this.url.length(), bho.cTF));
    }

    static void b(StringBuilder sb, List<String> list) {
        int size = list.size();
        for (int i = 0; i < size; i += 2) {
            String str = list.get(i);
            String str2 = list.get(i + 1);
            if (i > 0) {
                sb.append('&');
            }
            sb.append(str);
            if (str2 != null) {
                sb.append('=');
                sb.append(str2);
            }
        }
    }

    static List<String> ol(String str) {
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (i <= str.length()) {
            int indexOf = str.indexOf(38, i);
            if (indexOf == -1) {
                indexOf = str.length();
            }
            int indexOf2 = str.indexOf(61, i);
            if (indexOf2 == -1 || indexOf2 > indexOf) {
                arrayList.add(str.substring(i, indexOf));
                arrayList.add(null);
            } else {
                arrayList.add(str.substring(i, indexOf2));
                arrayList.add(str.substring(indexOf2 + 1, indexOf));
            }
            i = indexOf + 1;
        }
        return arrayList;
    }

    @Nullable
    public String aSR() {
        if (this.dXl == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        b(sb, this.dXl);
        return sb.toString();
    }

    public int aSS() {
        if (this.dXl != null) {
            return this.dXl.size() / 2;
        }
        return 0;
    }

    @Nullable
    public String om(String str) {
        if (this.dXl == null) {
            return null;
        }
        int size = this.dXl.size();
        for (int i = 0; i < size; i += 2) {
            if (str.equals(this.dXl.get(i))) {
                return this.dXl.get(i + 1);
            }
        }
        return null;
    }

    public Set<String> aST() {
        if (this.dXl == null) {
            return Collections.emptySet();
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        int size = this.dXl.size();
        for (int i = 0; i < size; i += 2) {
            linkedHashSet.add(this.dXl.get(i));
        }
        return Collections.unmodifiableSet(linkedHashSet);
    }

    public List<String> on(String str) {
        if (this.dXl == null) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        int size = this.dXl.size();
        for (int i = 0; i < size; i += 2) {
            if (str.equals(this.dXl.get(i))) {
                arrayList.add(this.dXl.get(i + 1));
            }
        }
        return Collections.unmodifiableList(arrayList);
    }

    public String sk(int i) {
        if (this.dXl == null) {
            throw new IndexOutOfBoundsException();
        }
        return this.dXl.get(i * 2);
    }

    public String sl(int i) {
        if (this.dXl == null) {
            throw new IndexOutOfBoundsException();
        }
        return this.dXl.get((i * 2) + 1);
    }

    @Nullable
    public String aSU() {
        if (this.fragment == null) {
            return null;
        }
        return this.url.substring(this.url.indexOf(35) + 1);
    }

    @Nullable
    public String aSV() {
        return this.fragment;
    }

    public String aSW() {
        return op("/...").ot("").ov("").aTb().toString();
    }

    @Nullable
    public v oo(String str) {
        a op = op(str);
        if (op != null) {
            return op.aTb();
        }
        return null;
    }

    public a aSX() {
        a aVar = new a();
        aVar.dTT = this.dTT;
        aVar.dXm = aSG();
        aVar.dXn = aSI();
        aVar.aQB = this.aQB;
        aVar.port = this.port != ok(this.dTT) ? this.port : -1;
        aVar.dXo.clear();
        aVar.dXo.addAll(aSO());
        aVar.oE(aSQ());
        aVar.dXq = aSU();
        return aVar;
    }

    @Nullable
    public a op(String str) {
        try {
            return new a().c(this, str);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }

    @Nullable
    public static v oq(String str) {
        try {
            return or(str);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }

    public static v or(String str) {
        return new a().c(null, str).aTb();
    }

    @Nullable
    public static v h(URL url) {
        return oq(url.toString());
    }

    @Nullable
    public static v b(URI uri) {
        return oq(uri.toString());
    }

    public boolean equals(@Nullable Object obj) {
        return (obj instanceof v) && ((v) obj).url.equals(this.url);
    }

    public int hashCode() {
        return this.url.hashCode();
    }

    public String toString() {
        return this.url;
    }

    @Nullable
    public String aSY() {
        if (Util.verifyAsIpAddress(this.aQB)) {
            return null;
        }
        return PublicSuffixDatabase.get().getEffectiveTldPlusOne(this.aQB);
    }

    /* compiled from: HttpUrl.java */
    public static final class a {
        static final String dXr = "Invalid URL host";

        @Nullable
        String aQB;

        @Nullable
        String dTT;

        @Nullable
        List<String> dXp;

        @Nullable
        String dXq;
        String dXm = "";
        String dXn = "";
        int port = -1;
        final List<String> dXo = new ArrayList();

        public a() {
            this.dXo.add("");
        }

        public a os(String str) {
            if (str == null) {
                throw new NullPointerException("scheme == null");
            }
            if (str.equalsIgnoreCase(SonicSession.OFFLINE_MODE_HTTP)) {
                this.dTT = SonicSession.OFFLINE_MODE_HTTP;
            } else if (str.equalsIgnoreCase(com.alipay.sdk.cons.b.a)) {
                this.dTT = com.alipay.sdk.cons.b.a;
            } else {
                throw new IllegalArgumentException("unexpected scheme: " + str);
            }
            return this;
        }

        public a ot(String str) {
            if (str == null) {
                throw new NullPointerException("username == null");
            }
            this.dXm = v.a(str, " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
            return this;
        }

        public a ou(String str) {
            if (str == null) {
                throw new NullPointerException("encodedUsername == null");
            }
            this.dXm = v.a(str, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true);
            return this;
        }

        public a ov(String str) {
            if (str == null) {
                throw new NullPointerException("password == null");
            }
            this.dXn = v.a(str, " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
            return this;
        }

        public a ow(String str) {
            if (str == null) {
                throw new NullPointerException("encodedPassword == null");
            }
            this.dXn = v.a(str, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true);
            return this;
        }

        public a ox(String str) {
            if (str == null) {
                throw new NullPointerException("host == null");
            }
            String w = w(str, 0, str.length());
            if (w == null) {
                throw new IllegalArgumentException("unexpected host: " + str);
            }
            this.aQB = w;
            return this;
        }

        public a sm(int i) {
            if (i <= 0 || i > 65535) {
                throw new IllegalArgumentException("unexpected port: " + i);
            }
            this.port = i;
            return this;
        }

        int aSZ() {
            return this.port != -1 ? this.port : v.ok(this.dTT);
        }

        public a oy(String str) {
            if (str == null) {
                throw new NullPointerException("pathSegment == null");
            }
            a(str, 0, str.length(), false, false);
            return this;
        }

        public a oz(String str) {
            if (str == null) {
                throw new NullPointerException("pathSegments == null");
            }
            return v(str, false);
        }

        public a oA(String str) {
            if (str == null) {
                throw new NullPointerException("encodedPathSegment == null");
            }
            a(str, 0, str.length(), false, true);
            return this;
        }

        public a oB(String str) {
            if (str == null) {
                throw new NullPointerException("encodedPathSegments == null");
            }
            return v(str, true);
        }

        private a v(String str, boolean z) {
            int i = 0;
            do {
                int delimiterOffset = Util.delimiterOffset(str, i, str.length(), "/\\");
                a(str, i, delimiterOffset, delimiterOffset < str.length(), z);
                i = delimiterOffset + 1;
            } while (i <= str.length());
            return this;
        }

        public a D(int i, String str) {
            if (str == null) {
                throw new NullPointerException("pathSegment == null");
            }
            String a = v.a(str, 0, str.length(), v.dXb, false, false, false, true, null);
            if (oK(a) || oL(a)) {
                throw new IllegalArgumentException("unexpected path segment: " + str);
            }
            this.dXo.set(i, a);
            return this;
        }

        public a E(int i, String str) {
            if (str == null) {
                throw new NullPointerException("encodedPathSegment == null");
            }
            String a = v.a(str, 0, str.length(), v.dXb, true, false, false, true, null);
            this.dXo.set(i, a);
            if (!oK(a) && !oL(a)) {
                return this;
            }
            throw new IllegalArgumentException("unexpected path segment: " + str);
        }

        public a sn(int i) {
            this.dXo.remove(i);
            if (this.dXo.isEmpty()) {
                this.dXo.add("");
            }
            return this;
        }

        public a oC(String str) {
            if (str == null) {
                throw new NullPointerException("encodedPath == null");
            }
            if (!str.startsWith(atp.bKk)) {
                throw new IllegalArgumentException("unexpected encodedPath: " + str);
            }
            s(str, 0, str.length());
            return this;
        }

        public a oD(@Nullable String str) {
            this.dXp = str != null ? v.ol(v.a(str, v.dXd, false, false, true, true)) : null;
            return this;
        }

        public a oE(@Nullable String str) {
            this.dXp = str != null ? v.ol(v.a(str, v.dXd, true, false, true, true)) : null;
            return this;
        }

        public a aJ(String str, @Nullable String str2) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (this.dXp == null) {
                this.dXp = new ArrayList();
            }
            this.dXp.add(v.a(str, v.dXf, false, false, true, true));
            this.dXp.add(str2 != null ? v.a(str2, v.dXf, false, false, true, true) : null);
            return this;
        }

        public a aK(String str, @Nullable String str2) {
            if (str == null) {
                throw new NullPointerException("encodedName == null");
            }
            if (this.dXp == null) {
                this.dXp = new ArrayList();
            }
            this.dXp.add(v.a(str, v.dXe, true, false, true, true));
            this.dXp.add(str2 != null ? v.a(str2, v.dXe, true, false, true, true) : null);
            return this;
        }

        public a aL(String str, @Nullable String str2) {
            oF(str);
            aJ(str, str2);
            return this;
        }

        public a aM(String str, @Nullable String str2) {
            oG(str);
            aK(str, str2);
            return this;
        }

        public a oF(String str) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (this.dXp == null) {
                return this;
            }
            oH(v.a(str, v.dXf, false, false, true, true));
            return this;
        }

        public a oG(String str) {
            if (str == null) {
                throw new NullPointerException("encodedName == null");
            }
            if (this.dXp == null) {
                return this;
            }
            oH(v.a(str, v.dXe, true, false, true, true));
            return this;
        }

        private void oH(String str) {
            for (int size = this.dXp.size() - 2; size >= 0; size -= 2) {
                if (str.equals(this.dXp.get(size))) {
                    this.dXp.remove(size + 1);
                    this.dXp.remove(size);
                    if (this.dXp.isEmpty()) {
                        this.dXp = null;
                        return;
                    }
                }
            }
        }

        public a oI(@Nullable String str) {
            this.dXq = str != null ? v.a(str, "", false, false, false, false) : null;
            return this;
        }

        public a oJ(@Nullable String str) {
            this.dXq = str != null ? v.a(str, "", true, false, false, false) : null;
            return this;
        }

        a aTa() {
            int size = this.dXo.size();
            for (int i = 0; i < size; i++) {
                this.dXo.set(i, v.a(this.dXo.get(i), v.dXc, true, true, false, true));
            }
            if (this.dXp != null) {
                int size2 = this.dXp.size();
                for (int i2 = 0; i2 < size2; i2++) {
                    String str = this.dXp.get(i2);
                    if (str != null) {
                        this.dXp.set(i2, v.a(str, v.dXg, true, true, true, true));
                    }
                }
            }
            if (this.dXq != null) {
                this.dXq = v.a(this.dXq, v.dXj, true, true, false, false);
            }
            return this;
        }

        public v aTb() {
            if (this.dTT == null) {
                throw new IllegalStateException("scheme == null");
            }
            if (this.aQB == null) {
                throw new IllegalStateException("host == null");
            }
            return new v(this);
        }

        public String toString() {
            StringBuilder sb = new StringBuilder();
            sb.append(this.dTT);
            sb.append(atp.bKl);
            if (!this.dXm.isEmpty() || !this.dXn.isEmpty()) {
                sb.append(this.dXm);
                if (!this.dXn.isEmpty()) {
                    sb.append(':');
                    sb.append(this.dXn);
                }
                sb.append('@');
            }
            if (this.aQB.indexOf(58) != -1) {
                sb.append('[');
                sb.append(this.aQB);
                sb.append(']');
            } else {
                sb.append(this.aQB);
            }
            int aSZ = aSZ();
            if (aSZ != v.ok(this.dTT)) {
                sb.append(':');
                sb.append(aSZ);
            }
            v.a(sb, this.dXo);
            if (this.dXp != null) {
                sb.append('?');
                v.b(sb, this.dXp);
            }
            if (this.dXq != null) {
                sb.append(bho.cTF);
                sb.append(this.dXq);
            }
            return sb.toString();
        }

        a c(@Nullable v vVar, String str) {
            int delimiterOffset;
            int i;
            int skipLeadingAsciiWhitespace = Util.skipLeadingAsciiWhitespace(str, 0, str.length());
            int skipTrailingAsciiWhitespace = Util.skipTrailingAsciiWhitespace(str, skipLeadingAsciiWhitespace, str.length());
            int t = t(str, skipLeadingAsciiWhitespace, skipTrailingAsciiWhitespace);
            if (t != -1) {
                if (str.regionMatches(true, skipLeadingAsciiWhitespace, "https:", 0, 6)) {
                    this.dTT = com.alipay.sdk.cons.b.a;
                    skipLeadingAsciiWhitespace += "https:".length();
                } else if (str.regionMatches(true, skipLeadingAsciiWhitespace, "http:", 0, 5)) {
                    this.dTT = SonicSession.OFFLINE_MODE_HTTP;
                    skipLeadingAsciiWhitespace += "http:".length();
                } else {
                    throw new IllegalArgumentException("Expected URL scheme 'http' or 'https' but was '" + str.substring(0, t) + "'");
                }
            } else if (vVar != null) {
                this.dTT = vVar.dTT;
            } else {
                throw new IllegalArgumentException("Expected URL scheme 'http' or 'https' but no colon was found");
            }
            int u = u(str, skipLeadingAsciiWhitespace, skipTrailingAsciiWhitespace);
            char c = bho.cTF;
            if (u >= 2 || vVar == null || !vVar.dTT.equals(this.dTT)) {
                int i2 = skipLeadingAsciiWhitespace + u;
                boolean z = false;
                boolean z2 = false;
                while (true) {
                    delimiterOffset = Util.delimiterOffset(str, i2, skipTrailingAsciiWhitespace, "@/\\?#");
                    char charAt = delimiterOffset != skipTrailingAsciiWhitespace ? str.charAt(delimiterOffset) : (char) 65535;
                    if (charAt != 65535 && charAt != c && charAt != '/' && charAt != '\\') {
                        switch (charAt) {
                            case '?':
                                break;
                            case '@':
                                if (!z) {
                                    int delimiterOffset2 = Util.delimiterOffset(str, i2, delimiterOffset, ':');
                                    i = delimiterOffset;
                                    String a = v.a(str, i2, delimiterOffset2, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null);
                                    if (z2) {
                                        a = this.dXm + "%40" + a;
                                    }
                                    this.dXm = a;
                                    if (delimiterOffset2 != i) {
                                        this.dXn = v.a(str, delimiterOffset2 + 1, i, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null);
                                        z = true;
                                    }
                                    z2 = true;
                                } else {
                                    i = delimiterOffset;
                                    this.dXn += "%40" + v.a(str, i2, i, " \"':;<=>@[]^`{}|/\\?#", true, false, false, true, null);
                                }
                                i2 = i + 1;
                                continue;
                                c = bho.cTF;
                            default:
                                c = bho.cTF;
                        }
                    }
                }
                int v = v(str, i2, delimiterOffset);
                int i3 = v + 1;
                if (i3 < delimiterOffset) {
                    this.aQB = w(str, i2, v);
                    this.port = x(str, i3, delimiterOffset);
                    if (this.port == -1) {
                        throw new IllegalArgumentException("Invalid URL port: \"" + str.substring(i3, delimiterOffset) + kotlin.text.aa.dRP);
                    }
                } else {
                    this.aQB = w(str, i2, v);
                    this.port = v.ok(this.dTT);
                }
                if (this.aQB == null) {
                    throw new IllegalArgumentException("Invalid URL host: \"" + str.substring(i2, v) + kotlin.text.aa.dRP);
                }
                skipLeadingAsciiWhitespace = delimiterOffset;
            } else {
                this.dXm = vVar.aSG();
                this.dXn = vVar.aSI();
                this.aQB = vVar.aQB;
                this.port = vVar.port;
                this.dXo.clear();
                this.dXo.addAll(vVar.aSO());
                if (skipLeadingAsciiWhitespace == skipTrailingAsciiWhitespace || str.charAt(skipLeadingAsciiWhitespace) == '#') {
                    oE(vVar.aSQ());
                }
            }
            int delimiterOffset3 = Util.delimiterOffset(str, skipLeadingAsciiWhitespace, skipTrailingAsciiWhitespace, "?#");
            s(str, skipLeadingAsciiWhitespace, delimiterOffset3);
            if (delimiterOffset3 < skipTrailingAsciiWhitespace && str.charAt(delimiterOffset3) == '?') {
                int delimiterOffset4 = Util.delimiterOffset(str, delimiterOffset3, skipTrailingAsciiWhitespace, bho.cTF);
                this.dXp = v.ol(v.a(str, delimiterOffset3 + 1, delimiterOffset4, v.dXd, true, false, true, true, null));
                delimiterOffset3 = delimiterOffset4;
            }
            if (delimiterOffset3 < skipTrailingAsciiWhitespace && str.charAt(delimiterOffset3) == '#') {
                this.dXq = v.a(str, 1 + delimiterOffset3, skipTrailingAsciiWhitespace, "", true, false, false, false, null);
            }
            return this;
        }

        private void s(String str, int i, int i2) {
            if (i == i2) {
                return;
            }
            char charAt = str.charAt(i);
            if (charAt == '/' || charAt == '\\') {
                this.dXo.clear();
                this.dXo.add("");
                i++;
            } else {
                this.dXo.set(this.dXo.size() - 1, "");
            }
            while (true) {
                int i3 = i;
                if (i3 >= i2) {
                    return;
                }
                i = Util.delimiterOffset(str, i3, i2, "/\\");
                boolean z = i < i2;
                a(str, i3, i, z, true);
                if (z) {
                    i++;
                }
            }
        }

        private void a(String str, int i, int i2, boolean z, boolean z2) {
            String a = v.a(str, i, i2, v.dXb, z2, false, false, true, null);
            if (oK(a)) {
                return;
            }
            if (oL(a)) {
                aTc();
                return;
            }
            if (this.dXo.get(this.dXo.size() - 1).isEmpty()) {
                this.dXo.set(this.dXo.size() - 1, a);
            } else {
                this.dXo.add(a);
            }
            if (z) {
                this.dXo.add("");
            }
        }

        private boolean oK(String str) {
            return str.equals(".") || str.equalsIgnoreCase("%2e");
        }

        private boolean oL(String str) {
            return str.equals("..") || str.equalsIgnoreCase("%2e.") || str.equalsIgnoreCase(".%2e") || str.equalsIgnoreCase("%2e%2e");
        }

        private void aTc() {
            if (this.dXo.remove(this.dXo.size() - 1).isEmpty() && !this.dXo.isEmpty()) {
                this.dXo.set(this.dXo.size() - 1, "");
            } else {
                this.dXo.add("");
            }
        }

        private static int t(String str, int i, int i2) {
            if (i2 - i < 2) {
                return -1;
            }
            char charAt = str.charAt(i);
            if ((charAt < 'a' || charAt > 'z') && (charAt < 'A' || charAt > 'Z')) {
                return -1;
            }
            while (true) {
                i++;
                if (i >= i2) {
                    return -1;
                }
                char charAt2 = str.charAt(i);
                if (charAt2 < 'a' || charAt2 > 'z') {
                    if (charAt2 < 'A' || charAt2 > 'Z') {
                        if (charAt2 < '0' || charAt2 > '9') {
                            if (charAt2 != '+' && charAt2 != '-' && charAt2 != '.') {
                                if (charAt2 == ':') {
                                    return i;
                                }
                                return -1;
                            }
                        }
                    }
                }
            }
        }

        private static int u(String str, int i, int i2) {
            int i3 = 0;
            while (i < i2) {
                char charAt = str.charAt(i);
                if (charAt != '\\' && charAt != '/') {
                    break;
                }
                i3++;
                i++;
            }
            return i3;
        }

        private static int v(String str, int i, int i2) {
            while (i < i2) {
                char charAt = str.charAt(i);
                if (charAt == ':') {
                    return i;
                }
                if (charAt == '[') {
                    do {
                        i++;
                        if (i < i2) {
                        }
                    } while (str.charAt(i) != ']');
                }
                i++;
            }
            return i2;
        }

        private static String w(String str, int i, int i2) {
            return Util.canonicalizeHost(v.c(str, i, i2, false));
        }

        private static int x(String str, int i, int i2) {
            try {
                int parseInt = Integer.parseInt(v.a(str, i, i2, "", false, false, false, true, null));
                if (parseInt <= 0 || parseInt > 65535) {
                    return -1;
                }
                return parseInt;
            } catch (NumberFormatException unused) {
                return -1;
            }
        }
    }

    static String u(String str, boolean z) {
        return c(str, 0, str.length(), z);
    }

    private List<String> d(List<String> list, boolean z) {
        int size = list.size();
        ArrayList arrayList = new ArrayList(size);
        for (int i = 0; i < size; i++) {
            String str = list.get(i);
            arrayList.add(str != null ? u(str, z) : null);
        }
        return Collections.unmodifiableList(arrayList);
    }

    static String c(String str, int i, int i2, boolean z) {
        for (int i3 = i; i3 < i2; i3++) {
            char charAt = str.charAt(i3);
            if (charAt == '%' || (charAt == '+' && z)) {
                cdf cdfVar = new cdf();
                cdfVar.z(str, i, i3);
                a(cdfVar, str, i3, i2, z);
                return cdfVar.aUi();
            }
        }
        return str.substring(i, i2);
    }

    static void a(cdf cdfVar, String str, int i, int i2, boolean z) {
        int i3;
        while (i < i2) {
            int codePointAt = str.codePointAt(i);
            if (codePointAt == 37 && (i3 = i + 2) < i2) {
                int decodeHexDigit = Util.decodeHexDigit(str.charAt(i + 1));
                int decodeHexDigit2 = Util.decodeHexDigit(str.charAt(i3));
                if (decodeHexDigit != -1 && decodeHexDigit2 != -1) {
                    cdfVar.sC((decodeHexDigit << 4) + decodeHexDigit2);
                    i = i3;
                }
                cdfVar.sD(codePointAt);
            } else {
                if (codePointAt == 43 && z) {
                    cdfVar.sC(32);
                }
                cdfVar.sD(codePointAt);
            }
            i += Character.charCount(codePointAt);
        }
    }

    static boolean r(String str, int i, int i2) {
        int i3 = i + 2;
        return i3 < i2 && str.charAt(i) == '%' && Util.decodeHexDigit(str.charAt(i + 1)) != -1 && Util.decodeHexDigit(str.charAt(i3)) != -1;
    }

    static String a(String str, int i, int i2, String str2, boolean z, boolean z2, boolean z3, boolean z4, Charset charset) {
        int i3 = i;
        while (i3 < i2) {
            int codePointAt = str.codePointAt(i3);
            if (codePointAt >= 32 && codePointAt != 127 && (codePointAt < 128 || !z4)) {
                if (str2.indexOf(codePointAt) == -1 && ((codePointAt != 37 || (z && (!z2 || r(str, i3, i2)))) && (codePointAt != 43 || !z3))) {
                    i3 += Character.charCount(codePointAt);
                }
            }
            cdf cdfVar = new cdf();
            cdfVar.z(str, i, i3);
            a(cdfVar, str, i3, i2, str2, z, z2, z3, z4, charset);
            return cdfVar.aUi();
        }
        return str.substring(i, i2);
    }

    static void a(cdf cdfVar, String str, int i, int i2, String str2, boolean z, boolean z2, boolean z3, boolean z4, Charset charset) {
        cdf cdfVar2 = null;
        while (i < i2) {
            int codePointAt = str.codePointAt(i);
            if (!z || (codePointAt != 9 && codePointAt != 10 && codePointAt != 12 && codePointAt != 13)) {
                if (codePointAt == 43 && z3) {
                    cdfVar.oW(z ? ckn.ANY_NON_NULL_MARKER : "%2B");
                } else if (codePointAt < 32 || codePointAt == 127 || ((codePointAt >= 128 && z4) || str2.indexOf(codePointAt) != -1 || (codePointAt == 37 && (!z || (z2 && !r(str, i, i2)))))) {
                    if (cdfVar2 == null) {
                        cdfVar2 = new cdf();
                    }
                    if (charset == null || charset.equals(Util.UTF_8)) {
                        cdfVar2.sD(codePointAt);
                    } else {
                        cdfVar2.b(str, i, Character.charCount(codePointAt) + i, charset);
                    }
                    while (!cdfVar2.aUa()) {
                        int readByte = cdfVar2.readByte() & com.liulishuo.filedownloader.model.b.bAr;
                        cdfVar.sC(37);
                        cdfVar.sC(HEX_DIGITS[(readByte >> 4) & 15]);
                        cdfVar.sC(HEX_DIGITS[readByte & 15]);
                    }
                } else {
                    cdfVar.sD(codePointAt);
                }
            }
            i += Character.charCount(codePointAt);
        }
    }

    static String a(String str, String str2, boolean z, boolean z2, boolean z3, boolean z4, Charset charset) {
        return a(str, 0, str.length(), str2, z, z2, z3, z4, charset);
    }

    static String a(String str, String str2, boolean z, boolean z2, boolean z3, boolean z4) {
        return a(str, 0, str.length(), str2, z, z2, z3, z4, null);
    }
}
