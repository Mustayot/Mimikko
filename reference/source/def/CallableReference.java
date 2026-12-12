/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.byz
 * 原始类名 : CallableReference
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/byz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ObjectStreamException;
import java.io.Serializable;
import java.lang.annotation.Annotation;
import java.util.List;
import java.util.Map;
import kotlin.reflect.KParameter;
import kotlin.reflect.KVisibility;

/* compiled from: CallableReference.java */
/* loaded from: classes3.dex */
public abstract class CallableReference implements Serializable, kotlin.reflect.b {

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static final Object NO_RECEIVER = a.dPs;
    private transient kotlin.reflect.b dPr;

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    protected final Object receiver;

    protected abstract kotlin.reflect.b computeReflected();

    /* compiled from: CallableReference.java */
    @kotlin.ad(aMJ = ber.VERSION_NAME)
    private static class R implements Serializable {
        private static final a dPs = new R();

        private a() {
        }

        private Object readResolve() throws ObjectStreamException {
            return dPs;
        }
    }

    public byz() {
        this(NO_RECEIVER);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    protected byz(Object obj) {
        this.receiver = obj;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public Object getBoundReceiver() {
        return this.receiver;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public kotlin.reflect.b compute() {
        kotlin.reflect.b bVar = this.dPr;
        if (bVar != null) {
            return bVar;
        }
        kotlin.reflect.b computeReflected = computeReflected();
        this.dPr = computeReflected;
        return computeReflected;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    protected kotlin.reflect.b getReflected() {
        kotlin.reflect.b compute = compute();
        if (compute != this) {
            return compute;
        }
        throw new bxh();
    }

    public kotlin.reflect.e getOwner() {
        throw new AbstractMethodError();
    }

    @Override // kotlin.reflect.b
    public String getName() {
        throw new AbstractMethodError();
    }

    public String getSignature() {
        throw new AbstractMethodError();
    }

    @Override // kotlin.reflect.b
    public List<KParameter> getParameters() {
        return getReflected().getParameters();
    }

    @Override // kotlin.reflect.b
    public kotlin.reflect.o getReturnType() {
        return getReflected().getReturnType();
    }

    @Override // kotlin.reflect.a
    public List<Annotation> getAnnotations() {
        return getReflected().getAnnotations();
    }

    @Override // kotlin.reflect.b
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public List<kotlin.reflect.p> getTypeParameters() {
        return getReflected().getTypeParameters();
    }

    @Override // kotlin.reflect.b
    public Object call(Object... objArr) {
        return getReflected().call(objArr);
    }

    @Override // kotlin.reflect.b
    public Object callBy(Map map) {
        return getReflected().callBy(map);
    }

    @Override // kotlin.reflect.b
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public KVisibility getVisibility() {
        return getReflected().getVisibility();
    }

    @Override // kotlin.reflect.b
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isFinal() {
        return getReflected().isFinal();
    }

    @Override // kotlin.reflect.b
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isOpen() {
        return getReflected().isOpen();
    }

    @Override // kotlin.reflect.b
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public boolean isAbstract() {
        return getReflected().isAbstract();
    }
}
