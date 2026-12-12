package okhttp3;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.tencent.sonic.sdk.SonicSessionConnection;
import def.atp;
import def.bzw;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.annotation.Nullable;
import okhttp3.internal.Util;
import okhttp3.internal.http.HttpDate;
import okhttp3.internal.publicsuffix.PublicSuffixDatabase;

/* compiled from: Cookie.java */
/* loaded from: classes.dex */
public final class m {
    private static final Pattern dWv = Pattern.compile("(\\d{2,4})[^\\d]*");
    private static final Pattern dWw = Pattern.compile("(?i)(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec).*");
    private static final Pattern dWx = Pattern.compile("(\\d{1,2})[^\\d]*");
    private static final Pattern dWy = Pattern.compile("(\\d{1,2}):(\\d{1,2}):(\\d{1,2})[^\\d]*");
    private final String dWA;
    private final boolean dWB;
    private final boolean dWC;
    private final boolean dWD;
    private final boolean dWE;
    private final long dWz;
    private final String name;
    private final String path;
    private final String value;

    private m(String str, String str2, long j, String str3, String str4, boolean z, boolean z2, boolean z3, boolean z4) {
        this.name = str;
        this.value = str2;
        this.dWz = j;
        this.dWA = str3;
        this.path = str4;
        this.dWB = z;
        this.dWC = z2;
        this.dWE = z3;
        this.dWD = z4;
    }

    m(a aVar) {
        if (aVar.name == null) {
            throw new NullPointerException("builder.name == null");
        }
        if (aVar.value == null) {
            throw new NullPointerException("builder.value == null");
        }
        if (aVar.dWA == null) {
            throw new NullPointerException("builder.domain == null");
        }
        this.name = aVar.name;
        this.value = aVar.value;
        this.dWz = aVar.dWz;
        this.dWA = aVar.dWA;
        this.path = aVar.path;
        this.dWB = aVar.dWB;
        this.dWC = aVar.dWC;
        this.dWD = aVar.dWD;
        this.dWE = aVar.dWE;
    }

    public String name() {
        return this.name;
    }

    public String value() {
        return this.value;
    }

    public boolean aSb() {
        return this.dWD;
    }

    public long aSc() {
        return this.dWz;
    }

    public boolean aSd() {
        return this.dWE;
    }

    public String aSe() {
        return this.dWA;
    }

    public String path() {
        return this.path;
    }

    public boolean aSf() {
        return this.dWC;
    }

    public boolean aSg() {
        return this.dWB;
    }

    public boolean b(v vVar) {
        boolean domainMatch;
        if (this.dWE) {
            domainMatch = vVar.aSK().equals(this.dWA);
        } else {
            domainMatch = domainMatch(vVar.aSK(), this.dWA);
        }
        if (domainMatch && a(vVar, this.path)) {
            return !this.dWB || vVar.aRv();
        }
        return false;
    }

    private static boolean domainMatch(String str, String str2) {
        if (str.equals(str2)) {
            return true;
        }
        return str.endsWith(str2) && str.charAt((str.length() - str2.length()) - 1) == '.' && !Util.verifyAsIpAddress(str);
    }

    private static boolean a(v vVar, String str) {
        String aSN = vVar.aSN();
        if (aSN.equals(str)) {
            return true;
        }
        if (aSN.startsWith(str)) {
            return str.endsWith(atp.bKk) || aSN.charAt(str.length()) == '/';
        }
        return false;
    }

    @Nullable
    public static m b(v vVar, String str) {
        return a(System.currentTimeMillis(), vVar, str);
    }

