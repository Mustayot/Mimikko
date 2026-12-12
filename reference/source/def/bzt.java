/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bzt
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Lambda.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bzt.smali
 * ========================================================================= */
package def;

/* compiled from: Lambda.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\b&\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\b\u0010\u0005\u001a\u00020\u0003H\u0016J\u0010\u0010\u0006\u001a\n \b*\u0004\u0018\u00010\u00070\u0007H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, aMD = {"Lkotlin/jvm/internal/Lambda;", "Lkotlin/jvm/internal/FunctionBase;", "arity", "", "(I)V", "getArity", "toString", "", "kotlin.jvm.PlatformType", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public abstract class bzt implements bzl {
    private final int arity;

    public bzt(int i) {
        this.arity = i;
    }

    @Override // def.bzl
    public int getArity() {
        return this.arity;
    }

    public String toString() {
        return car.a(this);
    }
}
