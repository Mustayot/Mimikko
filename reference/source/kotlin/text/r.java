package kotlin.text;

import com.android.launcher3.al;
import def.cka;
import java.util.Set;
import java.util.regex.Pattern;

/* compiled from: RegexExtensions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0087\b\u001a\r\u0010\u0000\u001a\u00020\u0001*\u00020\u0003H\u0087\b\u001a\u001b\u0010\u0000\u001a\u00020\u0001*\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005H\u0087\b\u001a\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0006H\u0087\b¨\u0006\b"}, aMD = {"toRegex", "Lkotlin/text/Regex;", "Ljava/util/regex/Pattern;", "", al.d.EK, "", "Lkotlin/text/RegexOption;", "option", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
class r extends q {
    @kotlin.internal.f
    private static final m nu(@cka String str) {
        return new m(str);
    }

    @kotlin.internal.f
    private static final m a(@cka String str, RegexOption regexOption) {
        return new m(str, regexOption);
    }

    @kotlin.internal.f
    private static final m b(@cka String str, Set<? extends RegexOption> set) {
        return new m(str, set);
    }

    @kotlin.internal.f
    private static final m a(@cka Pattern pattern) {
        return new m(pattern);
    }
}