    /* JADX WARN: Removed duplicated region for block: B:55:0x00f7  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0135  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x013a  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x00fa  */
    @Nullable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static m a(long j, v vVar, String str) {
        long j2;
        String aSK;
        m mVar;
        String str2;
        String str3;
        String substring;
        int length = str.length();
        char c = ';';
        int delimiterOffset = Util.delimiterOffset(str, 0, length, ';');
        char c2 = '=';
        int delimiterOffset2 = Util.delimiterOffset(str, 0, delimiterOffset, '=');
        if (delimiterOffset2 == delimiterOffset) {
            return null;
        }
        String trimSubstring = Util.trimSubstring(str, 0, delimiterOffset2);
        if (trimSubstring.isEmpty() || Util.indexOfControlOrNonAscii(trimSubstring) != -1) {
            return null;
        }
        String trimSubstring2 = Util.trimSubstring(str, delimiterOffset2 + 1, delimiterOffset);
        if (Util.indexOfControlOrNonAscii(trimSubstring2) != -1) {
            return null;
        }
        int i = delimiterOffset + 1;
        String str4 = null;
        String str5 = null;
        long j3 = -1;
        long j4 = 253402300799999L;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = true;
        boolean z4 = false;
        while (i < length) {
            int delimiterOffset3 = Util.delimiterOffset(str, i, length, c);
            int delimiterOffset4 = Util.delimiterOffset(str, i, delimiterOffset3, c2);
            String trimSubstring3 = Util.trimSubstring(str, i, delimiterOffset4);
            String trimSubstring4 = delimiterOffset4 < delimiterOffset3 ? Util.trimSubstring(str, delimiterOffset4 + 1, delimiterOffset3) : "";
            if (trimSubstring3.equalsIgnoreCase("expires")) {
                try {
                    j4 = q(trimSubstring4, 0, trimSubstring4.length());
                } catch (NumberFormatException | IllegalArgumentException unused) {
                }
            } else if (trimSubstring3.equalsIgnoreCase("max-age")) {
                j3 = nX(trimSubstring4);
            } else {
                if (trimSubstring3.equalsIgnoreCase("domain")) {
                    str4 = nY(trimSubstring4);
                    z3 = false;
                } else if (trimSubstring3.equalsIgnoreCase(FileDownloadModel.bzY)) {
                    str5 = trimSubstring4;
                } else if (trimSubstring3.equalsIgnoreCase("secure")) {
                    z = true;
                } else if (trimSubstring3.equalsIgnoreCase("httponly")) {
                    z2 = true;
                }
                i = delimiterOffset3 + 1;
                c = ';';
                c2 = '=';
            }
            z4 = true;
            i = delimiterOffset3 + 1;
            c = ';';
            c2 = '=';
        }
        long j5 = Long.MIN_VALUE;
        if (j3 != Long.MIN_VALUE) {
            if (j3 != -1) {
                j5 = j + (j3 <= 9223372036854775L ? j3 * 1000 : bzw.MAX_VALUE);
                if (j5 < j || j5 > HttpDate.MAX_DATE) {
                    j2 = 253402300799999L;
                }
            } else {
                j2 = j4;
            }
            aSK = vVar.aSK();
            if (str4 != null) {
                str2 = aSK;
                mVar = null;
            } else {
                if (!domainMatch(aSK, str4)) {
                    return null;
                }
                mVar = null;
                str2 = str4;
            }
            if (aSK.length() == str2.length() && PublicSuffixDatabase.get().getEffectiveTldPlusOne(str2) == null) {
                return mVar;
            }
            str3 = str5;
            if (str3 == null && str3.startsWith(atp.bKk)) {
                substring = str3;
            } else {
                String aSN = vVar.aSN();
                int lastIndexOf = aSN.lastIndexOf(47);
                substring = lastIndexOf == 0 ? aSN.substring(0, lastIndexOf) : atp.bKk;
            }
            return new m(trimSubstring, trimSubstring2, j2, str2, substring, z, z2, z3, z4);
        }
        j2 = j5;
        aSK = vVar.aSK();
        if (str4 != null) {
        }
        if (aSK.length() == str2.length()) {
        }
        str3 = str5;
        if (str3 == null) {
        }
        String aSN2 = vVar.aSN();
        int lastIndexOf2 = aSN2.lastIndexOf(47);
        substring = lastIndexOf2 == 0 ? aSN2.substring(0, lastIndexOf2) : atp.bKk;
        return new m(trimSubstring, trimSubstring2, j2, str2, substring, z, z2, z3, z4);
    }

