package kotlin.text;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.bxp;
import def.bzs;
import def.bzt;
import def.ccr;
import def.cka;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.an;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Indent.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u000b\u001a!\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0002H\u0002¢\u0006\u0002\b\u0004\u001a\u0011\u0010\u0005\u001a\u00020\u0006*\u00020\u0002H\u0002¢\u0006\u0002\b\u0007\u001a\u0014\u0010\b\u001a\u00020\u0002*\u00020\u00022\b\b\u0002\u0010\u0003\u001a\u00020\u0002\u001aJ\u0010\t\u001a\u00020\u0002*\b\u0012\u0004\u0012\u00020\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0012\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00012\u0014\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001H\u0082\b¢\u0006\u0002\b\u000e\u001a\u0014\u0010\u000f\u001a\u00020\u0002*\u00020\u00022\b\b\u0002\u0010\u0010\u001a\u00020\u0002\u001a\u001e\u0010\u0011\u001a\u00020\u0002*\u00020\u00022\b\b\u0002\u0010\u0010\u001a\u00020\u00022\b\b\u0002\u0010\u0012\u001a\u00020\u0002\u001a\n\u0010\u0013\u001a\u00020\u0002*\u00020\u0002\u001a\u0014\u0010\u0014\u001a\u00020\u0002*\u00020\u00022\b\b\u0002\u0010\u0012\u001a\u00020\u0002¨\u0006\u0015"}, aMD = {"getIndentFunction", "Lkotlin/Function1;", "", "indent", "getIndentFunction$StringsKt__IndentKt", "indentWidth", "", "indentWidth$StringsKt__IndentKt", "prependIndent", "reindent", "", "resultSizeEstimate", "indentAddFunction", "indentCutFunction", "reindent$StringsKt__IndentKt", "replaceIndent", "newIndent", "replaceIndentByMargin", "marginPrefix", "trimIndent", "trimMargin", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class q {

    /* compiled from: Indent.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "", "line", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class a extends bzt implements bxp<String, String> {
        public static final a INSTANCE = new a();

        a() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka String str) {
            bzs.j(str, "line");
            return str;
        }
    }

    @cka
    public static /* synthetic */ String a(String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            str2 = "|";
        }
        return p.az(str, str2);
    }

    @cka
    public static final String az(@cka String str, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "marginPrefix");
        return p.o(str, "", str2);
    }

    @cka
    public static /* synthetic */ String a(String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str2 = "";
        }
        if ((i & 2) != 0) {
            str3 = "|";
        }
        return p.o(str, str2, str3);
    }

    @cka
    public static final String o(@cka String str, @cka String str2, @cka String str3) {
        int i;
        String invoke;
        bzs.j(str, "$receiver");
        bzs.j(str2, "newIndent");
        bzs.j(str3, "marginPrefix");
        if (!(!p.v(str3))) {
            throw new IllegalArgumentException("marginPrefix must be non-blank string.".toString());
        }
        List<String> G = p.G(str);
        int length = str.length() + (str2.length() * G.size());
        bxp<String, String> nt = nt(str2);
        int bO = kotlin.collections.t.bO(G);
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        for (String str4 : G) {
            int i3 = i2 + 1;
            String str5 = null;
            if ((i2 == 0 || i2 == bO) && p.v(str4)) {
                str4 = null;
            } else {
                int length2 = str4.length();
                int i4 = 0;
                while (true) {
                    if (i4 >= length2) {
                        i = -1;
                        break;
                    }
                    if (!kotlin.text.a.isWhitespace(r0.charAt(i4))) {
                        i = i4;
                        break;
                    }
                    i4++;
                }
                if (i != -1) {
                    int i5 = i;
                    if (p.a(str4, str3, i, false, 4, (Object) null)) {
                        int length3 = i5 + str3.length();
                        if (str4 == null) {
                            throw new an("null cannot be cast to non-null type java.lang.String");
                        }
                        str5 = str4.substring(length3);
                        bzs.f(str5, "(this as java.lang.String).substring(startIndex)");
                    }
                }
                if (str5 != null && (invoke = nt.invoke(str5)) != null) {
                    str4 = invoke;
                }
            }
            if (str4 != null) {
                arrayList.add(str4);
            }
            i2 = i3;
        }
        String sb = ((StringBuilder) kotlin.collections.t.a(arrayList, new StringBuilder(length), "\n", null, null, 0, null, null, TinkerReport.KEY_APPLIED_INFO_CORRUPTED, null)).toString();
        bzs.f(sb, "mapIndexedNotNull { inde…\"\\n\")\n        .toString()");
        return sb;
    }

    @cka
    public static final String nr(@cka String str) {
        bzs.j(str, "$receiver");
        return p.aA(str, "");
    }

    @cka
    public static /* synthetic */ String b(String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            str2 = "";
        }
        return p.aA(str, str2);
    }

    @cka
    public static final String aA(@cka String str, @cka String str2) {
        String invoke;
        bzs.j(str, "$receiver");
        bzs.j(str2, "newIndent");
        List<String> G = p.G(str);
        List<String> list = G;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (!p.v((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList(kotlin.collections.t.a(arrayList2, 10));
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList3.add(Integer.valueOf(ns((String) it.next())));
        }
        Integer num = (Integer) kotlin.collections.t.ar(arrayList3);
        int i = 0;
        int intValue = num != null ? num.intValue() : 0;
        int length = str.length() + (str2.length() * G.size());
        bxp<String, String> nt = nt(str2);
        int bO = kotlin.collections.t.bO(G);
        ArrayList arrayList4 = new ArrayList();
        for (String str3 : list) {
            int i2 = i + 1;
            if ((i == 0 || i == bO) && p.v(str3)) {
                str3 = null;
            } else {
                String Z = p.Z(str3, intValue);
                if (Z != null && (invoke = nt.invoke(Z)) != null) {
                    str3 = invoke;
                }
            }
            if (str3 != null) {
                arrayList4.add(str3);
            }
            i = i2;
        }
        String sb = ((StringBuilder) kotlin.collections.t.a(arrayList4, new StringBuilder(length), "\n", null, null, 0, null, null, TinkerReport.KEY_APPLIED_INFO_CORRUPTED, null)).toString();
        bzs.f(sb, "mapIndexedNotNull { inde…\"\\n\")\n        .toString()");
        return sb;
    }

    @cka
    public static /* synthetic */ String c(String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            str2 = "    ";
        }
        return p.aB(str, str2);
    }

    @cka
    public static final String aB(@cka String str, @cka String str2) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "indent");
        return ccr.a(ccr.w(p.F(str), new c(str2)), "\n", null, null, 0, null, null, 62, null);
    }

    /* compiled from: Indent.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "", "it", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class c extends bzt implements bxp<String, String> {
        final /* synthetic */ String $indent;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        c(String str) {
            super(1);
            this.$indent = str;
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka String str) {
            bzs.j(str, "it");
            if (p.v(str)) {
                return str.length() < this.$indent.length() ? this.$indent : str;
            }
            return this.$indent + str;
        }
    }

    private static final int ns(@cka String str) {
        int length = str.length();
        int i = 0;
        while (true) {
            if (i >= length) {
                i = -1;
                break;
            }
            if (!kotlin.text.a.isWhitespace(r0.charAt(i))) {
                break;
            }
            i++;
        }
        return i == -1 ? str.length() : i;
    }

    /* compiled from: Indent.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "", "line", "invoke"}, k = 3)
    /* loaded from: classes2.dex */
    static final class b extends bzt implements bxp<String, String> {
        final /* synthetic */ String $indent;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(String str) {
            super(1);
            this.$indent = str;
        }

        @Override // def.bxp
        @cka
        public final String invoke(@cka String str) {
            bzs.j(str, "line");
            return this.$indent + str;
        }
    }

    private static final bxp<String, String> nt(String str) {
        return str.length() == 0 ? a.INSTANCE : new b(str);
    }

    private static final String a(@cka List<String> list, int i, bxp<? super String, String> bxpVar, bxp<? super String, String> bxpVar2) {
        String invoke;
        int bO = kotlin.collections.t.bO(list);
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        for (String str : list) {
            int i3 = i2 + 1;
            if ((i2 == 0 || i2 == bO) && p.v(str)) {
                str = null;
            } else {
                String invoke2 = bxpVar2.invoke(str);
                if (invoke2 != null && (invoke = bxpVar.invoke(invoke2)) != null) {
                    str = invoke;
                }
            }
            if (str != null) {
                arrayList.add(str);
            }
            i2 = i3;
        }
        String sb = ((StringBuilder) kotlin.collections.t.a(arrayList, new StringBuilder(i), "\n", null, null, 0, null, null, TinkerReport.KEY_APPLIED_INFO_CORRUPTED, null)).toString();
        bzs.f(sb, "mapIndexedNotNull { inde…\"\\n\")\n        .toString()");
        return sb;
    }
}
