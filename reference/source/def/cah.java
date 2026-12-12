/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cah
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：PackageReference.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cah.smali
 * ========================================================================= */
package def;

import java.util.Collection;

/* compiled from: PackageReference.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u001e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u001b\u0012\n\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0096\u0002J\b\u0010\u0012\u001a\u00020\u0013H\u0016J\b\u0010\u0014\u001a\u00020\u0005H\u0016R\u0018\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u001e\u0010\t\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u000b0\n8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\f\u0010\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, aMD = {"Lkotlin/jvm/internal/PackageReference;", "Lkotlin/jvm/internal/ClassBasedDeclarationContainer;", "jClass", "Ljava/lang/Class;", "moduleName", "", "(Ljava/lang/Class;Ljava/lang/String;)V", "getJClass", "()Ljava/lang/Class;", "members", "", "Lkotlin/reflect/KCallable;", "getMembers", "()Ljava/util/Collection;", "equals", "", "other", "", "hashCode", "", "toString", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class cah implements bzc {

    @cka
    private final Class<?> dPv;
    private final String moduleName;

    public cah(@cka Class<?> cls, @cka String str) {
        bzs.j(cls, "jClass");
        bzs.j(str, "moduleName");
        this.dPv = cls;
        this.moduleName = str;
    }

    @Override // def.bzc
    @cka
    public Class<?> aOw() {
        return this.dPv;
    }

    @Override // kotlin.reflect.e, kotlin.reflect.c
    @cka
    public Collection<kotlin.reflect.b<?>> aOy() {
        throw new bxh();
    }

    public boolean equals(@ckb Object obj) {
        return (obj instanceof cah) && bzs.n(aOw(), ((cah) obj).aOw());
    }

    public int hashCode() {
        return aOw().hashCode();
    }

    @cka
    public String toString() {
        return aOw().toString() + " (Kotlin reflection is not available)";
    }
}
