package okhttp3;

import def.cdi;
import java.nio.charset.Charset;
import okhttp3.internal.Util;

/* compiled from: Credentials.java */
/* loaded from: classes2.dex */
public final class o {
    private o() {
    }

    public static String aC(String str, String str2) {
        return a(str, str2, Util.ISO_8859_1);
    }

    public static String a(String str, String str2, Charset charset) {
        return "Basic " + cdi.encodeString(str + ":" + str2, charset).base64();
    }
}
