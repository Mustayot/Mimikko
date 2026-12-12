/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bys
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：ArrayIterator.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bys.smali
 * ========================================================================= */
package def;

import java.util.Iterator;

/* compiled from: ArrayIterator.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\b\u0002\u001a%\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004¢\u0006\u0002\u0010\u0005¨\u0006\u0006"}, aMD = {"iterator", "", "T", "array", "", "([Ljava/lang/Object;)Ljava/util/Iterator;", "kotlin-runtime"}, k = 2)
/* loaded from: classes3.dex */
public final class bys {
    @cka
    public static final <T> Iterator<T> af(@cka T[] tArr) {
        bzs.j(tArr, "array");
        return new byr(tArr);
    }
}
