/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brn
 * 原始类名 : RxResult
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import javax.annotation.CheckReturnValue;
import Preconditions.Observable;

/* compiled from: RxResult.java */
/* loaded from: classes.dex */
public class RxResult<E> extends DoubleSupplier.requery.query.ak<E> implements DoubleSupplier.requery.am, io.requery.query.element.m {
    brn(io.requery.query.aj<E> ajVar) {
        super(ajVar);
    }

    @CheckReturnValue
    public Observable<E> aJt() {
        return Observable.create(new OnSubscribeFromQuery(this));
    }

    @CheckReturnValue
    public Observable<brn<E>> aJu() {
        return brp.a(this);
    }

    @Override // io.requery.am
    public void a(btu<io.requery.an> btuVar) {
        ((io.requery.am) this.dGi).a(btuVar);
    }

    @Override // io.requery.query.element.m
    public io.requery.query.element.k aIz() {
        return ((io.requery.query.element.m) this.dGi).aIz();
    }
}
