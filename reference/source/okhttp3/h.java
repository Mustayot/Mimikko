package okhttp3;

import java.nio.charset.Charset;
import javax.annotation.Nullable;
import okhttp3.internal.Util;

/* compiled from: Challenge.java */
/* loaded from: classes.dex */
public final class h {
    private final Charset awa;
    private final String dTT;
    private final String dTU;

    public h(String str, String str2) {
        this(str, str2, Util.ISO_8859_1);
    }

    private h(String str, String str2, Charset charset) {
        if (str == null) {
            throw new NullPointerException("scheme == null");
        }
        if (str2 == null) {
            throw new NullPointerException("realm == null");
        }
        if (charset == null) {
            throw new NullPointerException("charset == null");
        }
        this.dTT = str;
        this.dTU = str2;
        this.awa = charset;
    }

    public h a(Charset charset) {
        return new h(this.dTT, this.dTU, charset);
    }

    public String aRQ() {
        return this.dTT;
    }

    public String aRR() {
        return this.dTU;
    }

    public Charset charset() {
        return this.awa;
    }

    public boolean equals(@Nullable Object obj) {
        if (obj instanceof h) {
            h hVar = (h) obj;
            if (hVar.dTT.equals(this.dTT) && hVar.dTU.equals(this.dTU) && hVar.awa.equals(this.awa)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((899 + this.dTU.hashCode()) * 31) + this.dTT.hashCode()) * 31) + this.awa.hashCode();
    }

    public String toString() {
        return this.dTT + " realm=\"" + this.dTU + "\" charset=\"" + this.awa + "\"";
    }
}
