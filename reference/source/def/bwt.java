/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwt
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：JDK8PlatformImplementations.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwt.smali
 * ========================================================================= */
package def;

import java.util.regex.MatchResult;
import java.util.regex.Matcher;

/* compiled from: JDK8PlatformImplementations.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0010\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0016¨\u0006\t"}, aMD = {"Lkotlin/internal/jdk8/JDK8PlatformImplementations;", "Lkotlin/internal/jdk7/JDK7PlatformImplementations;", "()V", "getMatchResultNamedGroup", "Lkotlin/text/MatchGroup;", "matchResult", "Ljava/util/regex/MatchResult;", "name", "", "kotlin-stdlib-jdk8"}, k = 1)
/* loaded from: classes3.dex */
public class bwt extends bws {
    @Override // kotlin.internal.k
    @ckb
    public kotlin.text.h a(@cka MatchResult matchResult, @cka String str) {
        bzs.j(matchResult, "matchResult");
        bzs.j(str, "name");
        if (!(matchResult instanceof Matcher)) {
            matchResult = null;
        }
        Matcher matcher = (Matcher) matchResult;
        if (matcher == null) {
            throw new UnsupportedOperationException("Retrieving groups by name is not supported on this platform.");
        }
        cbx cbxVar = new cbx(matcher.start(str), matcher.end(str) - 1);
        if (cbxVar.aPw().intValue() < 0) {
            return null;
        }
        String group = matcher.group(str);
        bzs.f(group, "matcher.group(name)");
        return new kotlin.text.h(group, cbxVar);
    }
}
