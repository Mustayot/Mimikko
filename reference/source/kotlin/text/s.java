package kotlin.text;

import def.bzs;
import def.cka;

/* compiled from: StringBuilderJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000J\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\f\n\u0002\u0010\r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0010\u000b\n\u0002\u0010\u0005\n\u0002\u0010\u0019\n\u0002\u0010\u0006\n\u0002\u0010\u0007\n\u0002\u0010\b\n\u0002\u0010\t\n\u0002\u0010\n\n\u0002\u0010\u000e\n\u0000\u001a\u0012\u0010\u0000\u001a\u00060\u0001j\u0002`\u0002*\u00060\u0001j\u0002`\u0002\u001a\u001d\u0010\u0000\u001a\u00060\u0001j\u0002`\u0002*\u00060\u0001j\u0002`\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0087\b\u001a\u001f\u0010\u0000\u001a\u00060\u0001j\u0002`\u0002*\u00060\u0001j\u0002`\u00022\b\u0010\u0003\u001a\u0004\u0018\u00010\u0005H\u0087\b\u001a\u0012\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u0007\u001a\u001f\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\b\u0010\u0003\u001a\u0004\u0018\u00010\bH\u0087\b\u001a\u001f\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\b\u0010\u0003\u001a\u0004\u0018\u00010\tH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\nH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u000bH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u0004H\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\fH\u0087\b\u001a\u001f\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\b\u0010\u0003\u001a\u0004\u0018\u00010\u0005H\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\rH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u000eH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u000fH\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u0010H\u0087\b\u001a\u001d\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0006\u0010\u0003\u001a\u00020\u0011H\u0087\b\u001a\u001f\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\b\u0010\u0003\u001a\u0004\u0018\u00010\u0012H\u0087\b\u001a%\u0010\u0000\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u000e\u0010\u0003\u001a\n\u0018\u00010\u0006j\u0004\u0018\u0001`\u0007H\u0087\b¨\u0006\u0013"}, aMD = {"appendln", "Ljava/lang/Appendable;", "Lkotlin/text/Appendable;", "value", "", "", "Ljava/lang/StringBuilder;", "Lkotlin/text/StringBuilder;", "Ljava/lang/StringBuffer;", "", "", "", "", "", "", "", "", "", "", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
class s extends r {
    @cka
    public static final Appendable c(@cka Appendable appendable) {
        bzs.j(appendable, "$receiver");
        Appendable append = appendable.append(y.LINE_SEPARATOR);
        bzs.f(append, "append(SystemProperties.LINE_SEPARATOR)");
        return append;
    }

    @kotlin.internal.f
    private static final Appendable a(@cka Appendable appendable, CharSequence charSequence) {
        Appendable append = appendable.append(charSequence);
        bzs.f(append, "append(value)");
        return p.c(append);
    }

    @kotlin.internal.f
    private static final Appendable a(@cka Appendable appendable, char c) {
        Appendable append = appendable.append(c);
        bzs.f(append, "append(value)");
        return p.c(append);
    }

    @cka
    public static final StringBuilder b(@cka StringBuilder sb) {
        bzs.j(sb, "$receiver");
        sb.append(y.LINE_SEPARATOR);
        bzs.f(sb, "append(SystemProperties.LINE_SEPARATOR)");
        return sb;
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, StringBuffer stringBuffer) {
        sb.append(stringBuffer);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder b(@cka StringBuilder sb, CharSequence charSequence) {
        sb.append(charSequence);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder b(@cka StringBuilder sb, String str) {
        sb.append(str);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, Object obj) {
        sb.append(obj);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, StringBuilder sb2) {
        sb.append((CharSequence) sb2);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, char[] cArr) {
        sb.append(cArr);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, char c) {
        sb.append(c);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder b(@cka StringBuilder sb, boolean z) {
        sb.append(z);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder b(@cka StringBuilder sb, int i) {
        sb.append(i);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, short s) {
        sb.append((int) s);
        bzs.f(sb, "append(value.toInt())");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, byte b) {
        sb.append((int) b);
        bzs.f(sb, "append(value.toInt())");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, long j) {
        sb.append(j);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, float f) {
        sb.append(f);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }

    @kotlin.internal.f
    private static final StringBuilder a(@cka StringBuilder sb, double d) {
        sb.append(d);
        bzs.f(sb, "append(value)");
        return p.b(sb);
    }
}
