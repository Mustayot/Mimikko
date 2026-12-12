/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdc
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：RegexExtensions.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdc.smali
 * ========================================================================= */
package def;

/* compiled from: RegexExtensions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u001a\u0017\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0087\u0002¨\u0006\u0005"}, aMD = {"get", "Lkotlin/text/MatchGroup;", "Lkotlin/text/MatchGroupCollection;", "name", "", "kotlin-stdlib-jdk8"}, aMF = "kotlin.text", k = 2)
@bwz(name = "RegexExtensionsJDK8Kt")
/* loaded from: classes3.dex */
public final class cdc {
    @ckb
    @kotlin.ad(aMJ = ber.VERSION_NAME)
    public static final kotlin.text.h a(@cka kotlin.text.i iVar, @cka String str) {
        bzs.j(iVar, "$receiver");
        bzs.j(str, "name");
        if (!(iVar instanceof kotlin.text.j)) {
            iVar = null;
        }
        kotlin.text.j jVar = (kotlin.text.j) iVar;
        if (jVar == null) {
            throw new UnsupportedOperationException("Retrieving groups by name is not supported on this platform.");
        }
        return jVar.nn(str);
    }
}
