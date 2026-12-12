/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bro
 * 原始类名 : RxScalar
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bro.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import javax.annotation.CheckReturnValue;
import Preconditions.Single;

/* compiled from: RxScalar.java */
/* loaded from: classes.dex */
public class RxScalar<E> extends DoubleSupplier.requery.query.ao<E> {
    bro(io.requery.query.an<E> anVar) {
        super(anVar);
    }

    @CheckReturnValue
    public Single<E> aJv() {
        return Single.fromCallable(this);
    }
}
