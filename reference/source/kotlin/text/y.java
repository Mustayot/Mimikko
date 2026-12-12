package kotlin.text;

import def.bwx;
import def.bzs;
import def.cka;

/* compiled from: StringBuilderJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\bÂ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0010\u0010\u0003\u001a\u00020\u00048\u0006X\u0087\u0004¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lkotlin/text/SystemProperties;", "", "()V", "LINE_SEPARATOR", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class y {

    @bwx
    @cka
    public static final String LINE_SEPARATOR;
    public static final y dRO = new y();

    static {
        String property = System.getProperty("line.separator");
        if (property == null) {
            bzs.aPe();
        }
        LINE_SEPARATOR = property;
    }

    private y() {
    }
}
