package kotlin.text;

import def.bwz;
import def.bzs;
import java.nio.charset.Charset;

/* compiled from: Charsets.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u001a\u0011\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\b¨\u0006\u0004"}, aMD = {"charset", "Ljava/nio/charset/Charset;", "charsetName", "", "kotlin-stdlib"}, k = 2)
@bwz(name = "CharsetsKt")
/* loaded from: classes2.dex */
public final class e {
    @kotlin.internal.f
    private static final Charset nm(String str) {
        Charset forName = Charset.forName(str);
        bzs.f(forName, "Charset.forName(charsetName)");
        return forName;
    }
}