    private static long q(String str, int i, int i2) {
        int b = b(str, i, i2, false);
        Matcher matcher = dWy.matcher(str);
        int i3 = -1;
        int i4 = -1;
        int i5 = -1;
        int i6 = -1;
        int i7 = -1;
        int i8 = -1;
        while (b < i2) {
            int b2 = b(str, b + 1, i2, true);
            matcher.region(b, b2);
            if (i3 == -1 && matcher.usePattern(dWy).matches()) {
                int parseInt = Integer.parseInt(matcher.group(1));
                int parseInt2 = Integer.parseInt(matcher.group(2));
                i8 = Integer.parseInt(matcher.group(3));
                i7 = parseInt2;
                i3 = parseInt;
            } else if (i5 == -1 && matcher.usePattern(dWx).matches()) {
                i5 = Integer.parseInt(matcher.group(1));
            } else if (i6 == -1 && matcher.usePattern(dWw).matches()) {
                i6 = dWw.pattern().indexOf(matcher.group(1).toLowerCase(Locale.US)) / 4;
            } else if (i4 == -1 && matcher.usePattern(dWv).matches()) {
                i4 = Integer.parseInt(matcher.group(1));
            }
            b = b(str, b2 + 1, i2, false);
        }
        if (i4 >= 70 && i4 <= 99) {
            i4 += 1900;
        }
        if (i4 >= 0 && i4 <= 69) {
            i4 += 2000;
        }
        if (i4 < 1601) {
            throw new IllegalArgumentException();
        }
        if (i6 == -1) {
            throw new IllegalArgumentException();
        }
        if (i5 < 1 || i5 > 31) {
            throw new IllegalArgumentException();
        }
        if (i3 < 0 || i3 > 23) {
            throw new IllegalArgumentException();
        }
        if (i7 < 0 || i7 > 59) {
            throw new IllegalArgumentException();
        }
        if (i8 < 0 || i8 > 59) {
            throw new IllegalArgumentException();
        }
        GregorianCalendar gregorianCalendar = new GregorianCalendar(Util.UTC);
        gregorianCalendar.setLenient(false);
        gregorianCalendar.set(1, i4);
        gregorianCalendar.set(2, i6 - 1);
        gregorianCalendar.set(5, i5);
        gregorianCalendar.set(11, i3);
        gregorianCalendar.set(12, i7);
        gregorianCalendar.set(13, i8);
        gregorianCalendar.set(14, 0);
        return gregorianCalendar.getTimeInMillis();
    }

    private static int b(String str, int i, int i2, boolean z) {
        while (i < i2) {
            char charAt = str.charAt(i);
            if (((charAt < ' ' && charAt != '\t') || charAt >= 127 || (charAt >= '0' && charAt <= '9') || ((charAt >= 'a' && charAt <= 'z') || ((charAt >= 'A' && charAt <= 'Z') || charAt == ':'))) == (!z)) {
                return i;
            }
            i++;
        }
        return i2;
    }

    private static long nX(String str) {
        try {
            long parseLong = Long.parseLong(str);
            if (parseLong <= 0) {
                return Long.MIN_VALUE;
            }
            return parseLong;
        } catch (NumberFormatException e) {
            if (str.matches("-?\\d+")) {
                if (str.startsWith("-")) {
                    return Long.MIN_VALUE;
                }
                return bzw.MAX_VALUE;
            }
            throw e;
        }
    }

    private static String nY(String str) {
        if (str.endsWith(".")) {
            throw new IllegalArgumentException();
        }
        if (str.startsWith(".")) {
            str = str.substring(1);
        }
        String canonicalizeHost = Util.canonicalizeHost(str);
        if (canonicalizeHost != null) {
            return canonicalizeHost;
        }
        throw new IllegalArgumentException();
    }

