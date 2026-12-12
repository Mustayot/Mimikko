/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aku
 * 原始类名 : RxSearchView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aku.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.widget.SearchView;
import DoubleSupplier.reactivex.functions.Consumer;

/* compiled from: RxSearchView.java */
/* loaded from: classes3.dex */
public final class RxSearchView {
    @CheckResult
    @NonNull
    public static ahj<alb> a(@NonNull SearchView searchView) {
        com.jakewharton.rxbinding2.internal.c.b(searchView, "view == null");
        return new SearchViewQueryTextChangeEventsObservable(searchView);
    }

    @CheckResult
    @NonNull
    public static ahj<CharSequence> b(@NonNull SearchView searchView) {
        com.jakewharton.rxbinding2.internal.c.b(searchView, "view == null");
        return new SearchViewQueryTextChangesObservable(searchView);
    }

    @CheckResult
    @NonNull
    public static Consumer<? super CharSequence> a(@NonNull final SearchView searchView, final boolean z) {
        com.jakewharton.rxbinding2.internal.c.b(searchView, "view == null");
        return new Consumer<CharSequence>() { // from class: def.aku.1
            @Override // io.reactivex.functions.Consumer
            /* renamed from: h, reason: merged with bridge method [inline-methods] */
            public void accept(CharSequence charSequence) {
                searchView.setQuery(charSequence, z);
            }
        };
    }

    private aku() {
        throw new AssertionError("No instances.");
    }
}
