/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akz
 * 原始类名 : SearchViewQueryTextChangeEventsObservable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.SearchView;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.android.MainThreadDisposable;

/* compiled from: SearchViewQueryTextChangeEventsObservable.java */
/* loaded from: classes3.dex */
final class SearchViewQueryTextChangeEventsObservable extends InitialValueObservable<alb> {
    private final SearchView bpP;

    akz(SearchView searchView) {
        this.bpP = searchView;
    }

    @Override // def.ahj
    protected void a(Observer<? super alb> observer) {
        if (com.jakewharton.rxbinding2.internal.c.b(observer)) {
            a aVar = new R(this.bpP, observer);
            this.bpP.setOnQueryTextListener(aVar);
            observer.onSubscribe(aVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ahj
    /* renamed from: Pw, reason: merged with bridge method [inline-methods] */
    public alb OA() {
        return alb.a(this.bpP, this.bpP.getQuery(), false);
    }

    /* compiled from: SearchViewQueryTextChangeEventsObservable.java */
    static final class R extends MainThreadDisposable implements SearchView.OnQueryTextListener {
        private final SearchView bpP;
        private final Observer<? super alb> observer;

        a(SearchView searchView, Observer<? super alb> observer) {
            this.bpP = searchView;
            this.observer = observer;
        }

        @Override // android.widget.SearchView.OnQueryTextListener
        public boolean onQueryTextChange(String str) {
            if (isDisposed()) {
                return false;
            }
            this.observer.onNext(alb.a(this.bpP, str, false));
            return true;
        }

        @Override // android.widget.SearchView.OnQueryTextListener
        public boolean onQueryTextSubmit(String str) {
            if (isDisposed()) {
                return false;
            }
            this.observer.onNext(alb.a(this.bpP, str, true));
            return true;
        }

        @Override // io.reactivex.android.MainThreadDisposable
        protected void onDispose() {
            this.bpP.setOnQueryTextListener(null);
        }
    }
}