    public static List<m> a(v vVar, u uVar) {
        List<String> og = uVar.og(SonicSessionConnection.HTTP_HEAD_FILED_SET_COOKIE);
        int size = og.size();
        ArrayList arrayList = null;
        for (int i = 0; i < size; i++) {
            m b = b(vVar, og.get(i));
            if (b != null) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(b);
            }
        }
        if (arrayList != null) {
            return Collections.unmodifiableList(arrayList);
        }
        return Collections.emptyList();
    }

    /* compiled from: Cookie.java */
    /* loaded from: classes2.dex */
    public static final class a {
        String dWA;
        boolean dWB;
        boolean dWC;
        boolean dWD;
        boolean dWE;
        String name;
        String value;
        long dWz = HttpDate.MAX_DATE;
        String path = atp.bKk;

        public a nZ(String str) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            if (!str.trim().equals(str)) {
                throw new IllegalArgumentException("name is not trimmed");
            }
            this.name = str;
            return this;
        }

        public a oa(String str) {
            if (str == null) {
                throw new NullPointerException("value == null");
            }
            if (!str.trim().equals(str)) {
                throw new IllegalArgumentException("value is not trimmed");
            }
            this.value = str;
            return this;
        }

        public a dw(long j) {
            if (j <= 0) {
                j = Long.MIN_VALUE;
            }
            if (j > HttpDate.MAX_DATE) {
                j = 253402300799999L;
            }
            this.dWz = j;
            this.dWD = true;
            return this;
        }

        public a ob(String str) {
            return t(str, false);
        }

        public a oc(String str) {
            return t(str, true);
        }

        private a t(String str, boolean z) {
            if (str == null) {
                throw new NullPointerException("domain == null");
            }
            String canonicalizeHost = Util.canonicalizeHost(str);
            if (canonicalizeHost == null) {
                throw new IllegalArgumentException("unexpected domain: " + str);
            }
            this.dWA = canonicalizeHost;
            this.dWE = z;
            return this;
        }

        public a od(String str) {
            if (!str.startsWith(atp.bKk)) {
                throw new IllegalArgumentException("path must start with '/'");
            }
            this.path = str;
            return this;
        }

        public a aSh() {
            this.dWB = true;
            return this;
        }

        public a aSi() {
            this.dWC = true;
            return this;
        }

        public m aSj() {
            return new m(this);
        }
    }

    public String toString() {
        return toString(false);
    }

    String toString(boolean z) {
        StringBuilder sb = new StringBuilder();
        sb.append(this.name);
        sb.append('=');
        sb.append(this.value);
        if (this.dWD) {
            if (this.dWz == Long.MIN_VALUE) {
                sb.append("; max-age=0");
            } else {
                sb.append("; expires=");
                sb.append(HttpDate.format(new Date(this.dWz)));
            }
        }
        if (!this.dWE) {
            sb.append("; domain=");
            if (z) {
                sb.append(".");
            }
            sb.append(this.dWA);
        }
        sb.append("; path=");
        sb.append(this.path);
        if (this.dWB) {
            sb.append("; secure");
        }
        if (this.dWC) {
            sb.append("; httponly");
        }
        return sb.toString();
    }

    public boolean equals(@Nullable Object obj) {
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        return mVar.name.equals(this.name) && mVar.value.equals(this.value) && mVar.dWA.equals(this.dWA) && mVar.path.equals(this.path) && mVar.dWz == this.dWz && mVar.dWB == this.dWB && mVar.dWC == this.dWC && mVar.dWD == this.dWD && mVar.dWE == this.dWE;
    }

    public int hashCode() {
        return ((((((((((((((((527 + this.name.hashCode()) * 31) + this.value.hashCode()) * 31) + this.dWA.hashCode()) * 31) + this.path.hashCode()) * 31) + ((int) (this.dWz ^ (this.dWz >>> 32)))) * 31) + (!this.dWB ? 1 : 0)) * 31) + (!this.dWC ? 1 : 0)) * 31) + (!this.dWD ? 1 : 0)) * 31) + (!this.dWE ? 1 : 0);
    }
}
