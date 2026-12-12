/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.akx
 * 原始类名 : RxTextView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/akx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.widget.TextView;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: RxTextView.java */
/* loaded from: classes3.dex */
public final class RxTextView {
    @CheckResult
    @NonNull
    public static Observable<Integer> b(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return a(textView, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<Integer> a(@NonNull TextView textView, @NonNull Predicate<? super Integer> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new TextViewEditorActionObservable(textView, predicate);
    }

    @CheckResult
    @NonNull
    public static Observable<alm> c(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return b(textView, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<alm> b(@NonNull TextView textView, @NonNull Predicate<? super alm> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new TextViewEditorActionEventObservable(textView, predicate);
    }

    @CheckResult
    @NonNull
    public static ahj<CharSequence> d(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new TextViewTextObservable(textView);
    }

    @CheckResult
    @NonNull
    public static ahj<alp> e(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new TextViewTextChangeEventObservable(textView);
    }

    @CheckResult
    @NonNull
    public static ahj<alk> f(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new TextViewBeforeTextChangeEventObservable(textView);
    }

    @CheckResult
    @NonNull
    public static ahj<ali> g(@NonNull TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new TextViewAfterTextChangeEventObservable(textView);
    }

    @CheckResult
    @NonNull
    public static Consumer<? super CharSequence> h(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<CharSequence>() { // from class: def.akx.1
            @Override // io.reactivex.functions.Consumer
            /* renamed from: h, reason: merged with bridge method [inline-methods] */
            public void accept(CharSequence charSequence) {
                textView.setText(charSequence);
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Integer> i(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<Integer>() { // from class: def.akx.2
            @Override // io.reactivex.functions.Consumer
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void accept(Integer num) {
                textView.setText(num.intValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super CharSequence> j(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<CharSequence>() { // from class: def.akx.3
            @Override // io.reactivex.functions.Consumer
            /* renamed from: h, reason: merged with bridge method [inline-methods] */
            public void accept(CharSequence charSequence) {
                textView.setError(charSequence);
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Integer> k(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<Integer>() { // from class: def.akx.4
            @Override // io.reactivex.functions.Consumer
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void accept(Integer num) {
                textView.setError(textView.getContext().getResources().getText(num.intValue()));
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super CharSequence> l(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<CharSequence>() { // from class: def.akx.5
            @Override // io.reactivex.functions.Consumer
            /* renamed from: h, reason: merged with bridge method [inline-methods] */
            public void accept(CharSequence charSequence) {
                textView.setHint(charSequence);
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Integer> m(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<Integer>() { // from class: def.akx.6
            @Override // io.reactivex.functions.Consumer
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void accept(Integer num) {
                textView.setHint(num.intValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Integer> n(@NonNull final TextView textView) {
        com.jakewharton.rxbinding2.internal.c.b(textView, "view == null");
        return new Consumer<Integer>() { // from class: def.akx.7
            @Override // io.reactivex.functions.Consumer
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void accept(Integer num) throws Exception {
                textView.setTextColor(num.intValue());
            }
        };
    }

    private akx() {
        throw new AssertionError("No instances.");
    }
}
