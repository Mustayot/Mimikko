package okhttp3.internal.http;

import def.ckn;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.h;
import okhttp3.internal.Util;
import okhttp3.m;
import okhttp3.n;
import okhttp3.u;
import okhttp3.v;

/* loaded from: classes2.dex */
public final class HttpHeaders {
    private static final Pattern PARAMETER = Pattern.compile(" +([^ \"=]*)=(:?\"([^\"]*)\"|([^ \"=]*)) *(:?,|$)");
    private static final String QUOTED_STRING = "\"([^\"]*)\"";
    private static final String TOKEN = "([^ \"=]*)";

    private HttpHeaders() {
    }

    public static long contentLength(ad adVar) {
        return contentLength(adVar.headers());
    }

    public static long contentLength(u uVar) {
        return stringToLong(uVar.get("Content-Length"));
    }

    private static long stringToLong(String str) {
        if (str == null) {
            return -1L;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException unused) {
            return -1L;
        }
    }

    public static boolean varyMatches(ad adVar, u uVar, ab abVar) {
        for (String str : varyFields(adVar)) {
            if (!Util.equal(uVar.og(str), abVar.oP(str))) {
                return false;
            }
        }
        return true;
    }

    public static boolean hasVaryAll(ad adVar) {
        return hasVaryAll(adVar.headers());
    }

    public static boolean hasVaryAll(u uVar) {
        return varyFields(uVar).contains(ckn.ANY_MARKER);
    }

    private static Set<String> varyFields(ad adVar) {
        return varyFields(adVar.headers());
    }

    public static Set<String> varyFields(u uVar) {
        Set<String> emptySet = Collections.emptySet();
        int size = uVar.size();
        Set<String> set = emptySet;
        for (int i = 0; i < size; i++) {
            if ("Vary".equalsIgnoreCase(uVar.sh(i))) {
                String sj = uVar.sj(i);
                if (set.isEmpty()) {
                    set = new TreeSet<>((Comparator<? super String>) String.CASE_INSENSITIVE_ORDER);
                }
                for (String str : sj.split(",")) {
                    set.add(str.trim());
                }
            }
        }
        return set;
    }

    public static u varyHeaders(ad adVar) {
        return varyHeaders(adVar.aTM().request().headers(), adVar.headers());
    }

    public static u varyHeaders(u uVar, u uVar2) {
        Set<String> varyFields = varyFields(uVar2);
        if (varyFields.isEmpty()) {
            return new u.a().aSD();
        }
        u.a aVar = new u.a();
        int size = uVar.size();
        for (int i = 0; i < size; i++) {
            String sh = uVar.sh(i);
            if (varyFields.contains(sh)) {
                aVar.aF(sh, uVar.sj(i));
            }
        }
        return aVar.aSD();
    }

    public static List<h> parseChallenges(u uVar, String str) {
        ArrayList arrayList = new ArrayList();
        for (String str2 : uVar.og(str)) {
            int indexOf = str2.indexOf(32);
            if (indexOf != -1) {
                String substring = str2.substring(0, indexOf);
                Matcher matcher = PARAMETER.matcher(str2);
                String str3 = null;
                String str4 = null;
                while (matcher.find(indexOf)) {
                    if (str2.regionMatches(true, matcher.start(1), "realm", 0, 5)) {
                        str3 = matcher.group(3);
                    } else if (str2.regionMatches(true, matcher.start(1), "charset", 0, 7)) {
                        str4 = matcher.group(3);
                    }
                    if (str3 != null && str4 != null) {
                        break;
                    }
                    indexOf = matcher.end();
                }
                if (str3 != null) {
                    h hVar = new h(substring, str3);
                    if (str4 != null) {
                        if (str4.equalsIgnoreCase("UTF-8")) {
                            hVar = hVar.a(Util.UTF_8);
                        }
                    }
                    arrayList.add(hVar);
                }
            }
        }
        return arrayList;
    }

    public static void receiveHeaders(n nVar, v vVar, u uVar) {
        if (nVar == n.dWF) {
            return;
        }
        List<m> a = m.a(vVar, uVar);
        if (a.isEmpty()) {
            return;
        }
        nVar.a(vVar, a);
    }

    public static boolean hasBody(ad adVar) {
        if (adVar.request().method().equals("HEAD")) {
            return false;
        }
        int code = adVar.code();
        return (((code >= 100 && code < 200) || code == 204 || code == 304) && contentLength(adVar) == -1 && !"chunked".equalsIgnoreCase(adVar.oO("Transfer-Encoding"))) ? false : true;
    }

    public static int skipUntil(String str, int i, String str2) {
        while (i < str.length() && str2.indexOf(str.charAt(i)) == -1) {
            i++;
        }
        return i;
    }

    public static int skipWhitespace(String str, int i) {
        char charAt;
        while (i < str.length() && ((charAt = str.charAt(i)) == ' ' || charAt == '\t')) {
            i++;
        }
        return i;
    }

    public static int parseSeconds(String str, int i) {
        try {
            long parseLong = Long.parseLong(str);
            if (parseLong > 2147483647L) {
                return Integer.MAX_VALUE;
            }
            if (parseLong < 0) {
                return 0;
            }
            return (int) parseLong;
        } catch (NumberFormatException unused) {
            return i;
        }
    }
}
