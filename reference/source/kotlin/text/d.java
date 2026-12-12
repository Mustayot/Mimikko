package kotlin.text;

import def.bwx;
import def.bwz;
import def.bzs;
import def.cka;
import java.nio.charset.Charset;

/* compiled from: Charsets.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0010\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0010\u0010\u0003\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\u00048G¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\f\u001a\u00020\u00048G¢\u0006\u0006\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u000e\u001a\u00020\u00048G¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u000bR\u0010\u0010\u0010\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, aMD = {"Lkotlin/text/Charsets;", "", "()V", "ISO_8859_1", "Ljava/nio/charset/Charset;", "US_ASCII", "UTF_16", "UTF_16BE", "UTF_16LE", "UTF_32", "UTF32", "()Ljava/nio/charset/Charset;", "UTF_32BE", "UTF32_BE", "UTF_32LE", "UTF32_LE", "UTF_8", "utf_32", "utf_32be", "utf_32le", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public final class d {

    @bwx
    @cka
    public static final Charset ISO_8859_1;

    @bwx
    @cka
    public static final Charset US_ASCII;

    @bwx
    @cka
    public static final Charset UTF_16;

    @bwx
    @cka
    public static final Charset UTF_16BE;

    @bwx
    @cka
    public static final Charset UTF_16LE;

    @bwx
    @cka
    public static final Charset UTF_8;
    private static Charset dRs;
    private static Charset dRt;
    private static Charset dRu;
    public static final d dRv = new d();

    static {
        Charset forName = Charset.forName("UTF-8");
        bzs.f(forName, "Charset.forName(\"UTF-8\")");
        UTF_8 = forName;
        Charset forName2 = Charset.forName("UTF-16");
        bzs.f(forName2, "Charset.forName(\"UTF-16\")");
        UTF_16 = forName2;
        Charset forName3 = Charset.forName("UTF-16BE");
        bzs.f(forName3, "Charset.forName(\"UTF-16BE\")");
        UTF_16BE = forName3;
        Charset forName4 = Charset.forName("UTF-16LE");
        bzs.f(forName4, "Charset.forName(\"UTF-16LE\")");
        UTF_16LE = forName4;
        Charset forName5 = Charset.forName("US-ASCII");
        bzs.f(forName5, "Charset.forName(\"US-ASCII\")");
        US_ASCII = forName5;
        Charset forName6 = Charset.forName("ISO-8859-1");
        bzs.f(forName6, "Charset.forName(\"ISO-8859-1\")");
        ISO_8859_1 = forName6;
    }

    private d() {
    }

    @bwz(name = "UTF32")
    @cka
    public final Charset aQD() {
        Charset charset = dRs;
        if (charset != null) {
            return charset;
        }
        Charset forName = Charset.forName("UTF-32");
        bzs.f(forName, "Charset.forName(\"UTF-32\")");
        dRs = forName;
        return forName;
    }

    @bwz(name = "UTF32_LE")
    @cka
    public final Charset aQE() {
        Charset charset = dRt;
        if (charset != null) {
            return charset;
        }
        Charset forName = Charset.forName("UTF-32LE");
        bzs.f(forName, "Charset.forName(\"UTF-32LE\")");
        dRt = forName;
        return forName;
    }

    @bwz(name = "UTF32_BE")
    @cka
    public final Charset aQF() {
        Charset charset = dRu;
        if (charset != null) {
            return charset;
        }
        Charset forName = Charset.forName("UTF-32BE");
        bzs.f(forName, "Charset.forName(\"UTF-32BE\")");
        dRu = forName;
        return forName;
    }
}
