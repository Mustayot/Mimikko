package kotlin.text;

import com.alibaba.sdk.android.oss.common.RequestParameters;
import def.bxp;
import def.bzs;
import def.cka;
import def.ckb;
import kotlin.ad;
import kotlin.aq;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: StringBuilder.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000H\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0000\n\u0002\b\b\n\u0002\u0010\f\n\u0000\u001a.\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u001b\u0010\u0004\u001a\u0017\u0012\b\u0012\u00060\u0006j\u0002`\u0007\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\u0002\b\tH\u0087\b\u001a&\u0010\u0000\u001a\u00020\u00012\u001b\u0010\u0004\u001a\u0017\u0012\b\u0012\u00060\u0006j\u0002`\u0007\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\u0002\b\tH\u0087\b\u001a5\u0010\n\u001a\u0002H\u000b\"\f\b\u0000\u0010\u000b*\u00060\fj\u0002`\r*\u0002H\u000b2\u0016\u0010\u000e\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00100\u000f\"\u0004\u0018\u00010\u0010¢\u0006\u0002\u0010\u0011\u001a/\u0010\n\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0016\u0010\u000e\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00120\u000f\"\u0004\u0018\u00010\u0012¢\u0006\u0002\u0010\u0013\u001a/\u0010\n\u001a\u00060\u0006j\u0002`\u0007*\u00060\u0006j\u0002`\u00072\u0016\u0010\u000e\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00010\u000f\"\u0004\u0018\u00010\u0001¢\u0006\u0002\u0010\u0014\u001a9\u0010\u0015\u001a\u00020\b\"\u0004\b\u0000\u0010\u000b*\u00060\fj\u0002`\r2\u0006\u0010\u0016\u001a\u0002H\u000b2\u0014\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u0002H\u000b\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u0005H\u0000¢\u0006\u0002\u0010\u0018\u001a!\u0010\u0019\u001a\u00020\b*\u00060\u0006j\u0002`\u00072\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u001bH\u0087\n¨\u0006\u001c"}, aMD = {"buildString", "", "capacity", "", "builderAction", "Lkotlin/Function1;", "Ljava/lang/StringBuilder;", "Lkotlin/text/StringBuilder;", "", "Lkotlin/ExtensionFunctionType;", RequestParameters.SUBRESOURCE_APPEND, "T", "Ljava/lang/Appendable;", "Lkotlin/text/Appendable;", "value", "", "", "(Ljava/lang/Appendable;[Ljava/lang/CharSequence;)Ljava/lang/Appendable;", "", "(Ljava/lang/StringBuilder;[Ljava/lang/Object;)Ljava/lang/StringBuilder;", "(Ljava/lang/StringBuilder;[Ljava/lang/String;)Ljava/lang/StringBuilder;", "appendElement", "element", "transform", "(Ljava/lang/Appendable;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)V", "set", "index", "", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class t extends s {
    @kotlin.internal.f
    private static final String i(bxp<? super StringBuilder, aq> bxpVar) {
        StringBuilder sb = new StringBuilder();
        bxpVar.invoke(sb);
        String sb2 = sb.toString();
        bzs.f(sb2, "StringBuilder().apply(builderAction).toString()");
        return sb2;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final String d(int i, bxp<? super StringBuilder, aq> bxpVar) {
        StringBuilder sb = new StringBuilder(i);
        bxpVar.invoke(sb);
        String sb2 = sb.toString();
        bzs.f(sb2, "StringBuilder(capacity).…builderAction).toString()");
        return sb2;
    }

    @cka
    public static final <T extends Appendable> T a(@cka T t, @cka CharSequence... charSequenceArr) {
        bzs.j(t, "$receiver");
        bzs.j(charSequenceArr, "value");
        for (CharSequence charSequence : charSequenceArr) {
            t.append(charSequence);
        }
        return t;
    }

    @cka
    public static final StringBuilder a(@cka StringBuilder sb, @cka String... strArr) {
        bzs.j(sb, "$receiver");
        bzs.j(strArr, "value");
        for (String str : strArr) {
            sb.append(str);
        }
        return sb;
    }

    @cka
    public static final StringBuilder a(@cka StringBuilder sb, @cka Object... objArr) {
        bzs.j(sb, "$receiver");
        bzs.j(objArr, "value");
        for (Object obj : objArr) {
            sb.append(obj);
        }
        return sb;
    }

    @kotlin.internal.f
    private static final void a(@cka StringBuilder sb, int i, char c) {
        bzs.j(sb, "$receiver");
        sb.setCharAt(i, c);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> void a(@cka Appendable appendable, T t, @ckb bxp<? super T, ? extends CharSequence> bxpVar) {
        bzs.j(appendable, "$receiver");
        if (bxpVar != null) {
            appendable.append(bxpVar.invoke(t));
            return;
        }
        if (t != 0 ? t instanceof CharSequence : true) {
            appendable.append((CharSequence) t);
        } else if (t instanceof Character) {
            appendable.append(((Character) t).charValue());
        } else {
            appendable.append(String.valueOf(t));
        }
    }
}
