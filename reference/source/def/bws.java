/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bws
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：JDK7PlatformImplementations.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bws.smali
 * ========================================================================= */
package def;

/* compiled from: JDK7PlatformImplementations.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0002\b\u0010\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006H\u0016¨\u0006\b"}, aMD = {"Lkotlin/internal/jdk7/JDK7PlatformImplementations;", "Lkotlin/internal/PlatformImplementations;", "()V", "addSuppressed", "", "cause", "", com.umeng.analytics.pro.b.ao, "kotlin-stdlib-jdk7"}, k = 1)
/* loaded from: classes3.dex */
public class bws extends kotlin.internal.k {
    @Override // kotlin.internal.k
    public void a(@cka Throwable th, @cka Throwable th2) {
        bzs.j(th, "cause");
        bzs.j(th2, com.umeng.analytics.pro.b.ao);
        th.addSuppressed(th2);
    }
}
