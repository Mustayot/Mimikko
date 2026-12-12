/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bzd
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：ClassReference.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bzd.smali
 * ========================================================================= */
package def;

import java.lang.annotation.Annotation;
import java.util.Collection;
import java.util.List;
import kotlin.reflect.KVisibility;

/* compiled from: ClassReference.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u001b\n\u0002\b\u0003\n\u0002\u0010\u001e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0001\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u00012\u00020\u0003B\u0011\u0012\n\u0010\u0004\u001a\u0006\u0012\u0002\b\u00030\u0005¢\u0006\u0002\u0010\u0006J\u0013\u0010?\u001a\u00020\u00122\b\u0010@\u001a\u0004\u0018\u00010\u0002H\u0096\u0002J\b\u0010A\u001a\u00020BH\u0002J\b\u0010C\u001a\u00020DH\u0016J\u0012\u0010E\u001a\u00020\u00122\b\u0010F\u001a\u0004\u0018\u00010\u0002H\u0017J\b\u0010G\u001a\u00020-H\u0016R\u001a\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR \u0010\f\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00020\u000e0\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u0013\u0010\u0014\u001a\u0004\b\u0011\u0010\u0015R\u001a\u0010\u0016\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u0017\u0010\u0014\u001a\u0004\b\u0016\u0010\u0015R\u001a\u0010\u0018\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u0019\u0010\u0014\u001a\u0004\b\u0018\u0010\u0015R\u001a\u0010\u001a\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u001b\u0010\u0014\u001a\u0004\b\u001a\u0010\u0015R\u001a\u0010\u001c\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u001d\u0010\u0014\u001a\u0004\b\u001c\u0010\u0015R\u001a\u0010\u001e\u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b\u001f\u0010\u0014\u001a\u0004\b\u001e\u0010\u0015R\u001a\u0010 \u001a\u00020\u00128VX\u0097\u0004¢\u0006\f\u0012\u0004\b!\u0010\u0014\u001a\u0004\b \u0010\u0015R\u0018\u0010\u0004\u001a\u0006\u0012\u0002\b\u00030\u0005X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R\u001e\u0010$\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030%0\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b&\u0010\u0010R\u001e\u0010'\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u00010\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b(\u0010\u0010R\u0016\u0010)\u001a\u0004\u0018\u00010\u00028VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b*\u0010+R\u0016\u0010,\u001a\u0004\u0018\u00010-8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b.\u0010/R\u0016\u00100\u001a\u0004\u0018\u00010-8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b1\u0010/R \u00102\u001a\b\u0012\u0004\u0012\u0002030\b8VX\u0097\u0004¢\u0006\f\u0012\u0004\b4\u0010\u0014\u001a\u0004\b5\u0010\u000bR \u00106\u001a\b\u0012\u0004\u0012\u0002070\b8VX\u0097\u0004¢\u0006\f\u0012\u0004\b8\u0010\u0014\u001a\u0004\b9\u0010\u000bR\u001c\u0010:\u001a\u0004\u0018\u00010;8VX\u0097\u0004¢\u0006\f\u0012\u0004\b<\u0010\u0014\u001a\u0004\b=\u0010>¨\u0006H"}, aMD = {"Lkotlin/jvm/internal/ClassReference;", "Lkotlin/reflect/KClass;", "", "Lkotlin/jvm/internal/ClassBasedDeclarationContainer;", "jClass", "Ljava/lang/Class;", "(Ljava/lang/Class;)V", "annotations", "", "", "getAnnotations", "()Ljava/util/List;", "constructors", "", "Lkotlin/reflect/KFunction;", "getConstructors", "()Ljava/util/Collection;", "isAbstract", "", "isAbstract$annotations", "()V", "()Z", "isCompanion", "isCompanion$annotations", "isData", "isData$annotations", "isFinal", "isFinal$annotations", "isInner", "isInner$annotations", "isOpen", "isOpen$annotations", "isSealed", "isSealed$annotations", "getJClass", "()Ljava/lang/Class;", "members", "Lkotlin/reflect/KCallable;", "getMembers", "nestedClasses", "getNestedClasses", "objectInstance", "getObjectInstance", "()Ljava/lang/Object;", "qualifiedName", "", "getQualifiedName", "()Ljava/lang/String;", "simpleName", "getSimpleName", "supertypes", "Lkotlin/reflect/KType;", "supertypes$annotations", "getSupertypes", "typeParameters", "Lkotlin/reflect/KTypeParameter;", "typeParameters$annotations", "getTypeParameters", "visibility", "Lkotlin/reflect/KVisibility;", "visibility$annotations", "getVisibility", "()Lkotlin/reflect/KVisibility;", "equals", "other", "error", "", "hashCode", "", "isInstance", "value", "toString", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class bzd implements bzc, kotlin.reflect.c<Object> {

    @cka
    private final Class<?> dPv;

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOC() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOD() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOF() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOG() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOH() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOI() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOJ() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOK() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOM() {
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static /* synthetic */ void aOO() {
    }

    public bzd(@cka Class<?> cls) {
        bzs.j(cls, "jClass");
        this.dPv = cls;
    }

    @Override // def.bzc
    @cka
    public Class<?> aOw() {
        return this.dPv;
    }

    @Override // kotlin.reflect.c
    @ckb
    public String getSimpleName() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @ckb
    public String aOx() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.e, kotlin.reflect.c
    @cka
    public Collection<kotlin.reflect.b<?>> aOy() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @cka
    public Collection<kotlin.reflect.f<Object>> aOz() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @cka
    public Collection<kotlin.reflect.c<?>> aOA() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.a
    @cka
    public List<Annotation> getAnnotations() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @ckb
    public Object aOB() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isInstance(@ckb Object obj) {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @cka
    public List<kotlin.reflect.p> getTypeParameters() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @cka
    public List<kotlin.reflect.o> aOE() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    @ckb
    public KVisibility getVisibility() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean isFinal() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean isOpen() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean isAbstract() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean isSealed() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean aOL() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean aON() {
        aOQ();
        throw null;
    }

    @Override // kotlin.reflect.c
    public boolean aOP() {
        aOQ();
        throw null;
    }

    private final Void aOQ() {
        throw new bxh();
    }

    @Override // kotlin.reflect.c
    public boolean equals(@ckb Object obj) {
        return (obj instanceof bzd) && bzs.n(bwv.d(this), bwv.d((kotlin.reflect.c) obj));
    }

    @Override // kotlin.reflect.c
    public int hashCode() {
        return bwv.d(this).hashCode();
    }

    @cka
    public String toString() {
        return aOw().toString() + " (Kotlin reflection is not available)";
    }
}
