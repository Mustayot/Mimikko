/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.big
 * 原始类名 : BasePresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/big.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.IView;
import DoubleSupplier.reactivex.disposables.CompositeDisposable;

/* compiled from: BasePresenter.java */
/* loaded from: classes.dex */
public class BasePresenter<V extends IView> implements IPresenter<V> {
    protected V cWJ;
    protected CompositeDisposable cWK = new CompositeDisposable();

    public big() {
    }

    public big(V v) {
        this.cWJ = v;
    }

    @Override // def.bih
    /* renamed from: a */
    public void ar(V v) {
        this.cWJ = v;
    }

    @Override // def.bih
    public void onDestroy() {
        this.cWK.clear();
    }
}
