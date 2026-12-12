package kotlin.internal;

import def.ber;
import def.bwx;
import def.bzs;
import def.cka;
import kotlin.aa;
import kotlin.ad;
import kotlin.an;
import kotlin.s;
import kotlin.text.p;

/* compiled from: PlatformImplementations.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\u001a \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0005H\u0001\u001a\b\u0010\b\u001a\u00020\u0005H\u0002\"\u0010\u0010\u0000\u001a\u00020\u00018\u0000X\u0081\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, aMD = {"IMPLEMENTATIONS", "Lkotlin/internal/PlatformImplementations;", "apiVersionIsAtLeast", "", "major", "", "minor", "patch", "getJavaVersion", "kotlin-stdlib"}, k = 2)
/* loaded from: classes2.dex */
public final class l {

    @bwx
    @cka
    public static final k dOG;

    static {
        k kVar;
        Object newInstance;
        Object newInstance2;
        int aNW = aNW();
        if (aNW >= 65544) {
            try {
                try {
                    newInstance = Class.forName("def.bwt").newInstance();
                } catch (ClassNotFoundException unused) {
                }
            } catch (ClassNotFoundException unused2) {
                Object newInstance3 = Class.forName("kotlin.internal.JRE8PlatformImplementations").newInstance();
                if (newInstance3 == null) {
                    throw new an("null cannot be cast to non-null type kotlin.internal.PlatformImplementations");
                }
                kVar = (k) newInstance3;
            }
            if (newInstance == null) {
                throw new an("null cannot be cast to non-null type kotlin.internal.PlatformImplementations");
            }
            kVar = (k) newInstance;
            dOG = kVar;
        }
        if (aNW >= 65543) {
            try {
                try {
                    newInstance2 = Class.forName("def.bws").newInstance();
                } catch (ClassNotFoundException unused3) {
                    Object newInstance4 = Class.forName("kotlin.internal.JRE7PlatformImplementations").newInstance();
                    if (newInstance4 == null) {
                        throw new an("null cannot be cast to non-null type kotlin.internal.PlatformImplementations");
                    }
                    kVar = (k) newInstance4;
                }
            } catch (ClassNotFoundException unused4) {
            }
            if (newInstance2 == null) {
                throw new an("null cannot be cast to non-null type kotlin.internal.PlatformImplementations");
            }
            kVar = (k) newInstance2;
            dOG = kVar;
        }
        kVar = new k();
        dOG = kVar;
    }

    private static final int aNW() {
        String property = System.getProperty("java.specification.version");
        if (property == null) {
            return 65542;
        }
        String str = property;
        int a = p.a((CharSequence) str, '.', 0, false, 6, (Object) null);
        if (a < 0) {
            try {
                return Integer.parseInt(property) * 65536;
            } catch (NumberFormatException unused) {
                return 65542;
            }
        }
        int i = a + 1;
        int a2 = p.a((CharSequence) str, '.', i, false, 4, (Object) null);
        if (a2 < 0) {
            a2 = property.length();
        }
        if (property != null) {
            String substring = property.substring(0, a);
            bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
            if (property != null) {
                String substring2 = property.substring(i, a2);
                bzs.f(substring2, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                try {
                    return (Integer.parseInt(substring) * 65536) + Integer.parseInt(substring2);
                } catch (NumberFormatException unused2) {
                    return 65542;
                }
            }
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @ad(aMJ = ber.VERSION_NAME)
    @aa
    public static final boolean D(int i, int i2, int i3) {
        return kotlin.j.dNc.y(i, i2, i3);
    }
}
